//%attributes = {"invisible":true,"folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_EditorRetireLegacy

// Offers to retire the property list that preceded the JSON preferences file,
//   and renames it to <DatabaseName>-superseded.XML when the offer is taken.

// Nothing has written the property list since the preferences became JSON, and
//   Fnd_Pref_LoadLocalPrefs stopped reading it the moment the JSON file
//   appeared. It is left on disk as downgrade insurance, which means a stale
//   file sits beside the live one indefinitely. Renaming it keeps the values
//   without leaving anything that reads like the current file.

// Offered by the Save action only. Apply writes the store without asking, as
//   it does for everything else.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-26
// ----------------------------------------------------

var $legacyPath_t; $jsonPath_t; $retiredName_t : Text
var $button_i : Integer
var $legacy_file; $retired_file : 4D.File

$legacyPath_t:=Fnd_Pref_LegacyPath
$jsonPath_t:=Fnd_Pref_Path

// Both have to be there. Without the JSON file the property list is still the
//   only copy of the preferences, and retiring it would throw them away.
If ((Test path name($legacyPath_t)=Is a document) && (Test path name($jsonPath_t)=Is a document))

	$retiredName_t:=Fnd_Gen_GetDatabaseInfo("DatabaseName")+"-superseded.XML"

	Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)
	Fnd_Wnd_Type(Movable form dialog box)
	Fnd_Dlg_SetText("Retire the old preferences file?"; \
		"The preferences are read from and written to a JSON file now. The property "+\
		"list beside it has not been read since that file appeared, and its values "+\
		"are out of date. Retiring it renames it to \""+$retiredName_t+"\", so nothing "+\
		"is thrown away and nothing can be mistaken for the current file.")
	Fnd_Dlg_SetIcon(Fnd_Dlg_NoteIcon)
	Fnd_Dlg_SetButtons("Retire"; "*")

	$button_i:=Fnd_Dlg_Display

	If ($button_i=1)

		$retired_file:=File(Fnd_Gen_GetDatabaseInfo("PrefsFolder")+$retiredName_t; fk platform path)

		// An earlier retirement leaves one of these behind, and rename refuses
		//   to write over a name that is already taken.
		If ($retired_file.exists)
			$retired_file.delete()

		End if

		$legacy_file:=File($legacyPath_t; fk platform path)
		$legacy_file.rename($retiredName_t)

	End if

End if
