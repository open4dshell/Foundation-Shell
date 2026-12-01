//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Nav","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Nav_ButtonMethod (button number)

// Called from the navigation palette buttons.

// Access: Private

// Parameters: 
//   $buttonNumber_i : Longint : The button number

// Returns: Nothing

// Created by Dave Batton on Sep 3, 2003
// Modified by Dave Batton on May 22, 2004
//   Added a test for Form event=On Clicked.
// Modified by Dave Batton on Jul 1, 2004
//   Fnd_IO_DisplayTable is now called via EXECUTE so this component
//   will compile even if the IO component isn't available.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($buttonNumber_i : Integer)

var $button_o : Object

If (Form event code=On Clicked)
	$button_o:=Storage.Fnd.Nav.buttons[$buttonNumber_i-1]
	
	Case of 
		: ($button_o=Null)  // No button there: the palette is wider than its list.
			
		: (String($button_o.methodName)#"")
			EXECUTE FORMULA(String($button_o.methodName))
			
		Else 
			Fnd_IO_DisplayTable(Table(Num($button_o.tableNumber)); Macintosh option down)
	End case 
End if 
