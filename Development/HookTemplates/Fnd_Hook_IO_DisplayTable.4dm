// ----------------------------------------------------
// Project Method: Fnd_Hook_IO_DisplayTable

// This hook is called just before an output window is displayed.

// Set the initial selection of records to display, configure the toolbar, set the window title
//   or position, or choose the output form. Fnd_Gen_CurrentTable returns the current table.

// The method you name must be shared ("Shared by components and host database"):
//   Foundation runs it from the component, which cannot see a method that is not.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

//MARK: Example code
// See https://foundation.open4dshell.com/docs/io

//Fnd_IO_OutputFormName("MyOutput")  // The default output form
//Fnd_IO_ToolbarIconGroup("Card")  // Bold, Card or Native
//Fnd_Tlbr_Style("Small1")  // Large, Small1 or Small2
//Fnd_Tlbr_Divider_Add
//Fnd_Tlbr_Button_Add("BttnName"; "Preferences"; "Fnd_Bttn_Settings"; "Fnd_Pref_Display")
//Case of 
//	: (Fnd_Gen_CurrentTable=(->[MyTable]))
//		Fnd_Out_AddField("MyField"; 0; "My Column Title")
//End case 

Fnd_Out_Active(True)  // Lists open in the Fnd_Out form; call Fnd_Out_Active(False) below for each table's own Output form

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code
