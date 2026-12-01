//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_FormAlert

// Displays an alert using a 4D form.  Called from Fnd_Dlg_Display

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 5, 2003
// Modified by Dave Batton on Jan 15, 2005
//   Now calls Fnd_Wnd_OpenWindow rather than Fnd_Gen_CenterWindow.
// Modified by Dave Batton on Feb 14, 2005
//   Now clears the Window component's "use saved position" attribute before displaying the dialog.
// Modified by Dave Batton on May 28, 2005
//   Updated to use the new Fnd_Wnd methods.
// Modified by Dave Batton on Dec 16, 2005
//   Removed some code that would change the window type on Windows.
// Modified by Dave Batton on Sep 15, 2007
//   Updated for 4D v11 SQL.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $formName_t : Text
var $lines_i; $extraPixels_i; $windowWidth_i; $windowHeight_i : Integer

$extraPixels_i:=0

If (Is Windows)
	$formName_t:="Fnd_Dlg_OSX_Dialog"  // ### Needs a new form.
	Fnd.Dlg.Text1_t:=Fnd.Dlg.Text1_t+Char(Carriage return)+Char(Carriage return)+Fnd.Dlg.Text2_t
	Fnd.Dlg.Text2_t:=""
	$lines_i:=Fnd_Ext_TextLines(Fnd.Dlg.Text1_t; 372; Storage.Fnd.Dlg.FontName_t; Storage.Fnd.Dlg.FontSize_i; Storage.Fnd.Dlg.FontStyle_i)
	$extraPixels_i:=$extraPixels_i+(Storage.Fnd.Dlg.FontHeight_i*($lines_i-1))-8
	// DB051216 - Removed some code that would change the window type on Windows.
Else 
	$formName_t:="Fnd_Dlg_OSX_Dialog"
	$lines_i:=Fnd_Ext_TextLines(Fnd.Dlg.Text1_t; 372; Storage.Fnd.Dlg.FontName_t; Storage.Fnd.Dlg.FontSize_i; Storage.Fnd.Dlg.FontStyle_i)
	$extraPixels_i:=$extraPixels_i+(Storage.Fnd.Dlg.FontHeight_i*($lines_i-1))-8
	If (Fnd.Dlg.Text2_t#"")
		$extraPixels_i:=$extraPixels_i+Storage.Fnd.Dlg.SmallFontHeight_i
		$lines_i:=Fnd_Ext_TextLines(Fnd.Dlg.Text2_t; 372; Storage.Fnd.Dlg.SmallFontName_t; Storage.Fnd.Dlg.SmallFontSize_i; Storage.Fnd.Dlg.SmallFontStyle_i)
		$extraPixels_i:=$extraPixels_i+(Storage.Fnd.Dlg.SmallFontHeight_i*($lines_i))-4
	End if 
End if 

If (Fnd.Dlg.RequestDefault_t#"")
	$extraPixels_i:=$extraPixels_i+34  // Just because this value seems to work well.
End if 

FORM GET PROPERTIES($formName_t; $windowWidth_i; $windowHeight_i)
If ($extraPixels_i<0)
	$extraPixels_i:=0
End if 
$windowHeight_i:=$windowHeight_i+$extraPixels_i

Fnd_Wnd_UseSavedPosition("")  // Clear this value if it was set. The alert should never use this value.
If (Fnd_Wnd_Type=-1)  // If the developer didn't set something...
	Fnd_Wnd_Type(Movable form dialog box)
End if 
Fnd_Wnd_OpenWindow($windowWidth_i; $windowHeight_i)

Fnd_Dlg_LoadIcon  // Resolve the icon name into Fnd.Dlg.IconPicture once, just before it is shown.
DIALOG($formName_t; Fnd.Dlg)  // wwn (07/02/09) v11 DIALOG cannot be executed during the draw of a list.
CLOSE WINDOW

// Set the OK button to 2 if the third button was clicked.
If (Fnd.Dlg.buttonClicked_i=2)
	OK:=2
End if 

SET PROCESS VARIABLE(Current process; OK; OK)  // Needed for a component to set the host's version of the variable.