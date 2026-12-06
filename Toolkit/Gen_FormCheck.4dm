//%attributes = {"shared":true,"invisible":true,"lang":"en"}
// ----------------------------------------------------
// Project Method: Gen_FormCheck (tableName; formName {; formFolder})

// Statically checks a Foundation input form's JSON: the form is validated
//   against 4D's own forms schema, then against the rules for a Foundation input
//   form (form method present, inherited form and events, pages, unique object
//   names, object methods and their events, tab controls working through
//   gotoPage or a method of their own, field bindings, list boxes, click-through
//   targets that have no input form, included lists, formSizeAnchor). Each problem found is one
//   Fnd_Test assertion that says what was expected and what was found, and a final
//   passing assertion gives the problem count.

// Nothing that needs the form running can be checked: what On Load fills in,
//   whether clicking a tab or a row does anything, what a method does. Nothing is
//   ever shown on screen.

// From the compile-check watcher (the method must stay shared with components):
// ```
//   {"action": "test", "method": "Gen_FormCheck", "parameters": ["Employee", "Input"]}
//   {"action": "test", "method": "Gen_FormCheck", "parameters": ["", "MyProjectForm"]}
// ```
// Does not call Fnd_Test_End; the watcher's runner closes the run.

// Access: Shared

// Parameters:
//   $tableName_t : Text : The form's table, or "" for a project form
//   $formName_t : Text : The form
//   $formFolder_t : Text : POSIX path of the folder holding form.4DForm, used instead of finding the form by name (optional)

// Created by Wayne Stewart (Claude) on 2026-11-26
// Wayne Stewart (Claude), 2026-12-05 - Check included lists: subform expression, Fnd_Incl_Attach present, relation path
// ----------------------------------------------------

#DECLARE($tableName_t : Text; $formName_t : Text; $formFolder_t : Text)

var $numberOfParameters_i; $i; $j; $lastTable_i; $tableNumber_i; $fieldNumber_i; $pagesCount_i : Integer
var $shown_i; $start_i; $pos_i; $end_i : Integer
var $parsed_b; $hasEvents_b; $enterable_b; $codeLoaded_b : Boolean
var $code_t; $listName_t; $path_t; $first_t; $tail_t; $attachCall_t : Text
var $text_t; $oldHandler_t; $formPath_t; $name_t; $method_t; $key_t; $source_t; $message_t : Text
var $tableToken_t; $fieldToken_t; $pattern_t; $event_t; $inputFormName_t; $line_t; $marker_t; $found_t; $seenKey_t : Text
var $parsed_v : Variant
var $form_o; $schema_o; $result_o; $page_o; $objects_o; $object_o; $entry_o; $counts_o; $bound_o; $error_o; $column_o; $seen_o : Object
var $pages_c; $problems_c; $entries_c; $errors_c; $names_c; $columns_c; $files_c; $required_c; $events_c; $markers_c; $lines_c : Collection
var $formFolder_folder; $omFolder_folder; $methodsFolder_folder : 4D.Folder
var $form_file; $schema_file; $orphan_file; $method_file; $code_file : 4D.File
var $dataClass_o; $attribute_o : Object
var $codeParts_c : Collection
ARRAY LONGINT($pos_ai; 0)
ARRAY LONGINT($len_ai; 0)

$numberOfParameters_i:=Count parameters
$problems_c:=New collection
$pattern_t:="^\\[([A-Za-z0-9_]+):([0-9]+)\\]([A-Za-z0-9_]+):([0-9]+)$"

//MARK:- Locate the form folder
If (($numberOfParameters_i>2) && ($formFolder_t#""))
	$formFolder_folder:=Folder($formFolder_t; fk posix path; *)

Else
	If ($tableName_t="")
		$formFolder_folder:=Folder("/PROJECT/Sources/Forms/"+$formName_t; *)

	Else
		$lastTable_i:=Fnd_Shell_CommandWrapper("Get last table number")
		For ($i; 1; $lastTable_i)
			If ((Is table number valid($i)) && (Table name($i)=$tableName_t))
				$tableNumber_i:=$i
			End if
		End for

		If ($tableNumber_i>0)
			$formFolder_folder:=Folder("/PROJECT/Sources/TableForms/"+String($tableNumber_i)+"/"+$formName_t; *)
		Else
			$problems_c.push("No table named \""+$tableName_t+"\" in the catalog, so the form folder cannot be found")
		End if
	End if
End if

$formPath_t:=($formFolder_folder#Null) ? $formFolder_folder.path : ("(no folder: "+$formName_t+")")

//MARK:- 1. Parse
$parsed_b:=False

If ($formFolder_folder#Null)
	$form_file:=$formFolder_folder.file("form.4DForm")

	If (Not($form_file.exists))
		$problems_c.push("Expected form.4DForm in "+$formPath_t+" but the file does not exist")

	Else
		$text_t:=$form_file.getText()

		// A byte order mark is dropped here if getText left it in.
		If ((Length($text_t)>0) && (Character code(Substring($text_t; 1; 1))=65279))
			$text_t:=Substring($text_t; 2)
		End if

		$parsed_v:=Null
		$oldHandler_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")
		$parsed_v:=JSON Parse($text_t)
		ON ERR CALL($oldHandler_t)

		If (Value type($parsed_v)=Is object)
			$form_o:=$parsed_v
			$parsed_b:=True
		Else
			$problems_c.push("form.4DForm does not parse as a JSON object, so no other check was made")
		End if
	End if
End if

If ($parsed_b)

	//MARK:- 2. Schema
	If (Is macOS)
		$schema_file:=Folder(Application file; fk platform path).folder("Contents").folder("Resources").file("formsSchema.json")
	Else
		$schema_file:=File(Application file; fk platform path).parent.folder("Resources").file("formsSchema.json")
	End if

	If (Not($schema_file.exists))
		$problems_c.push("Expected the forms schema at "+$schema_file.platformPath+" but the file is missing, so the form was not schema-validated")

	Else
		$schema_o:=Null
		$oldHandler_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")
		$schema_o:=JSON Parse($schema_file.getText())
		ON ERR CALL($oldHandler_t)

		$result_o:=Null
		If ($schema_o#Null)
			$oldHandler_t:=Method called on error
			ON ERR CALL("Fnd_Gen_SilentError")
			$result_o:=JSON Validate($form_o; $schema_o)
			ON ERR CALL($oldHandler_t)
		End if

		If ($result_o=Null)
			$problems_c.push("Expected formsSchema.json to load and validate the form, but it could not be applied ("+$schema_file.platformPath+")")

		Else
			If (($result_o.success=False) && (Value type($result_o.errors)=Is collection))
				$errors_c:=$result_o.errors
				$shown_i:=($errors_c.length>20) ? 20 : $errors_c.length

				For ($i; 0; ($shown_i-1))
					$error_o:=$errors_c[$i]
					$problems_c.push("Schema: "+String($error_o.message)+" (at "+String($error_o.jsonPath)+")")
				End for

				If ($errors_c.length>20)
					$problems_c.push("Schema: …and "+String($errors_c.length-20)+" more")
				End if
			End if
		End if
	End if

	//MARK:- 3. Form method
	If (Value type($form_o.method)#Is text)
		$problems_c.push("Form: no top-level \"method\" property; without it the form method never runs, so Foundation's buttons, title and On Load code are absent, and the compiler cannot see this")

	Else
		If (Not($formFolder_folder.file($form_o.method).exists))
			$problems_c.push("Form: \"method\" names "+$form_o.method+" but that file does not exist in "+$formPath_t+"; without it the form method never runs, so Foundation's buttons, title and On Load code are absent")
		End if
	End if

	//MARK:- 4. Inheritance and events
	If ($tableName_t#"")
		If ($form_o.inheritedForm#"Fnd_IO_InputForm")
			$problems_c.push("Form: inheritedForm should be \"Fnd_IO_InputForm\" but is \""+String($form_o.inheritedForm)+"\"")
		End if

		$required_c:=New collection("onLoad"; "onValidate"; "onActivate"; "onCloseBox"; "onOutsideCall"; "onClick"; "onDataChange"; "onResize")
		$events_c:=(Value type($form_o.events)=Is collection) ? $form_o.events : New collection

		For each ($event_t; $required_c)
			If ($events_c.indexOf($event_t)<0)
				$problems_c.push("Form: events should include \""+$event_t+"\" but it is missing")
			End if
		End for each
	End if

	//MARK:- 5. Pages
	$pagesCount_i:=0

	If (Value type($form_o.pages)=Is collection)
		$pages_c:=$form_o.pages
		$pagesCount_i:=$pages_c.length
	End if

	If ($pagesCount_i<2)
		$problems_c.push("Pages: expected at least two entries (page 0 and page 1) but found "+String($pagesCount_i)+"; a form whose only entry is page 0 crashes 4D on open")

	Else
		If ($pages_c[1]=Null)
			$problems_c.push("Pages: pages[1] is null; expected an object holding the first page's objects, and a null first page crashes 4D on open")
		End if
	End if

	//MARK:- 6. Objects: gather every object, column and header
	$entries_c:=New collection

	For ($i; 0; ($pagesCount_i-1))
		$page_o:=$pages_c[$i]

		If ((Value type($page_o)=Is object) && (Value type($page_o.objects)=Is object))
			$objects_o:=$page_o.objects

			For each ($name_t; $objects_o)
				$object_o:=$objects_o[$name_t]
				$entries_c.push(New object("name"; $name_t; "kind"; "object"; "object"; $object_o; "page"; $i))

				If ((Value type($object_o)=Is object) && ($object_o.type="listbox") && (Value type($object_o.columns)=Is collection))

					For each ($column_o; $object_o.columns)
						If (Value type($column_o)=Is object)
							$entries_c.push(New object("name"; String($column_o.name); "kind"; "column"; "object"; $column_o; "page"; $i))

							If (Value type($column_o.header)=Is object)
								$entries_c.push(New object("name"; String($column_o.header.name); "kind"; "header"; "object"; $column_o.header; "page"; $i))
							End if
						End if
					End for each
				End if
			End for each
		End if
	End for

	//MARK:- 6a. Duplicate names
	$counts_o:=New object

	For each ($entry_o; $entries_c)
		If ($entry_o.name#"")
			$counts_o[$entry_o.name]:=($counts_o[$entry_o.name]=Null) ? 1 : ($counts_o[$entry_o.name]+1)
		End if
	End for each

	For each ($name_t; $counts_o)
		If ($counts_o[$name_t]>1)
			$problems_c.push($name_t+": name is used "+String($counts_o[$name_t])+" times across pages, columns and headers; 4D requires every object name, list box columns and headers included, to be unique in the form")
		End if
	End for each

	//MARK:- 6b. Object methods and their events
	$bound_o:=New object

	For each ($entry_o; $entries_c)
		$object_o:=$entry_o.object

		If (($entry_o.kind#"header") && (Value type($object_o)=Is object) && (Value type($object_o.method)=Is text) && ($object_o.method#""))
			$method_t:=$object_o.method
			$bound_o[Lowercase($method_t)]:=True

			If (Not($formFolder_folder.file($method_t).exists))
				$problems_c.push($entry_o.name+": method names "+$method_t+" but that file does not exist")
			End if

			$hasEvents_b:=(Value type($object_o.events)=Is collection) && ($object_o.events.length>0)
			If (Not($hasEvents_b))
				$problems_c.push($entry_o.name+": has method "+$method_t+" but no \"events\", so the method never runs")
			End if
		End if
	End for each

	//MARK:- 6c. Orphan method files
	$omFolder_folder:=$formFolder_folder.folder("ObjectMethods")

	If ($omFolder_folder.exists)
		$files_c:=$omFolder_folder.files()

		For each ($orphan_file; $files_c)
			If ($orphan_file.extension=".4dm")
				$key_t:="ObjectMethods/"+$orphan_file.fullName

				If ($bound_o[Lowercase($key_t)]=Null)
					$problems_c.push($key_t+": no object or column names this file as its \"method\", so it is never run")
				End if
			End if
		End for each
	End if

	//MARK:- 6d. Tab controls
	For each ($entry_o; $entries_c)
		$object_o:=$entry_o.object

		If (($entry_o.kind="object") && (Value type($object_o)=Is object) && ($object_o.type="tab"))

			// A tab works either through the gotoPage standard action or through its own
			//   method (FORM GOTO PAGE, or refilling one list box); with neither, a click
			//   only moves the highlight.
			If ($object_o.action="gotoPage")
				If ((Value type($object_o.labels)=Is collection) && ($object_o.labels.length#($pagesCount_i-1)))
					$problems_c.push($entry_o.name+": tab control uses gotoPage and has "+String($object_o.labels.length)+" labels, but the form has "+String($pagesCount_i-1)+" pages after page 0; expected the counts to match")
				End if

			Else
				If (Not((Value type($object_o.method)=Is text) && ($object_o.method#"")))
					$problems_c.push($entry_o.name+": tab control has neither \"action\": \"gotoPage\" nor a method of its own, so clicking a tab only moves the highlight")
				End if
			End if
		End if
	End for each

	//MARK:- 6e. Field bindings
	For each ($entry_o; $entries_c)
		$object_o:=$entry_o.object

		If (($entry_o.kind#"header") && (Value type($object_o)=Is object) && (Value type($object_o.dataSource)=Is text))
			$source_t:=$object_o.dataSource

			If (Match regex($pattern_t; $source_t; 1; $pos_ai; $len_ai))
				$tableToken_t:=Substring($source_t; $pos_ai{1}; $len_ai{1})
				$tableNumber_i:=Num(Substring($source_t; $pos_ai{2}; $len_ai{2}))
				$fieldToken_t:=Substring($source_t; $pos_ai{3}; $len_ai{3})
				$fieldNumber_i:=Num(Substring($source_t; $pos_ai{4}; $len_ai{4}))

				Case of
					: (Not(Is table number valid($tableNumber_i)))
						$problems_c.push($entry_o.name+": dataSource "+$source_t+" names table number "+String($tableNumber_i)+" but the catalog has no such table")

					: (Table name($tableNumber_i)#$tableToken_t)
						$problems_c.push($entry_o.name+": dataSource "+$source_t+" names table \""+$tableToken_t+"\" but the catalog has \""+Table name($tableNumber_i)+"\" as table "+String($tableNumber_i))

					: (Not(Is field number valid($tableNumber_i; $fieldNumber_i)))
						$problems_c.push($entry_o.name+": dataSource "+$source_t+" names field number "+String($fieldNumber_i)+" but table "+$tableToken_t+" has no such field")

					: (Field name($tableNumber_i; $fieldNumber_i)#$fieldToken_t)
						$problems_c.push($entry_o.name+": dataSource "+$source_t+" names field \""+$fieldToken_t+"\" but the catalog has \""+Field name($tableNumber_i; $fieldNumber_i)+"\" as field "+String($fieldNumber_i))

				End case
			End if
		End if
	End for each

	//MARK:- 6f. List boxes
	For each ($entry_o; $entries_c)
		$object_o:=$entry_o.object

		If (($entry_o.kind="object") && (Value type($object_o)=Is object) && ($object_o.type="listbox"))

			If (Value type($object_o.columns)=Is collection)
				For each ($column_o; $object_o.columns)
					If (Value type($column_o)=Is object)
						$enterable_b:=Not((Value type($column_o.enterable)=Is boolean) && ($column_o.enterable=False))

						If ($enterable_b)
							$problems_c.push($entry_o.name+": column "+String($column_o.name)+" has no \"enterable\": false; an enterable column on an entity selection writes through to the related record")
						End if
					End if
				End for each
			End if
		End if
	End for each

	//MARK:- 6g. Click-through targets
	// Gen_IO_DisplayParent and Fnd_IO_DisplayRecord open the named table's input form;
	//   a table without one raises a 4D error when the click happens.
	$inputFormName_t:=Fnd_IO_InputFormName
	$lastTable_i:=Fnd_Shell_CommandWrapper("Get last table number")
	$markers_c:=New collection("Gen_IO_DisplayParent(->["; "Fnd_IO_DisplayRecord(->[")
	$seen_o:=New object

	For each ($entry_o; $entries_c)
		$object_o:=$entry_o.object

		If (($entry_o.kind#"header") && (Value type($object_o)=Is object) && (Value type($object_o.method)=Is text) && ($object_o.method#""))
			$method_t:=$object_o.method
			$method_file:=$formFolder_folder.file($method_t)

			If ($method_file.exists)
				$lines_c:=Split string(Replace string($method_file.getText(); Char(Line feed); Char(Carriage return)); Char(Carriage return))

				For each ($line_t; $lines_c)
					If (Substring(Fnd_Text_Trim($line_t); 1; 2)#"//")

						For each ($marker_t; $markers_c)
							$start_i:=1
							$pos_i:=Position($marker_t; $line_t; $start_i)

							While ($pos_i>0)
								$start_i:=($pos_i+Length($marker_t))
								$end_i:=Position("]"; $line_t; $start_i)

								If ($end_i>0)
									$found_t:=Substring($line_t; $start_i; ($end_i-$start_i))
									$seenKey_t:=Lowercase($entry_o.name+"|"+$found_t)

									If ($seen_o[$seenKey_t]=Null)
										$seen_o[$seenKey_t]:=True
										$tableNumber_i:=0

										For ($j; 1; $lastTable_i)
											If ((Is table number valid($j)) && (Table name($j)=$found_t))
												$tableNumber_i:=$j
											End if
										End for

										If ($tableNumber_i=0)
											$problems_c.push($entry_o.name+": "+$method_t+" opens ["+$found_t+"], which is not a table in the catalog")

										Else
											If (Not(Folder("/PROJECT/Sources/TableForms/"+String($tableNumber_i)+"/"+$inputFormName_t; *).file("form.4DForm").exists))
												$problems_c.push($entry_o.name+": "+$method_t+" opens ["+$found_t+"], which has no \""+$inputFormName_t+"\" form, so the click raises a 4D error at run time; build that table's input form or leave the click-through out")
											End if
										End if
									End if
								End if

								$pos_i:=Position($marker_t; $line_t; $start_i)
							End while
						End for each
					End if
				End for each
			End if
		End if
	End for each

	//MARK:- 6h. Included lists
	// A subform container whose detail form is Fnd_Incl_List. Code attaches it by name at
	//   On Load, from the form method, an object method or a project method the form calls.
	$attachCall_t:="Fnd_Incl_Attach("
	$codeLoaded_b:=False
	$code_t:=""

	For each ($entry_o; $entries_c)
		$object_o:=$entry_o.object

		If (($entry_o.kind="object") && (Value type($object_o)=Is object) && ($object_o.type="subform") && ($object_o.detailForm="Fnd_Incl_List"))
			$listName_t:=$entry_o.name

			If ((String($object_o.dataSourceTypeHint)#"object") || (String($object_o.dataSource)#""))
				$problems_c.push($listName_t+": an included list needs expression type Object and its expression left empty, because Fnd_Incl supplies it; found dataSourceTypeHint \""+String($object_o.dataSourceTypeHint)+"\" and dataSource \""+String($object_o.dataSource)+"\"")
			End if

			If (Not($codeLoaded_b))
				$codeLoaded_b:=True
				$codeParts_c:=New collection

				If ((Value type($form_o.method)=Is text) && ($formFolder_folder.file($form_o.method).exists))
					$codeParts_c.push($formFolder_folder.file($form_o.method).getText())
				End if

				If ($omFolder_folder.exists)
					For each ($code_file; $omFolder_folder.files())
						If ($code_file.extension=".4dm")
							$codeParts_c.push($code_file.getText())
						End if
					End for each
				End if

				$methodsFolder_folder:=Folder("/PROJECT/Sources/Methods/"; *)

				If ($methodsFolder_folder.exists)
					For each ($code_file; $methodsFolder_folder.files())
						If ($code_file.extension=".4dm")
							$codeParts_c.push($code_file.getText())
						End if
					End for each
				End if

				$code_t:=$codeParts_c.join(Char(Line feed))
			End if

			If (Position("\""+$listName_t+"\""; $code_t; 1; *)=0)
				$problems_c.push($listName_t+": the list is never attached; expected Fnd_Incl_Attach(\""+$listName_t+"\"; ...) in the form's code or a project method, but the name appears in none")

			Else
				// Only a literal relation path can be checked; any other form of call is skipped.
				$start_i:=1
				$pos_i:=Position($attachCall_t; $code_t; $start_i; *)

				While ($pos_i>0)
					$start_i:=($pos_i+Length($attachCall_t))
					$tail_t:=Substring($code_t; $start_i; 400)

					If (($tableName_t#"") && (Match regex("^\\s*\"([^\"\\r\\n]*)\"\\s*;\\s*\"([^\"\\r\\n]*)\""; $tail_t; 1; $pos_ai; $len_ai)))
						$found_t:=Substring($tail_t; $pos_ai{1}; $len_ai{1})
						$path_t:=Substring($tail_t; $pos_ai{2}; $len_ai{2})

						If ((Length($found_t)=Length($listName_t)) && ($found_t=$listName_t) && ($path_t#""))
							$first_t:=Substring($path_t; 1; (Position("."; $path_t)>0) ? (Position("."; $path_t)-1) : Length($path_t))
							$dataClass_o:=ds[$tableName_t]

							// A table ORDA does not expose cannot be checked, so nothing is reported.
							If (Value type($dataClass_o)=Is object)
								$attribute_o:=$dataClass_o[$first_t]

								If (Not((Value type($attribute_o)=Is object) && (($attribute_o.kind="relatedEntities") || ($attribute_o.kind="relatedEntity"))))
									$problems_c.push($listName_t+": Fnd_Incl_Attach path \""+$path_t+"\" starts with \""+$first_t+"\", which is not a relation name (name_1toN or name_Nto1) on table "+$tableName_t)
								End if
							End if
						End if
					End if

					$pos_i:=Position($attachCall_t; $code_t; $start_i; *)
				End while
			End if
		End if
	End for each

	//MARK:- 7. formSizeAnchor
	If (Value type($form_o.formSizeAnchor)=Is text)
		$names_c:=$entries_c.extract("name")

		If ($names_c.indexOf($form_o.formSizeAnchor)<0)
			$problems_c.push("Form: formSizeAnchor names \""+$form_o.formSizeAnchor+"\" but no object has that name")
		End if
	End if

End if

//MARK:- Report
For each ($message_t; $problems_c)
	Fnd_Test_Assert(False; $message_t)
End for each

Fnd_Test_Assert(True; "Gen_FormCheck: "+$formPath_t+" checked, "+String($problems_c.length)+" problem(s)")
