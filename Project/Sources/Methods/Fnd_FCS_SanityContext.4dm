//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_SanityContext --> Object

// Reads every table form and project form of the host from its sources on disk, ready for the
//   checks Fnd_FCS_SanityCheck runs: table forms by table number then form name, then project
//   forms by name. In a compiled host, or one without its sources, sources is False and no
//   form is read.

// Access: Private

// Parameters: None

// Returns:
//   $context_o : Object : sources (Boolean), note (why there are no sources, or "") and forms,
//      a collection with one object per form: table (number, 0 for a project form), tableName,
//      form, label (such as "[Invoices].Input" or "MyDialog (project form)"), json (the parsed
//      form.4DForm, or Null), parseError (why json is Null, or ""), formMethod (the form
//      method's code, or Null when the form has none), objectMethods (code by method file
//      name, which is the object's name) and dialogOn (True when DIALOG is turned on for the
//      form, its table or the host, as Fnd_IO_UseDialog would answer once the form is cleared)

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE()->$context_o : Object

var $sources_folder; $parent_folder; $form_folder; $item_folder : 4D.Folder
var $file_file : 4D.File
var $tableNumbers_c; $formNames_c : Collection
var $tableNumber_i; $pass_i : Integer
var $formName_t; $text_t; $oldHandler_t; $key_t : Text
var $entry_o; $io_o : Object
var $parsed_v : Variant

$context_o:=New object("sources"; False; "note"; ""; "forms"; New collection)
$sources_folder:=Folder("/PROJECT/"; *).folder("Sources")  // * reaches the host from the component
$io_o:=Storage.Fnd.IO  // Null when Fnd_IO has never been initialised

Case of
	: (Is compiled mode(*))
		$context_o.note:="The host is running compiled, so its form sources cannot be read and nothing was checked."

	: (Not($sources_folder.exists))
		$context_o.note:="The host has no Project/Sources folder on disk, so nothing was checked."

	Else
		$context_o.sources:=True

		// Pass 1 reads TableForms/<table number>/<form>, pass 2 reads Forms/<form>
		For ($pass_i; 1; 2)
			$tableNumbers_c:=New collection

			If ($pass_i=1)
				If ($sources_folder.folder("TableForms").exists)
					For each ($item_folder; $sources_folder.folder("TableForms").folders())
						If (Is table number valid(Num($item_folder.name)))
							$tableNumbers_c.push(Num($item_folder.name))
						End if
					End for each
				End if
				$tableNumbers_c:=$tableNumbers_c.sort()
			Else
				If ($sources_folder.folder("Forms").exists)
					$tableNumbers_c.push(0)
				End if
			End if

			For each ($tableNumber_i; $tableNumbers_c)
				If ($tableNumber_i=0)
					$parent_folder:=$sources_folder.folder("Forms")
				Else
					$parent_folder:=$sources_folder.folder("TableForms").folder(String($tableNumber_i))
				End if

				$formNames_c:=New collection
				For each ($item_folder; $parent_folder.folders())
					$formNames_c.push($item_folder.name)
				End for each

				For each ($formName_t; $formNames_c.sort())
					$form_folder:=$parent_folder.folder($formName_t)

					$entry_o:=New object("table"; $tableNumber_i; "tableName"; ""; "form"; $formName_t; "label"; ""; \
						"json"; Null; "parseError"; ""; "formMethod"; Null; "objectMethods"; New object; "dialogOn"; False)

					If ($tableNumber_i=0)
						$entry_o.label:=$formName_t+" (project form)"
					Else
						$entry_o.tableName:=Table name($tableNumber_i)
						$entry_o.label:="["+$entry_o.tableName+"]."+$formName_t
					End if

					//MARK: The form
					$file_file:=$form_folder.file("form.4DForm")
					If (Not($file_file.exists))
						$entry_o.parseError:="form.4DForm is missing from the form's folder."
					Else
						$text_t:=$file_file.getText()
						If ((Length($text_t)>0) && (Character code(Substring($text_t; 1; 1))=65279))
							$text_t:=Substring($text_t; 2)
						End if

						$parsed_v:=Null
						$oldHandler_t:=Method called on error
						ON ERR CALL("Fnd_Gen_SilentError")
						$parsed_v:=JSON Parse($text_t)
						ON ERR CALL($oldHandler_t)

						If (Value type($parsed_v)=Is object)
							$entry_o.json:=$parsed_v
						Else
							$entry_o.parseError:="form.4DForm does not parse as a JSON object."
						End if
					End if

					//MARK: Its form method, which runs only when the form names its file
					If ($entry_o.json#Null)
						If (Value type($entry_o.json.method)=Is text)
							$file_file:=$form_folder.file($entry_o.json.method)
							If ($file_file.exists)
								$entry_o.formMethod:=$file_file.getText("UTF-8")
							End if
						End if
					End if

					//MARK: Its object methods
					If ($form_folder.folder("ObjectMethods").exists)
						For each ($file_file; $form_folder.folder("ObjectMethods").files())
							If ($file_file.extension=".4dm")
								$entry_o.objectMethods[$file_file.name]:=$file_file.getText("UTF-8")
							End if
						End for each
					End if

					//MARK: DIALOG, as Fnd_IO_UseDialog decides it, the scan apart
					If (($tableNumber_i>0) && ($io_o#Null))
						$key_t:=String($tableNumber_i)+"/"+Lowercase($formName_t; *)
						Case of
							: (($io_o.dialogForms#Null) && (Value type($io_o.dialogForms[$key_t])=Is boolean))
								$entry_o.dialogOn:=$io_o.dialogForms[$key_t]

							: (($io_o.dialogTables#Null) && (Value type($io_o.dialogTables[String($tableNumber_i)])=Is boolean))
								$entry_o.dialogOn:=$io_o.dialogTables[String($tableNumber_i)]

							Else
								$entry_o.dialogOn:=Bool($io_o.dialogHost)
						End case
					End if

					$context_o.forms.push($entry_o)
				End for each
			End for each
		End for
End case
