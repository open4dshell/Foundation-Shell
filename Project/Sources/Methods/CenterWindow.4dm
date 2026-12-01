//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_3","lang":"en"}
// ----------------------------------------------------
// Project Method: CenterWindow (width; height{; type{; title{; close method}}})

// Allows an older Foundation based database to use the new Fnd_Gen_CenterWindow routine.
// Part of the Foundation Compatibility component.

// Access: Shared

// Parameters: 
//   $width_i : Longint : Description

// Returns: 
//   $0 : Longint : Description

// Created by Dave Batton on Mar 3, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($width_i : Integer; $height_i : Integer; $inType_i : Integer; $inTitle_t : Text; $inCloseMethod_t : Text)

var $type_i; $position_i : Integer
var $title_t : Text
var $closeBox_b : Boolean


If (Count parameters>=3)  // A window type was specified.
	$type_i:=$inType_i
Else 
	$type_i:=Modal form dialog box
End if 

If (Count parameters>=4)  // Make sure we have a window title.
	$title_t:=$inTitle_t
Else 
	$title_t:=Fnd_Gen_GetDatabaseInfo("DatabaseName")
End if 

If (Count parameters>=5)  // Close box?
	$closeBox_b:=($inCloseMethod_t#"")
Else 
	$closeBox_b:=False
End if 

If (Fnd_Cmpt_GetBooleanValue("gCenterWind"))
	$position_i:=Fnd_Dlg_CenterOnWindow
Else 
	$position_i:=Fnd_Dlg_CenterOnScreen
End if 

Fnd_Gen_CenterWindow($width_i; $height_i; $type_i; $position_i; $title_t; $closeBox_b)