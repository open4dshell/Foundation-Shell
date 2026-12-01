//%attributes = {"invisible":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_RoutesLoad

// Loads the input form routes into Storage.Fnd.IO.routes and sets Storage.Fnd.IO.routesLoaded.
//   In an interpreted host with its sources on disk, scans the forms (Fnd_IO_RouteScan); when
//   the result differs from Resources/Foundation/Fnd_IO_FormRoutes.json, saves it there (only if
//   that folder exists) and reports the forms left on MODIFY RECORD and the methods to check.
//   Otherwise reads that file; without it there are no routes.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

var $folder_folder : 4D.Folder
var $file_file : 4D.File
var $saved_o; $scan_o; $routes_o; $form_o : Object
var $text_t; $oldHandler_t; $name_t : Text
var $changed_b : Boolean

Fnd_IO_Init

$folder_folder:=Folder("/RESOURCES/"; *).folder("Foundation")  // * reaches the host from the component
$file_file:=$folder_folder.file("Fnd_IO_FormRoutes.json")
$saved_o:=Null

If ($file_file.exists)
	$text_t:=$file_file.getText("UTF-8")
	$oldHandler_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	$saved_o:=JSON Parse($text_t)
	ON ERR CALL($oldHandler_t)
End if

If ((Not(Is compiled mode(*))) && (Folder("/PROJECT/"; *).folder("Sources").exists))
	$scan_o:=Fnd_IO_RouteScan
	$routes_o:=$scan_o.routes

	If ($saved_o=Null)
		$changed_b:=True
	Else
		$changed_b:=(Compare strings(JSON Stringify($scan_o); JSON Stringify($saved_o); sk char codes)#0)
	End if

	If ($changed_b)
		// The folder is made by Foundation's installer, with the developer's agreement; never here
		If ($folder_folder.exists)
			$file_file.setText(JSON Stringify($scan_o; *))
		End if

		If ((Fnd_Gen_RunningInHost) && (Not(Fnd_Test_IsRunning)))
			For each ($form_o; $scan_o.forms.query("route = :1"; "modify"))
				If ($form_o.table=0)
					Fnd_Gen_GeneratedReport($form_o.form+" (project form)"; "uses On Validate without calling Fnd_Hook_IO_OnValidate.")
				Else
					Fnd_Gen_GeneratedReport("["+$form_o.tableName+"]."+$form_o.form; "opens with MODIFY RECORD: it uses On Validate without calling Fnd_Hook_IO_OnValidate.")
				End if
			End for each

			For each ($name_t; $scan_o.methods)
				Fnd_Gen_GeneratedReport($name_t; "mentions On Validate: check which form it serves.")
			End for each

			Fnd_Gen_GeneratedReport  // Shows what was recorded, if anything
		End if
	End if

Else
	If (($saved_o#Null) && (Value type($saved_o.routes)=Is object))
		$routes_o:=$saved_o.routes
	Else
		$routes_o:=New object
	End if
End if

Use (Storage.Fnd.IO)
	Storage.Fnd.IO.routes:=OB Copy($routes_o; ck shared)
	Storage.Fnd.IO.routesLoaded:=True
End use
