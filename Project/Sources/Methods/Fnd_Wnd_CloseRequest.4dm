//%attributes = {"invisible":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_CloseRequest (mode)

// Runs inside a window, posted to it with CALL FORM by Fnd_Wnd_CloseAllWindows or
//   Fnd_Wnd_CloseWindow, and closes the window or lets it object.
// In mode "all" it does nothing once Close All has been cancelled.
// A window with an onClose method runs it. Otherwise a form that handles On Outside Call
//   is told through POST OUTSIDE CALL, and its handler asks Fnd_Wnd_CloseNow. Any other
//   window is cancelled. A disposable window is always cancelled.

// Access: Private

// Parameters:
//   $mode_t : Text : "all" for Close All, "one" for a single window

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-03
// ----------------------------------------------------

#DECLARE($mode_t : Text)

var $window_i : Integer
var $onClose_t : Text
var $disposable_b : Boolean
var $entry_o : Object

ARRAY LONGINT($events_ai; 0)

Fnd_Wnd_Init

If (($mode_t#"all") || Bool(Storage.Fnd.Wnd.closing))
	$window_i:=Current form window
	$entry_o:=Fnd_Wnd_Windows(New object("window"; $window_i)).first()
	
	If ($entry_o#Null)
		$onClose_t:=String($entry_o.onClose)
		$disposable_b:=Bool($entry_o.disposable)
	End if 
	
	OBJECT GET EVENTS(*; ""; $events_ai)
	
	Case of 
		: (Not($disposable_b) && ($onClose_t#""))
			EXECUTE METHOD($onClose_t)
			
		: (Not($disposable_b) && (Find in array($events_ai; On Outside Call)>0))
			
			// The legacy route: the form's own handler closes or vetoes, after asking Fnd_Wnd_CloseNow.
			If (Fnd.Wnd=Null)
				Fnd.Wnd:=New object
			End if 
			Fnd.Wnd.closeRequested:=$window_i
			
			If (Fnd_Wnd_GetProcessWindowRef(Current process)#$window_i)  // The outside call reaches the frontmost window.
				Fnd_Wnd_BringToFront($window_i)
			End if 
			
			POST OUTSIDE CALL(Current process)
			
		Else 
			CANCEL
	End case 
End if 
