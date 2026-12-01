//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CenterWindow (width; height{; type{; position{; title{; close box?}}}})

// Opens a new window centered on the screen or over the frontmost window
//   (depending on the value of Fnd_Gen_WindowPosition_i).

// Access: Shared

// Parameters: 
//   $width_i : Longint : Width of the new window
//   $height_i : Longint : Height of the new window
//   $inType_i : Longint : The window type (optional)
//   $inPosition_i : Longint : Window position (optional)
//   $inTitle_t : Text : The window title (optional)
//   $inHasCloseBox_b : Boolean : Has a close box (optional)

// The window position can be one of these:
//   1 = Fnd_Wnd_CenterOnScreen = Centered on screen
//   2 = Fnd_Wnd_CenterOnWindow = Centered over frontmost window

// Returns: 
//   $windowRef_i : Longint : The window reference number

// Created by Dave Batton on Jul 6, 2003
// 2021-05-04 WBS - Remove Fnd_Gen_ComponentAvailable call 
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($width_i : Integer; $height_i : Integer; $inType_i : Integer; $inPosition_i : Integer; $inTitle_t : Text; $inHasCloseBox_b : Boolean)->$windowRef_i : Integer

var $type_i : Integer
var $backLeft_i; $backTop_i; $backRight_i; $backBottom_i; $position_i : Integer
var $title_t : Text
var $hasCloseBox_b : Boolean

var $parameters_o : Object


If (Count parameters>=3)  // A window type was specified.
	$type_i:=$inType_i
Else 
	$type_i:=Modal form dialog box
End if 

If (Count parameters>=4)
	$position_i:=$inPosition_i
Else 
	$position_i:=Fnd_Wnd_CenterOnScreen  // Default to centered on screen.
End if 

If (Count parameters>=5)
	$title_t:=$inTitle_t
Else 
	$title_t:=""
End if 

If (Count parameters>=6)
	$hasCloseBox_b:=$inHasCloseBox_b
Else 
	$hasCloseBox_b:=False
End if 

Fnd_Gen_Init

// If $position_i = 2, then use the coordinates of the frontmost window
//   of the current process as the rect on which to center the new window.  Otherwise,
//   we'll center the new window on the main monitor.
If ($position_i>=2)
	GET WINDOW RECT($backLeft_i; $backTop_i; $backRight_i; $backBottom_i; Frontmost window)
Else 
	$backLeft_i:=0
	$backTop_i:=Menu bar height
	$backRight_i:=Screen width
	$backBottom_i:=Screen height
End if 


Fnd.Gen.Left_i:=(($backRight_i-$backLeft_i-$width_i)\2)+$backLeft_i
Fnd.Gen.Right_i:=Fnd.Gen.Left_i+$width_i
Fnd.Gen.Top_i:=(($backBottom_i-$backTop_i-$height_i)\3)+$backTop_i
Fnd.Gen.Bottom_i:=Fnd.Gen.Top_i+$height_i

$parameters_o:=New object
$parameters_o.Left:=Fnd.Gen.Left_i
$parameters_o.Top:=Fnd.Gen.Top_i
$parameters_o.Right:=Fnd.Gen.Right_i
$parameters_o.Bottom:=Fnd.Gen.Bottom_i
$parameters_o.windowType:=$type_i

Fnd_Wnd_MoveOnScreen($parameters_o)  //(->Fnd_Gen_Left_i;->Fnd_Gen_Top_i;->Fnd_Gen_Right_i;->Fnd_Gen_Bottom_i;$type_i)

Fnd.Gen.Left_i:=$parameters_o.Left
Fnd.Gen.Top_i:=$parameters_o.Top
Fnd.Gen.Right_i:=$parameters_o.Right
Fnd.Gen.Bottom_i:=$parameters_o.Bottom

If ($hasCloseBox_b)
	$windowRef_i:=Open window(Fnd.Gen.Left_i; Fnd.Gen.Top_i; Fnd.Gen.Right_i; Fnd.Gen.Bottom_i; $type_i; $title_t; "Fnd_Gen_SilentError")
Else 
	$windowRef_i:=Open window(Fnd.Gen.Left_i; Fnd.Gen.Top_i; Fnd.Gen.Right_i; Fnd.Gen.Bottom_i; $type_i; $title_t)
End if 
