//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Dialog ($form_o : Object)

// Opens the Select window, a sheet on macOS and a movable dialog on Windows unless the
//   host has set a window type or position of its own, shows the form in it, and
//   remembers the window's size for next time. The form object is the dialog's Form.

// Access: Private

// Parameters:
//   $form_o : Object : The dialog's Form: tableNum, allRecords, records, allowSearch, allowNew

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($form_o : Object)

var $width_i; $height_i; $window_i; $left_i; $top_i; $right_i; $bottom_i : Integer

Fnd_Slct_Init

$width_i:=750
$height_i:=500

If (Fnd.Slct.geometry#Null)
	If ((Num(Fnd.Slct.geometry.windowRight)>Num(Fnd.Slct.geometry.windowLeft)) && (Num(Fnd.Slct.geometry.windowBottom)>Num(Fnd.Slct.geometry.windowTop)))
		$width_i:=Num(Fnd.Slct.geometry.windowRight)-Num(Fnd.Slct.geometry.windowLeft)
		$height_i:=Num(Fnd.Slct.geometry.windowBottom)-Num(Fnd.Slct.geometry.windowTop)
	End if
End if

If (Fnd_Wnd_Type=-1)  // The host has not chosen
	If (Is Windows)
		Fnd_Wnd_Type(Movable dialog box)
	Else
		Fnd_Wnd_Type(Resizable sheet window)
	End if
End if

If (Fnd_Wnd_Position=-1)
	If (Fnd_Wnd_Type#Resizable sheet window)  // A resizable sheet already sits as a sheet
		Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)
	End if
End if

$window_i:=Fnd_Wnd_OpenWindow($width_i; $height_i)

DIALOG("Fnd_Slct"; $form_o)

GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; $window_i)
Fnd.Slct.geometry:=New object("windowLeft"; $left_i; "windowTop"; $top_i; "windowRight"; $right_i; "windowBottom"; $bottom_i)

CLOSE WINDOW($window_i)
