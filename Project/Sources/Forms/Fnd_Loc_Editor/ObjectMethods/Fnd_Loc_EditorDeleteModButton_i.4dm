// ----------------------------------------------------

// Object Method: ◊Fnd_Loc_EditorDeleteModButton_i


// Created by Dave Batton on Jun 11, 2004
// Modified by : Vincent Tournier (06/17/2011)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $listName_t : Text
var $element_i : Integer
ARRAY TEXT($modules_at; 0)
ARRAY TEXT($tempStringsEN_at; 0)

Case of
	: (Form event code=On Clicked)
		CONFIRM("Are you sure you want to delete this localization module?  This cannot be undone."; "Delete")

		If (OK=1)
			Form.Modules_c.remove(Form.ModulePos_i-1)
			Form.Modules_c:=Form.Modules_c  // Refreshes the list box.

			// BEGIN Modified by : Vincent Tournier (06/17/2011)
			//ARRAY TO LIST(◊Fnd_Loc_EditorModules_at;"Fnd_Loc_EditorModules*")
			COLLECTION TO ARRAY(Form.Modules_c; $modules_at)
			Fnd_Loc_ArrayToList(->$modules_at; "Fnd_Loc_EditorModules*")
			// END Modified by : Vincent Tournier (06/17/2011)

			ARRAY TEXT($tempStringsEN_at; 1)
			$tempStringsEN_at{1}:="  ` Please delete this list."
			Fnd_Loc_Editor_ArrayToList(->$tempStringsEN_at; Form.ModuleName_t)
			Fnd_Loc_Editor_ArrayToList(->$tempStringsEN_at; Form.ModuleName_t+"_EN")
			Fnd_Loc_Editor_ArrayToList(->$tempStringsEN_at; Form.ModuleName_t+"_"+Form.Language2Code_t)

			Form.ModulePos_i:=0
			LISTBOX SELECT ROW(*; "Fnd_Loc_EditorModules_at"; 0; lk remove from selection)
			Fnd_Loc_Editor_ClickOnModsList
			ALERT("The lists have been marked for deletion in 4D's List Editor. "+"Please delete these lists at your convenience.")
		End if
End case
