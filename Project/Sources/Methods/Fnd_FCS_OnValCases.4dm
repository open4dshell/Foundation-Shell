//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValCases --> Collection

// Lists the host methods that handle On Validate, whether or not they call
//   Fnd_Hook_IO_OnValidate (see Fnd_FCS_OnValHandling), read from the host's sources on disk:
//   table forms by table number then form name, each form method before its object methods;
//   then project forms by name; then project methods. Needs the host's sources on disk;
//   without them the list is empty.

// Access: Private

// Parameters: None

// Returns:
//   $cases_c : Collection : one object per method: kind ("form", "object" or "project"),
//      table (number, 0 for a project form or method), tableName ("" likewise), form, object
//      (the object's name, or ""), name (a display name, safe in a file name), title (the
//      heading, such as "[Invoices].Input, form method"), path (the 4D method path) and
//      status ("pending")

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE()->$cases_c : Collection

var $sources_folder; $form_folder; $item_folder; $parent_folder : 4D.Folder
var $file_file : 4D.File
var $tableNumbers_c; $formNames_c; $objectNames_c; $methodNames_c : Collection
var $tableNumber_i; $pass_i : Integer
var $formName_t; $objectName_t; $label_t; $path_t; $methodName_t : Text
var $case_o : Object

$cases_c:=New collection
$sources_folder:=Folder("/PROJECT/"; *).folder("Sources")  // * reaches the host from the component

//MARK: Table forms, then project forms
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

			If ($tableNumber_i=0)
				$label_t:=$formName_t+" (project form)"
			Else
				$label_t:="["+Table name($tableNumber_i)+"]."+$formName_t
			End if

			// The form method first
			$file_file:=$form_folder.file("method.4dm")
			If ($file_file.exists)
				If (Fnd_FCS_OnValHandling($file_file.getText("UTF-8"))#"none")
					If ($tableNumber_i=0)
						$path_t:=METHOD Get path(Path project form; $formName_t; *)
					Else
						$path_t:=METHOD Get path(Path table form; Table($tableNumber_i)->; $formName_t; *)
					End if
					$case_o:=New object("kind"; "form"; "table"; $tableNumber_i; "tableName"; ""; "form"; $formName_t; "object"; ""; \
						"name"; $label_t; "title"; $label_t+", form method"; "path"; $path_t; "status"; "pending")
					If ($tableNumber_i#0)
						$case_o.tableName:=Table name($tableNumber_i)
					End if
					$cases_c.push($case_o)
				End if
			End if

			// Then its object methods, by object name
			If ($form_folder.folder("ObjectMethods").exists)
				$objectNames_c:=New collection
				For each ($file_file; $form_folder.folder("ObjectMethods").files())
					If (($file_file.extension=".4dm") && (Fnd_FCS_OnValHandling($file_file.getText("UTF-8"))#"none"))
						$objectNames_c.push($file_file.name)
					End if
				End for each

				For each ($objectName_t; $objectNames_c.sort())
					If ($tableNumber_i=0)
						$path_t:=METHOD Get path(Path project form; $formName_t; $objectName_t; *)
					Else
						$path_t:=METHOD Get path(Path table form; Table($tableNumber_i)->; $formName_t; $objectName_t; *)
					End if
					$case_o:=New object("kind"; "object"; "table"; $tableNumber_i; "tableName"; ""; "form"; $formName_t; "object"; $objectName_t; \
						"name"; $label_t+"."+$objectName_t; "title"; $label_t+", object method of "+$objectName_t; "path"; $path_t; "status"; "pending")
					If ($tableNumber_i#0)
						$case_o.tableName:=Table name($tableNumber_i)
					End if
					$cases_c.push($case_o)
				End for each
			End if
		End for each
	End for each
End for

//MARK: Project methods
If ($sources_folder.folder("Methods").exists)
	$methodNames_c:=New collection
	For each ($file_file; $sources_folder.folder("Methods").files())
		If (($file_file.extension=".4dm") && ($file_file.name#"Fnd_Hook_IO_OnValidate"))
			If (Fnd_FCS_OnValHandling($file_file.getText("UTF-8"))#"none")
				$methodNames_c.push($file_file.name)
			End if
		End if
	End for each

	For each ($methodName_t; $methodNames_c.sort())
		$cases_c.push(New object("kind"; "project"; "table"; 0; "tableName"; ""; "form"; ""; "object"; ""; \
			"name"; $methodName_t; "title"; $methodName_t+", project method"; "path"; METHOD Get path(Path project method; $methodName_t; *); "status"; "pending"))
	End for each
End if
