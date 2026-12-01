//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ContextMenuPrepare ({editLimit})

// Starts an output list's contextual menu with Foundation's standard items. Call it
//   first in Fnd_Hook_Out_ContextMenu, add your own items with Fnd_Out_ContextMenuAdd,
//   then call Fnd_Out_ContextMenuExecute to show the menu.
// The items, in order: New, a separator, Edit Record or Edit Records, a separator,
//   Delete, a separator, Show Subset, Omit Subset. Each is always there, and is
//   disabled when it does not apply. Leave this call out to offer only your own items.

// Access: Shared

// Parameters:
//   $editLimit_i : Integer : The most records Edit offers at once (optional; default 10)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-28
// ----------------------------------------------------

#DECLARE($editLimit_i : Integer)

var $numSelected_i : Integer
var $aSelectionExists_b : Boolean
var $editTitle_t : Text

Fnd_Out_Init

If ($editLimit_i<1)  // Not passed
	$editLimit_i:=10
End if 

// Most of the items depend on whether any rows are highlighted, so that is worked out first.
If (Fnd.out.contextMenu.selected#Null)
	$numSelected_i:=Fnd.out.contextMenu.selected.length
End if 
$aSelectionExists_b:=($numSelected_i>0)

// Item 1: New Record
Fnd_Out_ContextMenuAdd(Fnd_Loc_GetString("Fnd_Menu"; "EnterNewRecord"); "Fnd_Rec_NewRecord")

// Item 2: a separator line
Fnd_Out_ContextMenuAdd("-")

// Item 3: Edit Record, Edit Records, or a disabled line saying why not.
//   Not localised: Fnd_Menu has no string for these titles.
Case of 
	: ($numSelected_i<=1)
		$editTitle_t:="Edit Record"
		
	: ($numSelected_i<=$editLimit_i)
		$editTitle_t:="Edit Records"
		
	Else 
		$editTitle_t:="Edit Records — more than "+String($editLimit_i)+" highlighted"
End case 
Fnd_Out_ContextMenuAdd($editTitle_t; "Fnd_Out_EditRecord"; $aSelectionExists_b && ($numSelected_i<=$editLimit_i))

// Item 4: a separator line
Fnd_Out_ContextMenuAdd("-")

// Item 5: Delete
Fnd_Out_ContextMenuAdd(Fnd_Loc_GetString("Fnd_Menu"; "EnterDeleteSubset"); "Fnd_Rec_DeleteUserSet"; $aSelectionExists_b)

// Item 6: a separator line
Fnd_Out_ContextMenuAdd("-")

// Items 7 and 8: Show Subset and Omit Subset
Fnd_Out_ContextMenuAdd(Fnd_Loc_GetString("Fnd_Menu"; "SelectShowSubset"); "Fnd_Rec_ShowSubset"; $aSelectionExists_b)
Fnd_Out_ContextMenuAdd(Fnd_Loc_GetString("Fnd_Menu"; "SelectOmitSubset"); "Fnd_Rec_OmitSubset"; $aSelectionExists_b)
