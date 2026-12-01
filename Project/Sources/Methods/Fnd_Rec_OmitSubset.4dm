//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Rec","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Rec_OmitSubset

// Omits the highlighted records from the current selection.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Dec 1, 2003
// Modified by Dave Batton on Feb 20, 2004
//   Added a call to Fnd_Grid_OmitSubset if the Grid component is available.
// Mod by Wayne Stewart, (2022-04-21) - Removed Fnd_Grid and modified Fnd_Out code for ORDA
// ----------------------------------------------------


Case of 
	: (Fnd_Out_Active)
		Form.listData:=Form.listData.minus(Form.selectedItems).copy()
		Fnd_Out_Update
		Fnd_Out_SynchroniseSelection
		
	: (Records in set("UserSet")>0)
		CREATE SET(Fnd_Gen_CurrentTable->; "Fnd_Rec_NewSet")
		CREATE EMPTY SET(Fnd_Gen_CurrentTable->; "Fnd_Rec_CopyUserSet")
		COPY SET("UserSet"; "Fnd_Rec_CopyUserSet")
		DIFFERENCE("Fnd_Rec_NewSet"; "Fnd_Rec_CopyUserSet"; "Fnd_Rec_NewSet")
		USE SET("Fnd_Rec_NewSet")
		CLEAR SET("Fnd_Rec_NewSet")
		CLEAR SET("Fnd_Rec_CopyUserSet")
End case 

Fnd_Gen_SelectionChanged  // Call this any time the selection is changed.