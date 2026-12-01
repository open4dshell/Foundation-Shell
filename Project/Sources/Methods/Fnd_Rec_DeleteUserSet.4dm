//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Rec","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Rec_DeleteUserSet

// Deletes the highlighted records in the current selection (the "UserSet").
// Asks the user first if they're sure the records should be deleted.
// Designed to be called from the Delete button on the toolbar or from a Delete menu item.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Aug 20, 2003
// Modified by Dave Batton on Feb 20, 2004
//   Define the UserSet by calling Fnd_Grid_MakeSetFromSelection if it's available.
// Modified by Dave Batton on May 30, 2004
//   Changed the Fnd_Loc_GetString calls to Fnd_Gen_GetString calls.
// Modified by Dave Batton on Dec 8, 2005
//   Fixed a problem with the locked records alert. It wasn't displaying the number properly.
//   Replaced the Fnd_Rec_Alert and Fnd_Rec_Confirm calls with matching calls to the Dialog component.
// Modified by Dave Batton on Feb 26, 2006
//   Change the Fnd_Wnd_Set calls to use the new method names.
//   Added support for the Fnd_Out component.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $totalRecords_i; $lockedRecords_i : Integer
var $allowDelete_b; $usingFndOut_b : Boolean
var $listBox_es; $selected_es; $notDropped_es : Object

Fnd_Rec_Init

Fnd_Gen_Trace

$usingFndOut_b:=Fnd_Out_Active
$allowDelete_b:=True

If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Rec_Delete")=1)
	EXECUTE METHOD("Fnd_Hook_Rec_Delete"; $allowDelete_b)
End if 

If ($allowDelete_b)  // Only if the developer wants Foundation to handle it.
	
	If ($usingFndOut_b)
		$listBox_es:=Form.listData.copy()
		$selected_es:=Form.selectedItems.copy()
		$totalRecords_i:=$selected_es.length
	Else 
		$totalRecords_i:=Records in set("UserSet")
	End if 
	
	Fnd_Wnd_Title(Fnd_Gen_GetString("Fnd_Rec"; "DeleteWindowTitle"))
	Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)
	Case of 
		: ($totalRecords_i=0)
			Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_Rec"; "MustHighlightFirst"))
			OK:=0
		: ($totalRecords_i=1)
			OK:=Fnd_Dlg_Confirm(Fnd_Gen_GetString("Fnd_Rec"; "ConfirmDeleteOne"))
		Else 
			OK:=Fnd_Dlg_Confirm(Fnd_Gen_GetString("Fnd_Rec"; "ConfirmDeleteMany"; String($totalRecords_i)))
	End case 
	
	
	If (OK=1)
		If ($usingFndOut_b)
			$listBox_es:=$listBox_es.minus($selected_es).copy()
			$notDropped_es:=Form.selectedItems.drop().copy()
			If ($notDropped_es#Null)
				$lockedRecords_i:=$notDropped_es.length
				If ($lockedRecords_i>0)
					$listBox_es:=$listBox_es.or($notDropped_es).copy()
				End if 
			End if 
			
		Else 
			CREATE SET(Fnd_Gen_CurrentTable->; "Fnd_Rec_OriginalSet")
			DIFFERENCE("Fnd_Rec_OriginalSet"; "UserSet"; "Fnd_Rec_OriginalSet")
			USE SET("UserSet")
			DELETE SELECTION(Fnd_Gen_CurrentTable->)
			USE SET("Fnd_Rec_OriginalSet")
			CLEAR SET("Fnd_Rec_OriginalSet")
			
			// Handle any locked records here.
			$lockedRecords_i:=Records in set("LockedSet")
		End if 
		
		If ($usingFndOut_b) && ($lockedRecords_i=0)
			Form.listData:=$listBox_es.copy()
			Fnd_Out_Update  // This will refresh the listbox display but not the 4D current selection
		End if 
		
		If ($lockedRecords_i#0)
			Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)  // DB060226 - Added this.
			If ($lockedRecords_i=1)
				OK:=Fnd_Dlg_Confirm(Fnd_Gen_GetString("Fnd_Rec"; "ViewOneLocked"))
			Else 
				OK:=Fnd_Dlg_Confirm(Fnd_Gen_GetString("Fnd_Rec"; "ViewManyLocked"; String($lockedRecords_i)))  // DB050731
			End if 
			
			
			If ($usingFndOut_b)
				If (OK=1)
					Form.listData:=$notDropped_es.copy()
				Else 
					Form.listData:=$listBox_es.copy()
				End if 
				Fnd_Out_Update  // This will refresh the listbox display but not the 4D current selection
				
			Else 
				If (OK=1)
					USE SET("LockedSet")
				End if 
				CLEAR SET("LockedSet")
				
				Fnd_Gen_SelectionChanged  // Always call this after changing the selection.
			End if 
			
		End if 
		
		
	End if 
End if 
