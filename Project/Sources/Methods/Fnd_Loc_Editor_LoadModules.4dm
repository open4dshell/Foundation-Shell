//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_Editor_LoadModules

// Loads the array of Modules names in the Localization Editor window.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jun 12, 2004
// Modified by : Vincent Tournier (12/9/2011)
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $moduleNumber_i : Integer
ARRAY TEXT($moduleNames_at; 0)  // The developer's module names, from the host list
ARRAY TEXT($components_at; 0)
ARRAY TEXT($tempStringsEN_at; 0)

Form.ModuleModified_b:=False  // Gets set to True when the user modifies something.
Form.ModuleName_t:=""  // The editable name of the currently selected module.

// The list of modules is a combination of all Foundation modules and any modules
// the developer has added.  Duplicates and empty entries are then removed.

// Load the Foundation component module names.
Fnd_Gen_ComponentData(->$components_at)  // Get a list of Foundation components.
Form.Modules_c:=New collection
ARRAY TO COLLECTION(Form.Modules_c; $components_at)

// Load the developer's module names.

// BEGIN Modification by : Vincent TOURNIER(9/12/11)
// LIST TO ARRAY("Fnd_Loc_EditorModules*";◊Fnd_Loc_moduleNames_at)
Fnd_Loc_ListToArray("Fnd_Loc_EditorModules*"; ->$moduleNames_at)
// END Modification by : Vincent TOURNIER(9/12/11)

For ($moduleNumber_i; 1; Size of array($moduleNames_at))
	If (Form.Modules_c.indexOf($moduleNames_at{$moduleNumber_i})=-1)
		Form.Modules_c.insert(0; $moduleNames_at{$moduleNumber_i})
	End if
End for

Form.Modules_c.sort()
Form.Modules_c:=Form.Modules_c  // Refreshes the list box.

// Verify all of the lists are still there.  Remove any empty lists.
For ($moduleNumber_i; Form.Modules_c.length-1; 0; -1)  // The modules are a collection, so this is 0-based.
	Fnd_Loc_ListToArray(Form.Modules_c[$moduleNumber_i]; ->$tempStringsEN_at)
	If (Size of array($tempStringsEN_at)=0)
		Form.Modules_c.remove($moduleNumber_i)
	End if 
End for 
Form.Modules_c:=Form.Modules_c  // Refreshes the list box.

Form.ModulePos_i:=0
LISTBOX SELECT ROW(*; "Fnd_Loc_EditorModules_at"; 0; lk remove from selection)
Fnd_Loc_Editor_ClickOnModsList

Form.GroupPos_i:=0
LISTBOX SELECT ROW(*; "Fnd_Loc_EditorGroups_at"; 0; lk remove from selection)
Fnd_Loc_Editor_ClickOnGroupList

Form.CodePos_i:=0
LISTBOX SELECT ROW(*; "Fnd_Loc_EditorCodes_at"; 0; lk remove from selection)
Fnd_Loc_Editor_ClickOnCodesList
