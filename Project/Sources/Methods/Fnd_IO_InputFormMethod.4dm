//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_InputFormMethod

// Standard form method for input forms. 
// Handles the window title and close box on an input form, and passes On Validate
//   to the host's Fnd_Hook_IO_OnValidate, so the form needs no On Validate code of its own.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on May 2, 2003
// Modified by Dave Batton on Jun 16, 2004
//   Localized the Save can Cancel buttons.
//   Now tests to see if the record is locked, and if it is an alert is displayed.
// Modified by Dave Batton on Aug 2, 2004
//   Changed the Fnd_Loc_ButtonText calls to Fnd_Gen_ButtonText calls, since the
//   Fnd_Loc_ButtonText method no longer exists.
// Modified by Dave Batton on Sep 9, 2004
//   Added code to place the navigation buttons.
//   Now we always set the window title in the On Load phase if we're in single-window mode.
// Modified by Dave Batton on Sep 20, 2004
//   Broke the resize code into another method so it can also be called in the On Load event for 4D 2004.
// Modified by Dave Batton on Jul 22, 2005
//   Added a call to the new Fnd_aa_IO_InputFormMethod hook.
// Modified by Dave Batton on Nov 6, 2007
//   When checking to see if the record is locked, 'Current form table' is now used instead of
//   Fnd_Gen_CurrentTable. This allows this form method to work properly when drilling down.
// [1] Modified by: John Craig (12/13/09) - added process name to locked alert
// Modified by: Walt Nelson (6/22/11) - added Ken Spence and Guy Algot's changes for On Close action
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-15 - The inherited buttons are placed before the first draw, so they no longer flash at the top left
// ----------------------------------------------------

var $processNumber_i; $position_i; $count_i : Integer
var $new_b : Boolean
var $user_t; $machine_t; $processName_t : Text
var $optionKeyDown_b; $allow_b : Boolean
var $table_ptr : Pointer

Case of 
	: (Form event code=On Resize)
		Fnd_IO_InputFormResize
		Fnd_Incl_FillLastColumn  // Every included list on the form

	: (Form event code=On Page Change)  // Turned on by Fnd_Incl_Attach
		Fnd_Incl_FilterHide  // A filter does not carry to another page
		Fnd_Incl_AttachPending  // Lists on a page not shown until now

		
	: (Current process=1)  // Don't do the stuff below in the User process.
		
		
	: (Form event code=On Load)
		Fnd_IO_Init  // ### DB050407 - I think this can be removed. But I'll do it later.
		Case of 
			: (Get window title="")  // If no window title has been set yet, set one.
				SET WINDOW TITLE(Fnd_IO_GetWindowTitle)
			: (Get window title="@ ")  // DB040922 - If we set the window title last time, update it.
				SET WINDOW TITLE(Fnd_IO_GetWindowTitle)
				Fnd_Menu_Window_Add  // And update the Window menu.
		End case 
		
		OBJECT SET VISIBLE(*; "Fnd_IO_HideThis@"; False)  // Hide our button hiding rect.
		
		Fnd_IO_UpdateToolbar
		Fnd_IO_InputDrawButtons  // Label and size the inherited buttons.
		// Place them against the form's own size now, so the first draw does not show them at the
		//   top left, then against the window's once the form is sized. Moved here to the window's
		//   bottom, they would set the form's automatic size to the window's, and grow objects
		//   would never grow in a window opened bigger than the form.
		Fnd_IO_InputFormResize(True)
		CALL FORM(Current form window; "Fnd_IO_InputFormResize")
		
		If (Bool(Fnd.IO.inRecordDialog_b))  // Opened with DIALOG: see Fnd_IO_RecordDialog
			// The buttons' standard actions belong to MODIFY RECORD and do nothing under DIALOG.
			//   The object method does the work instead, so a hook can still refuse.
			OBJECT SET ACTION(*; "Fnd_IO_OKButton_i"; "")
			OBJECT SET ACTION(*; "Fnd_IO_FirstButton_i"; "")
			OBJECT SET ACTION(*; "Fnd_IO_PrevButton_i"; "")
			OBJECT SET ACTION(*; "Fnd_IO_NextButton_i"; "")
			OBJECT SET ACTION(*; "Fnd_IO_LastButton_i"; "")
			
			$table_ptr:=Current form table
			$position_i:=Selected record number($table_ptr->)
			$count_i:=Records in selection($table_ptr->)
			$new_b:=Is new record($table_ptr->)
			OBJECT SET ENABLED(*; "Fnd_IO_FirstButton_i"; (Not($new_b)) && ($position_i>1))
			OBJECT SET ENABLED(*; "Fnd_IO_PrevButton_i"; (Not($new_b)) && ($position_i>1))
			OBJECT SET ENABLED(*; "Fnd_IO_NextButton_i"; (Not($new_b)) && ($position_i<$count_i))
			OBJECT SET ENABLED(*; "Fnd_IO_LastButton_i"; (Not($new_b)) && ($position_i<$count_i))
			
			If ((Num(Form.Fnd_IO_page)>1) && (Fnd_IO_KeepPage($table_ptr; Fnd.IO.InputFormName_t)))  // The page the user left on the last record
				FORM GOTO PAGE(Num(Form.Fnd_IO_page))
			End if 
		End if 
		
		If (Locked(Current form table->))
			$table_ptr:=Current form table  // Required temp variable for 4D v11.2.
			LOCKED BY($table_ptr->; $processNumber_i; $user_t; $machine_t; $processName_t)  // DB071106
			If (Fnd.IO.ShowLockedMessage_b)
				If ($user_t="")  // It's locked on this machine.
					Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_IO"; "RecordLockedLocally")+"\r\rProcess: "+$processName_t)  //[1]
				Else   // It's locked by another user.
					Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_IO"; "RecordLockedRemotely"; $user_t)+"\r\rProcess: "+$processName_t)  //[1]
				End if 
			End if 
			OBJECT SET ENABLED(*; "Fnd_IO_OKButton_i"; False)
		End if 
		
		
	: (Form event code=On Validate)
		// MODIFY RECORD and ADD RECORD only: under DIALOG this event never fires, and
		//   Foundation calls the hook itself before it saves (Fnd_IO_InputFormObjectMethod)
		Fnd_IO_CallOnValidate
		
		
	: (Form event code=On Outside Call)
		If ((Fnd_Wnd_CloseNow) | (Fnd_Gen_QuitNow))
			Fnd_IO_InputFormClose
		End if 
		
		
	: (Form event code=On Activate)
		Fnd_Gen_MenuBar
		Fnd_Incl_Update  // The children may have changed in another window
		
		
		
	: (Form event code=On Close Box)
		$optionKeyDown_b:=Macintosh option down
		// Modified by: Walt Nelson (6/22/11)
		// Original code
		//$allow_b:=True
		//If (Fnd_DoesMethodExist ("Fnd_Hook_IO_InputFormButton")=1)
		//EXECUTE METHOD("Fnd_Hook_IO_InputFormButton";$allow_b;"close")
		//End if 
		//If ($allow_b)
		If (($optionKeyDown_b) & (Fnd_IO_InputFormClose))
			Fnd_Wnd_CloseAllWindows
		End if 
		//End if 
End case 


Fnd_Tlbr_FormMethod

If (Fnd_Shell_DoesMethodExist("Fnd_Hook_IO_InputFormMethod")=1)
	EXECUTE METHOD("Fnd_Hook_IO_InputFormMethod"; *)
End if 