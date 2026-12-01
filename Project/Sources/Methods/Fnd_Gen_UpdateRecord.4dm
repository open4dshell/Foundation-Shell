//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_UpdateRecord ({$record_o : Object}) --> Object

// Reads or writes the host's record of the Foundation release its developer last answered the
//   start-up notice for: Settings/Foundation.json, in the host's package folder beside its
//   Project folder. With no parameter, returns the record, or Null if there is no file or it
//   cannot be read. With an object, writes it as that file (the Settings folder is made if it
//   is not there) and returns it, or returns Null if it could not be written.

// Access: Private

// Parameters:
//   $record_o : Object : The record to write, such as {lastSeenVersion: "6.0.0"; notice: True} (optional)

// Returns:
//   $current_o : Object : The record, or Null

// Created by Wayne Stewart (Claude) on 2026-11-20
// ----------------------------------------------------

#DECLARE($record_o : Object)->$current_o : Object

var $numberOfParameters_i : Integer
var $oldHandler_t : Text
var $record_file : 4D.File
var $settings_folder : 4D.Folder

$numberOfParameters_i:=Count parameters
$record_file:=File("/PACKAGE/Settings/Foundation.json"; *)  // * : the host's package, not Foundation's

If ($record_file#Null)

	If (($numberOfParameters_i=0) || ($record_o=Null))

		If ($record_file.exists)
			$oldHandler_t:=Method called on error
			ON ERR CALL("Fnd_Gen_SilentError")
			$current_o:=JSON Parse($record_file.getText("UTF-8"))
			ON ERR CALL($oldHandler_t)  // Anything that is not an object leaves $current_o Null
		End if

	Else
		$settings_folder:=Folder("/PACKAGE/Settings"; *)
		$oldHandler_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")

		If (Not($settings_folder.exists))
			$settings_folder.create()
		End if

		$record_file.setText(JSON Stringify($record_o; *); "UTF-8-no-bom"; Document with LF)
		ON ERR CALL($oldHandler_t)

		If ($record_file.exists)
			$current_o:=$record_o
		End if

	End if
End if
