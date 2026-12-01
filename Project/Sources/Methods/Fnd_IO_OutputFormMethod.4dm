//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_OutputFormMethod

// Standard form method for output forms.  Call this from every output form
//   method.  Make sure the form events checked here are enabled by the form.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on May 2, 2003
// Modified by Dave Batton on Feb 5, 2004
//   If the developer has set a width other than 450 pixels wide for the form
//   that inherits this form, we need to resize some objects to the new size.
//   Moved the Toolbar handling routines into the new Fnd_IO_SetupToolbar method.
//   Now the info text just under the toolbar is updated by calling the new Fnd_Tlbr_StatusMessage method.
// Modified by Dave Batton on May 22, 2004
//   Removed the Fnd_Gen_MenuBar from the On Activate event. It was redundant.
// Modified by Dave Batton on Sep 10, 2004
//   Now we set the window title in the On Header event, since we may be coming
//     back from an input form in this same menu.
//   This method now moves two invisible buttons offscreen. They trap the Enter key
//     and Command-Period to prevent these keys from closing the output window.
//     This is so cheating. We shouldn't mess with Fnd_Tlbr variables like this. But
//     it's just not worth writing a protected method to do this properly. I may end
//     up eating these words.
// Modified by Dave Batton on Dec 10, 2004
//   We no mess with the window title. This is now handled in the Fnd_IO_DisplayRecord3 method.
// Modified by Dave Batton on Jul 22, 2005
//   Added a call to the new Fnd_aa_IO_OutputFormMethod hook.
// Modified by Dave Batton on Jan 29, 2007
//   The status message is now set only if it's not already blank.
//[1] Added by: John Craig (8/24/09) The status message is only updated if it needs to be changed
//fixed recurring problem since 4D v2004, especially in compiled apps, where the header would update constantly
//dragging 4D Server to it's knees - Many Thanks, John
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $highlightedRecords_t; $recordsInSelection_t; $recordsInTable_t; $prefix_t : Text

Fnd_IO_Init

Case of 
	: (Current process=1)  // Don't do this stuff in the User process.
		
		
	: (Form event code=On Load)
		OBJECT SET VISIBLE(*; "Fnd_IO_HideThis@"; False)  // Hide our white background, marker guide positioning lines, and instructions.
		
		// We have invisible buttons that trap Enter, Esc, and Command-Period.
		//   Move them offscreen so they can't be accidentally clicked.
		OBJECT MOVE(*; "Fnd_Tlbr_OffscreenButton@"; -2; -2; -1; -1; *)
		
		Fnd_Gen_SelectionChanged
		
		
	: ((Form event code=On Header) | (Form event code=On Clicked))
		Fnd_Gen_CurrentFormType(Fnd_Gen_OutputForm)  // It might have been switched if we displayed an input form.
		
		// Update the status message under the toolbar.
		If (Fnd_Tlbr_StatusMessage#"")  // DB070129 - Added this test.
			
			$highlightedRecords_t:=String(Records in set("UserSet"); "###,###,###,##0")
			$recordsInSelection_t:=String(Records in selection(Current form table->); "###,###,###,##0")
			$recordsInTable_t:=String(Records in table(Current form table->); "###,###,###,##0")
			If (($highlightedRecords_t#Fnd.IO.HighlightedRecords_t) | ($recordsInSelection_t#Fnd.IO.RecordsInSelection_t) | ($recordsInTable_t#Fnd.IO.RecordsInTable_t))  //[1] Added by: John Craig (8/24/09)
				Fnd_Tlbr_StatusMessage(Fnd_Loc_GetString("Fnd_IO"; "SelectionDescription"; $highlightedRecords_t; $recordsInSelection_t; $recordsInTable_t))
				Fnd.IO.HighlightedRecords_t:=String(Records in set("UserSet"); "###,###,###,##0")  //[1] Added by: John Craig (8/24/09)
				Fnd.IO.RecordsInSelection_t:=String(Records in selection(Current form table->); "###,###,###,##0")  //[1] Added by: John Craig (8/24/09)
				Fnd.IO.RecordsInTable_t:=String(Records in table(Current form table->); "###,###,###,##0")  //[1] Added by: John Craig (8/24/09)
			End if   //[1] Added by: John Craig (8/24/09)
		End if   // DB070129
		
		Fnd_IO_UpdateToolbar
		Fnd_Menu_MenuBar  // Update the items that are enabled/disabled.
		
		
	: (Form event code=On Outside Call)
		Case of 
			: ((Fnd_Wnd_CloseNow) | (Fnd_Gen_QuitNow))
				CANCEL
				
			Else 
				// If we add a new record, another process may want us to add the
				//   new record to the end of the current selection.
				Fnd_Rec_AddToSelection(Fnd_IO_RecordEdited)
		End case 
		
		
	: (Form event code=On Double Clicked)
		If ((Record number(Current form table->)>=0) & (Records in set("UserSet")=1))  // Make sure it was a record that was double-clicked.
			FILTER EVENT  // Tell 4D we want to handle this.
			Fnd_IO_DisplayRecord(Current form table)
		End if 
		
		
	: (Form event code=On Activate)
		//Fnd_Gen_MenuBar  ` DB040522 - Not necessary.
		
		
	: (Form event code=On Close Box)
		CANCEL
		If (Macintosh option down)
			Fnd_Wnd_CloseAllWindows
		End if 
End case 

Fnd_Tlbr_FormMethod

If (Fnd_Shell_DoesMethodExist("Fnd_Hook_IO_OutputFormMethod")=1)
	EXECUTE METHOD("Fnd_Hook_IO_OutputFormMethod"; *)
End if 
