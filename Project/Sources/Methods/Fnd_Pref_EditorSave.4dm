//%attributes = {"invisible":true,"folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_EditorSave

// Writes the rows the editor has changed through to the store, then saves the
//   preferences to disk. The rows are already validated: Fnd_Pref_EditorApply
//   refuses a value that cannot convert, so nothing invalid reaches here.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-16
// ----------------------------------------------------

var $row_o : Object
var $edited_c : Collection

$edited_c:=Form.allPreferences.query("edited = :1"; True)

If ($edited_c.length>0)

	If (Not(Semaphore(Fnd_Pref_Semaphore; Fnd_Pref_SemaphoreTimeout)))

		For each ($row_o; $edited_c)
			Fnd_Pref_SetValue(String($row_o.name); Num($row_o.type); String($row_o.value); $row_o.scope)
			$row_o.edited:=False
		End for each

		CLEAR SEMAPHORE(Fnd_Pref_Semaphore)

	Else
		Fnd_Gen_BugAlert("Fnd_Pref_EditorSave"; "Timed-out waiting for the semaphore.")
	End if

End if

// Outside the hold above: Fnd_Pref_SavePrefs takes the same semaphore itself,
//   and a second grab from the same process would wait out the timeout.
Fnd_Pref_SavePrefs
