//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_MessageOpen2 (window title)

// Called as a new process from Fnd_Dlg_MessageOpen to display the progress indicator window.

// Access: Private

// Parameters: 
//   $windowTitle_t : Text : The window title

// Returns: Nothing

// Created by Dave Batton on Jul 25, 2003
// Modified by Dave Batton on Sep 4, 2004
//   The <>Fnd_Dlg_ProgFrom_i and <>Fnd_Dlg_ProgTo_i
//      variables are now reset to 0 after closing the window.
// Modified by Dave Batton on Jan 15, 2005
//   Now expects the window title to be passed as a parameter.
// Modified by Dave Batton on Sep 15, 2007
//   Updated for 4D v11 SQL,
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($windowTitle_t : Text)

C_LONGINT(OK; $windowType_i; $left_i; $top_i; $width_i; $height_i; $lines_i)
var $form_o : Object

Use (Storage.Fnd.Dlg)
	Storage.Fnd.Dlg.MessageClose_b:=False
End use 

$windowType_i:=0-(Palette window+1)  // +1 gets rid of the minimize button.

FORM GET PROPERTIES("Fnd_Dlg_MessageDialog"; $width_i; $height_i)

$form_o:=New object
$form_o.ProgThermo_i:=0

$lines_i:=Fnd_Ext_TextLines(Storage.Fnd.Dlg.MessageText_t; 300; Storage.Fnd.Dlg.MessageFontName_t; Storage.Fnd.Dlg.MessageFontSize_i; Storage.Fnd.Dlg.MessageFontStyle_i)
$form_o.TextHeightAdjust_i:=(Storage.Fnd.Dlg.MessageFontHeight_i*($lines_i-1))

$height_i:=$height_i+$form_o.TextHeightAdjust_i  // This will also be used in the form method.

// If we won't be showing the progress bar, reduce the window height.
If ((Storage.Fnd.Dlg.ProgFrom_i=0) & (Storage.Fnd.Dlg.ProgTo_i=0))
	$form_o.ProgBarHeightAdjust_i:=-33  // This number is also used in the dialog's form method.
	$height_i:=$height_i+$form_o.ProgBarHeightAdjust_i
Else 
	$form_o.ProgBarHeightAdjust_i:=0
End if 

// If we won't be showing the stop button, reduce the window height.
If (Storage.Fnd.Dlg.CancelButton_t="")
	$height_i:=$height_i-40  // This number is also used in the dialog's form method.
End if 

$left_i:=(Screen width\2)-($width_i\2)
$top_i:=60  // Just to match 4D's progress indicator position.
Open window($left_i; $top_i; $left_i+$width_i; $top_i+$height_i; $windowType_i; $windowTitle_t)

Use (Storage.Fnd.Dlg)
	Storage.Fnd.Dlg.ProgAborted_b:=False
End use 

DIALOG("Fnd_Dlg_MessageDialog"; $form_o)

CLOSE WINDOW

Use (Storage.Fnd.Dlg)
	If (OK=1)
		// Cancel or Escape was pressed or the Stop button was clicked.
		Storage.Fnd.Dlg.ProgAborted_b:=True
	End if 
	
	Storage.Fnd.Dlg.ProgFrom_i:=0
	Storage.Fnd.Dlg.ProgTo_i:=0
End use 
