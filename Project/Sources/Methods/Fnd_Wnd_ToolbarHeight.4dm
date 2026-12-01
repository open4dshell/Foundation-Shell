//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_ToolbarHeight --> longint

// Returns the toolbar height (if it is currently being displayed)

// Access: Shared

// Returns:
//   $0 : longint : The toolbar height

// Created by Wayne Stewart (2019-11-14)
// ----------------------------------------------------

#DECLARE() : Integer

return 58*Num(Fnd_Gen_ToolbarDisplayed)

