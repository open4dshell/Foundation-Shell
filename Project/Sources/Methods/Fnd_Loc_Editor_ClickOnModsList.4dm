//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_Editor_ClickOnModsList

// Called from the localization editor when a module name is clicked, or
//   when another object changes the selected list item

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jun 11, 2004
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $groupNumber_i; $itemNumber_i : Integer
ARRAY TEXT($tempCodes_at; 0)
ARRAY TEXT($tempStringsEN_at; 0)
ARRAY TEXT($tempStringsXX_at; 0)

Fnd_Loc_Editor_SaveList  // Save any previously made changes.


Form.GroupCodes_c:=New collection
Form.StringsEN_c:=New collection
Form.StringsXX_c:=New collection

Form.Groups_c:=New collection  // The list of groups.

If (Form.ModulePos_i=0)
	Form.ModuleName_t:=""
	OBJECT SET ENTERABLE(*; "Fnd_Loc_EditorModuleName_t"; False)
	Form.OriginalModName_t:=""
	OBJECT SET ENABLED(*; "Fnd_Loc_EditorDeleteModButton_i"; False)
	OBJECT SET ENABLED(*; "Fnd_Loc_EditorAddGroupButton_i"; False)

Else
	Form.ModuleName_t:=Form.Modules_c[Form.ModulePos_i-1]
	//SET ENTERABLE(◊Fnd_Loc_EditorModuleName_t;True)
	//HIGHLIGHT TEXT(◊Fnd_Loc_EditorModuleName_t;1;MAXTEXTLEN )

	Form.OriginalModName_t:=Form.Modules_c[Form.ModulePos_i-1]

	// Load the lists.
	Fnd_Loc_ListToArray(Form.OriginalModName_t; ->$tempCodes_at)
	Fnd_Loc_ListToArray(Form.OriginalModName_t+"_EN"; ->$tempStringsEN_at)
	Fnd_Loc_ListToArray(Form.OriginalModName_t+"_"+Form.Language2Code_t; ->$tempStringsXX_at)

	// Make sure all of the arrays are the same size.
	ARRAY TEXT($tempStringsEN_at; Size of array($tempCodes_at))
	ARRAY TEXT($tempStringsXX_at; Size of array($tempCodes_at))

	If (Size of array($tempCodes_at)>0)
		If ($tempCodes_at{1}#"  ` @")  // If it doesn't start with a group, it won't work right.  So create a group.
			INSERT IN ARRAY($tempCodes_at; 1)
			INSERT IN ARRAY($tempStringsEN_at; 1)
			INSERT IN ARRAY($tempStringsXX_at; 1)
			$tempCodes_at{1}:="  ` untitled group"
			$tempStringsEN_at{1}:=$tempCodes_at{1}
			$tempStringsXX_at{1}:=$tempCodes_at{1}
			Form.ModuleModified_b:=True
		End if
	End if

	$groupNumber_i:=-1  // The groups are a collection, so this is 0-based.
	For ($itemNumber_i; 1; Size of array($tempCodes_at))
		Case of
			: ($tempCodes_at{$itemNumber_i}="  ` @")
				$groupNumber_i:=$groupNumber_i+1
				Form.Groups_c.push(Substring($tempCodes_at{$itemNumber_i}; 5))
				Form.GroupCodes_c.push(New collection)
				Form.StringsEN_c.push(New collection)
				Form.StringsXX_c.push(New collection)

			: ($tempCodes_at{$itemNumber_i}="")
				// Ignore blank lines.

			Else
				Form.GroupCodes_c[$groupNumber_i].push($tempCodes_at{$itemNumber_i})
				Form.StringsEN_c[$groupNumber_i].push($tempStringsEN_at{$itemNumber_i})
				Form.StringsXX_c[$groupNumber_i].push($tempStringsXX_at{$itemNumber_i})
		End case
	End for

	Form.Groups_c:=Form.Groups_c  // Refreshes the list box.
	
	OBJECT SET ENABLED(*; "Fnd_Loc_EditorDeleteModButton_i"; True)
	OBJECT SET ENABLED(*; "Fnd_Loc_EditorAddGroupButton_i"; True)
End if

Form.GroupPos_i:=0
LISTBOX SELECT ROW(*; "Fnd_Loc_EditorGroups_at"; 0; lk remove from selection)
Fnd_Loc_Editor_ClickOnGroupList
