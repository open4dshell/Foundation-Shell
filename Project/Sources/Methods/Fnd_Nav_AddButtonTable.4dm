//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Nav","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Nav_AddButtonTable (->table{; label{; foreground color; background color}})

// Adds a new button to the palette and assigns the specified table to it.
// If no label or a blank label name is passed, this routine will use the table
//   name for the label.
// If a button already exists with an identical label, it is updated.
// This routine is designed to be called only if the Foundation IO
//   component is installed.

// Access: Shared

// Parameters:
//   $table_ptr : Pointer : The table
//   $inLabel_t : Text : The button label (optional)

// Returns: Nothing

// Created by Dave Batton on Sep 5, 2003
// Modified by Dave Batton on Jul 1, 2004
//   This method can now be called to update the palette while it's displayed.
//   The Virtual Structure component is now called only if it's availble.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $inLabel_t : Text; $inForegroundColor_i : Integer; $inBackgroundColor_i : Integer)

var $label_t : Text
var $settings_o : Object


If (Count parameters>=2)
	$label_t:=$inLabel_t
Else 
	$label_t:=""
End if 

Case of 
	: ($label_t#"")
		
		//: (Fnd_Gen_ComponentAvailable("Fnd_VS"))
		//EXECUTE METHOD("Fnd_VS_TableName"; $label_t; $table_ptr)
	Else 
		$label_t:=Fnd_VS_TableName($table_ptr)
		//$label_t:=Table name($table_ptr)
		
End case 

Fnd_Nav_Init

$settings_o:=New object("tableNumber"; Table($table_ptr))

If (Count parameters>=3)
	$settings_o.foregroundColor:=$inForegroundColor_i
	$settings_o.backgroundColor:=$inBackgroundColor_i
End if 

Fnd_Nav_Add($label_t; $settings_o)
