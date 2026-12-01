// ----------------------------------------------------
// Object Method: ◊Fnd_Loc_EditorAddModuleButton_i

// Created by Dave Batton on Jun 11, 2004
// Modified by : Vincent Tournier (06/17/2011)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $listName_t : Text
var $element_i : Integer
ARRAY TEXT($modules_at; 0)

Case of
	: (Form event code=On Clicked)
		Fnd_Loc_Editor_SaveList  // Save any previously made changes.

		$listName_t:=Request("Enter the new module name:"; "untitled_module")

		If (OK=1)
			$listName_t:=Replace string($listName_t; " "; "_")
			$element_i:=Form.Modules_c.indexOf($listName_t)  // 0-based; -1 if not found.
			If ($element_i=-1)
				Form.Modules_c.push($listName_t)
				Form.Modules_c.sort()
				Form.Modules_c:=Form.Modules_c  // Refreshes the list box.
				$element_i:=Form.Modules_c.indexOf($listName_t)

				// BEGIN Modified by : Vincent Tournier (06/17/2011)
				//ARRAY TO LIST(◊Fnd_Loc_EditorModules_at;"Fnd_Loc_EditorModules*")
				COLLECTION TO ARRAY(Form.Modules_c; $modules_at)
				Fnd_Loc_ArrayToList(->$modules_at; "Fnd_Loc_EditorModules*")
				// END Modified by : Vincent Tournier (06/17/2011)


				// Don't set ◊Fnd_Loc_EditorModuleModified_b to True here.  If they
				//   don't add anything to the list, we don't want to save it.

			End if

			Form.ModulePos_i:=$element_i+1
			LISTBOX SELECT ROW(*; "Fnd_Loc_EditorModules_at"; Form.ModulePos_i; lk replace selection)
			Fnd_Loc_Editor_ClickOnModsList
		End if
End case
