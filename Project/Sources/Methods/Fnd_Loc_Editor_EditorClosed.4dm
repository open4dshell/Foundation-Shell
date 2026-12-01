//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_Editor_EditorClosed --> Boolean

// Makes sure 4D's List Editor window isn't open. If it is, the user is asked to close it.

// Access: Private

// Parameters: 

// Returns: 
//   $closed_b : Boolean : True if the List Editor is not open

// Created by Dave Batton on Jun 11, 2004
// Modified by : Vincent Tournier (06/16/2011)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$closed_b : Boolean

var $localizedWindowTitle_t : Text
var $windowNumber_i : Integer

Fnd_Loc_Init  // Builds Fnd.Loc, which holds the skip flag.

$closed_b:=True

If (Fnd.Loc.SkipNextCheck_b)  // Let's us to this check in an On Activate form event.
	Fnd.Loc.SkipNextCheck_b:=False
	
Else 
	
	// BEGIN Modified by : Vincent Tournier (6/16/2011)
	//$localizedWindowTitle_t:=Lire chaine dans liste(1046;1)
	$localizedWindowTitle_t:=Fnd_Loc_GetString("Fnd_List"; "EditorWindowTitle")
	// END Modified by : Vincent Tournier (6/16/2011)
	
	WINDOW LIST($windows_ai)
	
	For ($windowNumber_i; 1; Size of array($windows_ai))
		If (Get window title($windows_ai{$windowNumber_i})=$localizedWindowTitle_t)
			$closed_b:=False
			ALERT("To avoid list corruption, close the 4D List Editor window before "+"using the Foundation Localization Editor.")
			If (Form event code=On Activate)
				Fnd.Loc.SkipNextCheck_b:=True  // So we don't get stuck in an endless loop.
			End if 
		End if 
	End for 
End if 

