//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_WindowSize ($columnsWidth_i : Integer; $rowCount_i : Integer; $screenWidth_i : Integer; $screenHeight_i : Integer {; $rowHeight_i : Integer}) --> $size_o : Object

// The size the Select window opens at, from the width of the columns it will show and
//   the number of records it starts with. Pure arithmetic, so it needs no screen.

// The width is the columns plus the form's margins and the list's vertical scroll bar,
//   at least 440 and at most nine-tenths of the screen. The height is the form above
//   and below the list plus the header and one row for each record, at least the height
//   of twelve text rows, and at most two-thirds of the screen height given. The row and
//   header heights cannot be read before the form opens, so they are the macOS defaults,
//   unless a row height is given, as it is for a list with a picture column.

// Access: Private

// Parameters:
//   $columnsWidth_i : Integer : The sum of the widths of the columns the dialog will show
//   $rowCount_i : Integer : The number of records the dialog starts with
//   $screenWidth_i : Integer : The width of the screen
//   $screenHeight_i : Integer : The height of the screen available to windows (without the menu bar)
//   $rowHeight_i : Integer : The height of a row (optional; 0 for the default of 20)

// Returns:
//   $size_o : Object : width and height, Integers, the size of the window's content

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($columnsWidth_i : Integer; $rowCount_i : Integer; $screenWidth_i : Integer; $screenHeight_i : Integer; $rowHeight_i : Integer)->$size_o : Object

var $width_i; $height_i; $rowsHeight_i; $rowPixels_i; $maxWidth_i; $maxHeight_i : Integer

// The form's geometry (form Fnd_Slct): the list is at left 20 and its right edge is 20 from
//   the window's; it starts 92 down; the form is 54 below the list's bottom (500-446).
//   Plus 16 for the vertical scroll bar, drawn inside the list's width, and 4 for its border.
$width_i:=$columnsWidth_i+60  // 20+20+16+4
$maxWidth_i:=($screenWidth_i*9)\10
If ($width_i<440)  // The four buttons need 420: 4x80, margins of 20, gaps of 12 and 36 between the pairs. The form's windowMinWidth is the same
	$width_i:=440
End if
If ($width_i>$maxWidth_i)
	$width_i:=$maxWidth_i
End if

$rowPixels_i:=20
If ($rowHeight_i>0)
	$rowPixels_i:=$rowHeight_i
End if

$rowsHeight_i:=$rowCount_i*$rowPixels_i  // The height of all the rows
If ($rowsHeight_i<240)  // Twelve text rows
	$rowsHeight_i:=240
End if
$height_i:=92+24+$rowsHeight_i+54+4  // The list's top, its header, the rows, the form below it, the border
$maxHeight_i:=($screenHeight_i*2)\3
If ($height_i>$maxHeight_i)
	$height_i:=$maxHeight_i
End if

$size_o:=New object("width"; $width_i; "height"; $height_i)
