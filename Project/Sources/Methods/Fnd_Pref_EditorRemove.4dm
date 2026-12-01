//%attributes = {"invisible":true,"folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_EditorRemove

// Deletes the preference selected in the editor's list box, after asking.

// Deleting is the safe half of this editor: a preference that is gone is
//   recreated with its default the next time something asks for it, where a
//   value edited into nonsense is carried until someone notices. The
//   confirmation is there because it is still someone's stored setting.

// Access: Private

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-15
// ----------------------------------------------------

var $row_o : Object
var $removed_b : Boolean

$row_o:=Form.currentPreference

If ($row_o#Null)

	CONFIRM("Delete the preference \""+String($row_o.name)+"\"?"; "Delete"; "Cancel")

	If (OK=1)

		$removed_b:=Fnd_Pref_Remove(String($row_o.name); $row_o.scope)

		If ($removed_b)
			Fnd_Pref_EditorLoad

		Else
			// The store and the list box disagreed, which means something else
			//   changed the preferences while this was open.
			Fnd_Gen_BugAlert("Fnd_Pref_EditorRemove"; "\""+String($row_o.name)+"\" was already gone.")
			Fnd_Pref_EditorLoad

		End if

	End if

End if
