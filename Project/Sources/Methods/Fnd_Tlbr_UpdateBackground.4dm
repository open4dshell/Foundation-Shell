//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Tlbr_UpdateBackground

// Updates the toolbar background.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jan 26, 2005
// Modified by Dave Batton on Apr 13, 2005
//   Added support for the new "Prefs" toolbar style.
//v5.2 091023 - Barclay Berry fix for resizing window losing display
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-09 - Shows the tint of the modern toolbar form
// ----------------------------------------------------

var $toolbarObjectName_t; $statusbarObjectName_t; $size_t : Text
var $windowLeft_i; $windowTop_i; $windowRight_i; $windowBottom_i; $height_i : Integer
var $visible_b : Boolean

If (Not(Fnd.Tlbr.BackgroundIsValid_b))
	Fnd.Tlbr.BackgroundIsValid_b:=True
	
	
	// Figure out the name of the toolbar background form object we want to display.
	If ((Fnd.Tlbr.Style_t="Large") | (Fnd.Tlbr.Style_t="Prefs"))  // DB050413
		$size_t:="Large"
	Else 
		$size_t:="Small"  // The current options are "Small1" and "Small2".
	End if 
	$toolbarObjectName_t:="Fnd_Tlbr_Tlbr_"+Fnd.Tlbr.Platform_t+$size_t
	$statusbarObjectName_t:="Fnd_Tlbr_Info_"+Fnd.Tlbr.Platform_t
	
	
	// Hide all of the toolbar background form objects.
	OBJECT SET VISIBLE(*; "Fnd_Tlbr_Tlbr@"; False)
	OBJECT SET VISIBLE(*; $toolbarObjectName_t; True)
	
	
	// Resize the toolbar and info objects for the current window size.
	GET WINDOW RECT($windowLeft_i; $windowTop_i; $windowRight_i; $windowBottom_i)
	
	OBJECT GET COORDINATES(*; $toolbarObjectName_t; $toolbarLeft_i; $toolbarTop_i; $toolbarRight_i; $toolbarBottom_i)
	OBJECT MOVE(*; $toolbarObjectName_t; 0; $toolbarTop_i; $windowRight_i-$windowLeft_i; $toolbarBottom_i; *)
	OBJECT MOVE(*; "Fnd_Tlbr_Tint_@"; 0; $toolbarTop_i; $windowRight_i-$windowLeft_i; $toolbarBottom_i; *)
	
	// Move the status bar background into place.
	OBJECT GET COORDINATES(*; $statusbarObjectName_t; $statusbarLeft_i; $statusbarTop_i; $statusbarRight_i; $statusbarBottom_i)
	$height_i:=$statusbarBottom_i-$statusbarTop_i
	$statusbarTop_i:=$toolbarBottom_i
	$statusbarBottom_i:=$statusbarTop_i+$height_i
	OBJECT MOVE(*; $statusbarObjectName_t; 0; $statusbarTop_i; $windowRight_i-$windowLeft_i; $statusbarBottom_i; *)
	OBJECT MOVE(*; "Fnd_Tlbr_InfoTint_@"; 0; $statusbarTop_i; $windowRight_i-$windowLeft_i; $statusbarBottom_i; *)
	
	// Move the status bar text into place.
	$statusbarTop_i:=$statusbarTop_i+3
	OBJECT MOVE(*; "Fnd_Tlbr_StatusText"; 0; $statusbarTop_i; $windowRight_i-$windowLeft_i; $statusbarBottom_i; *)
	
	// Make the status bar visible based on its content. This is also done from Fnd_Tlbr_StatusMessage.
	//SET VISIBLE(*;"Fnd_Tlbr_StatusText";False)
	//v5.2 091023 - Barclay Berry fix for resizing window losing display
	$visible_b:=(Fnd.Tlbr.Status_t#"")
	OBJECT SET VISIBLE(*; "Fnd_Tlbr_StatusText"; $visible_b)
	OBJECT SET VISIBLE(*; $statusbarObjectName_t; $visible_b)
	
	Fnd_Tlbr_TintUpdate
End if 
