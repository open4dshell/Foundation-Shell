//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_ViewOptions

// Supports the View Options function for Fnd_Out. Opens the single, shared
//   View Options palette process (Fnd_Out_ViewOptionsProcess) if it isn't
//   already running, or brings its window to front if it is - never a
//   second palette. The palette serves whichever list window is front,
//   retargeting through Fnd_Out_ViewOptionsFront as focus moves between
//   Foundation windows; this method only needs to get it open or forward.

// Runs with Form bound to the Fnd_Out form, since it's reached from
//   Fnd_Out's own menu bar while its window is front - the same context
//   Fnd_Menu_Sort relies on to reach Form.listData directly.

// Access: Shared

// Created by Wayne Stewart (2022-04-21)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-12 - does nothing when Fnd_Out_ViewOptionsShow hides the palette
// ----------------------------------------------------

Fnd_Out_Init

If (Fnd_Out_ViewOptionsShow(Fnd_Out_ViewOptionsPanel))  // Hidden by the developer: the menu item is gone, but a call may still arrive

	If (Fnd_Out_Active)
	
		If (Fnd_Out_PaletteIsOpen)
		
			SHOW PROCESS(Storage.Fnd.Out.paletteProcess)  // It may have been hidden
			Fnd_Wnd_BringToFront(Storage.Fnd.Out.paletteWindow)
		
		Else 
		
			Use (Storage.Fnd.Out)
				Storage.Fnd.Out.paletteForm:="Fnd_Out_ViewOptionsList"
			End use 
		
			Fnd_Gen_LaunchAsNewProcess("Fnd_Out_ViewOptionsProcess"; "$Fnd_Out_ViewOptions")
		
		End if 
	
	Else 
	
		ALERT("View Options is only available while a Foundation Output window is active.")
	
	End if 
End if 
