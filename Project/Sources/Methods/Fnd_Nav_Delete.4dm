//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Nav","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Nav_Delete ({label})

// Deletes the button with the specified label from the navigation palette.
// If no parameter is passed, all buttons are deleted.

// Access: Shared

// Parameters:
//   $label_t : Text : The button label (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 1, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($label_t : Text)

var $indices_c : Collection

Fnd_Nav_Init

Use (Storage.Fnd.Nav)
	If (Count parameters=0)
		Storage.Fnd.Nav.buttons.clear()
		
	Else 
		$indices_c:=Storage.Fnd.Nav.buttons.indices("label = :1"; $label_t)
		If ($indices_c.length>0)
			Storage.Fnd.Nav.buttons.remove($indices_c[0])
		End if 
	End if 
	
	Storage.Fnd.Nav.needsRedraw:=True
End use 

If (Process number(String(Storage.Fnd.Nav.ProcessName))>0)  // The palette is open: tell it to redraw.
	POST OUTSIDE CALL(Process number(String(Storage.Fnd.Nav.ProcessName)))
End if 
