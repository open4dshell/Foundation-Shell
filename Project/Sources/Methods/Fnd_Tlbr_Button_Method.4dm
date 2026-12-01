//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Button_Method (button name{; method name}) --> Text

// Call this method to specify the name of the method to call when the button is clicked.

// The method you name must be shared ("Shared by components and host database"):
//   Foundation runs it from the component, which cannot see a method that is not.

// Access: Shared

// Parameters: 
//   $buttonName_t : Text : The name of the button to modify
//   $methodName_t : Text : The name of the method to call (optional)

// Returns: 
//   $0 : Text : The name of the method called by the button

// Toolbar Component - © mitchenall.com 2002
// Created by Dave Batton on Jan 6, 2005
// Modified by Gary Boudreaux on Dec 21, 2008
//   Enhanced parameter description in header
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($buttonName_t : Text; $methodName_t : Text) : Text

var $buttonNumber_i : Integer

Fnd_Tlbr_Init

$buttonNumber_i:=Fnd_Tlbr_Object_GetNumber($buttonName_t)

If ($buttonNumber_i>0)
	If (Count parameters>=2)
		Fnd.Tlbr.Methods_c[$buttonNumber_i-1]:=$methodName_t
	End if 
	$methodName_t:=Fnd.Tlbr.Methods_c[$buttonNumber_i-1]
	
Else 
	Fnd_Gen_BugAlert(Current method name; "Button name not found: "+$buttonName_t)
End if 

return $methodName_t