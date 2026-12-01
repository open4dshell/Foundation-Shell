//%attributes = {"invisible":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_RouteScan --> Object

// Reads the code of every table form and project form in the host's Project/Sources folder
//   and classifies each form with Fnd_IO_RouteClassify. Also lists the host project methods
//   that handle On Validate without calling Fnd_Hook_IO_OnValidate. Needs the host's
//   sources on disk; without them the result is empty.

// Access: Private

// Parameters: None

// Returns:
//   $scan_o : Object : routes ({"<table number>/<lowercase form name>": "dialog" or "modify"}),
//      forms (collection of {table; tableName; form; route}) and methods (collection of names).
//      A project form has table number 0 and an empty table name.

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE()->$scan_o : Object

var $sources_folder; $tableForms_folder; $item_folder; $form_folder; $objectMethods_folder : 4D.Folder
var $file_file : 4D.File
var $tableNumbers_c; $formNames_c; $methodNames_c : Collection
var $tableNumber_i : Integer
var $formName_t; $code_t; $route_t; $key_t; $cr_t : Text

$cr_t:=Char(Carriage return)
$scan_o:=New object("routes"; New object; "forms"; New collection; "methods"; New collection)

$sources_folder:=Folder("/PROJECT/"; *).folder("Sources")  // * reaches the host from the component
$tableForms_folder:=$sources_folder.folder("TableForms")

//MARK: Table forms
If ($tableForms_folder.exists)
	// Sorted, so that the same sources always give the same result to compare with the saved file
	$tableNumbers_c:=New collection
	For each ($item_folder; $tableForms_folder.folders())
		$tableNumbers_c.push(Num($item_folder.name))
	End for each
	$tableNumbers_c:=$tableNumbers_c.sort()

	For each ($tableNumber_i; $tableNumbers_c)

		If (Is table number valid($tableNumber_i))
			$formNames_c:=New collection
			For each ($item_folder; $tableForms_folder.folder(String($tableNumber_i)).folders())
				$formNames_c.push($item_folder.name)
			End for each
			$formNames_c:=$formNames_c.sort()

			For each ($formName_t; $formNames_c)
				$form_folder:=$tableForms_folder.folder(String($tableNumber_i)).folder($formName_t)
				$code_t:=""

				If ($form_folder.file("method.4dm").exists)
					$code_t:=$form_folder.file("method.4dm").getText("UTF-8")
				End if

				$objectMethods_folder:=$form_folder.folder("ObjectMethods")
				If ($objectMethods_folder.exists)
					For each ($file_file; $objectMethods_folder.files())
						If ($file_file.extension=".4dm")
							$code_t:=$code_t+$cr_t+$file_file.getText("UTF-8")
						End if
					End for each
				End if

				$route_t:=Fnd_IO_RouteClassify($code_t)
				$key_t:=String($tableNumber_i)+"/"+Lowercase($formName_t; *)
				$scan_o.routes[$key_t]:=$route_t
				$scan_o.forms.push(New object("table"; $tableNumber_i; "tableName"; Table name($tableNumber_i); "form"; $formName_t; "route"; $route_t))
			End for each
		End if

	End for each
End if

//MARK: Project forms
// A project form has no table: table 0, and the key "0/<lowercase form name>"
If ($sources_folder.folder("Forms").exists)
	$formNames_c:=New collection
	For each ($item_folder; $sources_folder.folder("Forms").folders())
		$formNames_c.push($item_folder.name)
	End for each
	$formNames_c:=$formNames_c.sort()

	For each ($formName_t; $formNames_c)
		$form_folder:=$sources_folder.folder("Forms").folder($formName_t)
		$code_t:=""

		If ($form_folder.file("method.4dm").exists)
			$code_t:=$form_folder.file("method.4dm").getText("UTF-8")
		End if

		$objectMethods_folder:=$form_folder.folder("ObjectMethods")
		If ($objectMethods_folder.exists)
			For each ($file_file; $objectMethods_folder.files())
				If ($file_file.extension=".4dm")
					$code_t:=$code_t+$cr_t+$file_file.getText("UTF-8")
				End if
			End for each
		End if

		$route_t:=Fnd_IO_RouteClassify($code_t)
		$scan_o.routes["0/"+Lowercase($formName_t; *)]:=$route_t
		$scan_o.forms.push(New object("table"; 0; "tableName"; ""; "form"; $formName_t; "route"; $route_t))
	End for each
End if

//MARK: Project methods
If ($sources_folder.folder("Methods").exists)
	$methodNames_c:=New collection
	For each ($file_file; $sources_folder.folder("Methods").files())
		If (($file_file.extension=".4dm") && ($file_file.name#"Fnd_Hook_IO_OnValidate"))
			// The same rule as a form: a method that passes On Validate to the hook is already safe
			If (Fnd_IO_RouteClassify($file_file.getText("UTF-8"))="modify")
				$methodNames_c.push($file_file.name)
			End if
		End if
	End for each
	$scan_o.methods:=$methodNames_c.sort()
End if
