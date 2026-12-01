//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_OpenFormWindow (->table; form name)

// Opens a new window using the specified form's width and height.

// Access: Shared

// Parameters: 
//   $var1 : Pointer : A pointer to the form's table
//   $var2 : Text : The name of the form

// Returns: 
//   $0 : Longint : The window reference

// Created by Dave Batton on Jul 14, 2003
// Modified by Dave Batton on Mar 23, 2004
//   The call to GET FORM PROPERTIES was using $1 and $2 directly, instead
//   of using the local variables. This was fixed.
// Modified by Dave Batton on Apr 23, 2005
//   Now detects if the window type hasn't been set, and sets default value.
// Modified by Walt Nelson 9/11/09 fixed when component is compiled and host is interpreted
// WBS 7 November 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($var1 : Variant; $var2 : Variant) : Integer

var $windowRef_i; $width_i; $height_i; $numPages_i : Integer
var $formTable_ptr : Pointer
var $formName_t : Text
var $fixedWidth_b; $fixedHeight_b : Boolean

If (Value type($var1)=Is pointer)
	$formTable_ptr:=$var1
	$formName_t:=$var2
	
Else   // Text
	$formName_t:=$var1
	
End if 




Fnd_Wnd_Init

$windowRef_i:=0

If (Fnd.Wnd.WindowType_i=-1)  // If no window type has been set, set it to a plain window.
	Fnd.Wnd.WindowType_i:=Plain window
End if 

If (Fnd.Wnd.WindowType_i=Palette form window)
	
	// A palette sizes and positions itself from the form's own design - the
	//   width/height lookup and Fnd_Wnd_OpenWindow below are for the other
	//   window types, which don't get that from Open form window.
	If ($formTable_ptr=Null)
		$windowRef_i:=Open form window($formName_t; Palette form window)
	Else 
		$windowRef_i:=Open form window($formTable_ptr->; $formName_t; Palette form window)
	End if 
	
	Fnd.Wnd.Initialized_b:=False  // So the variables get reset to their default values, matching Fnd_Wnd_OpenWindow.
	
Else 
	
	EXECUTE METHOD("Fnd_Host_GetFormProperties"; *; $formTable_ptr; $formName_t; ->$width_i; ->$height_i)
	
	If ((Fnd.Wnd.WindowType_i=Regular window) | (Fnd.Wnd.WindowType_i=Plain window))
		If (($fixedWidth_b) & ($fixedHeight_b))  // These are currently ignored in Fnd5.
			Fnd.Wnd.WindowType_i:=Plain fixed size window  // So there's no resize object in the window corner.
		End if 
	End if 
	
	If (($width_i=0) | ($height_i=0))
		Fnd_Gen_BugAlert(Current method name; "The \""+$formName_t+"\" form does not exist.")
	Else 
		$windowRef_i:=Fnd_Wnd_OpenWindow($width_i; $height_i)
	End if 
	
End if 

return $windowRef_i