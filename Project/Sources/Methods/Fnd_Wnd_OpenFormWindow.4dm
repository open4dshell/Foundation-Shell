//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_OpenFormWindow (->table; form name)

// Opens a new window using the specified form's width and height.

// Access: Shared

// Parameters: 
//   $var1 : Pointer : A pointer to the form's table
//   $var2 : Variant : The name of the form, or a form object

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
// Wayne Stewart, 2026-12-22 - accepts a form object; its size comes from the object
// ----------------------------------------------------

#DECLARE($var1 : Variant; $var2 : Variant) : Integer

var $windowRef_i; $width_i; $height_i; $numPages_i : Integer
var $formTable_ptr : Pointer
var $formName_t; $key_t : Text
var $fixedWidth_b; $fixedHeight_b : Boolean
var $form_v : Variant
var $form_o; $page_o; $object_o : Object
var $right_i; $bottom_i; $page_i : Integer

If (Value type($var1)=Is pointer)
	$formTable_ptr:=$var1
	$form_v:=$var2
Else 
	$form_v:=$var1
End if 

If (Value type($form_v)=Is object)
	$form_o:=$form_v
	$formName_t:="(form object)"
Else 
	$form_o:=Null
	$formName_t:=$form_v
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
	Case of 
		: (($formTable_ptr=Null) & ($form_o=Null))
			$windowRef_i:=Open form window($formName_t; Palette form window)
		: ($formTable_ptr=Null)
			$windowRef_i:=Open form window($form_o; Palette form window)
		: ($form_o=Null)
			$windowRef_i:=Open form window($formTable_ptr->; $formName_t; Palette form window)
		Else 
			$windowRef_i:=Open form window($formTable_ptr->; $form_o; Palette form window)
	End case 
	
	Fnd.Wnd.Initialized_b:=False  // So the variables get reset to their default values, matching Fnd_Wnd_OpenWindow.
	
Else 
	
	If ($form_o=Null)
		EXECUTE METHOD("Fnd_Host_GetFormProperties"; *; $formTable_ptr; $formName_t; ->$width_i; ->$height_i)
		
	Else 
		// A form object's size: its own width and height, else its size anchor plus the
		//   margins, else the extent of the objects on pages 0 and 1 plus the margins.
		//   The objects of an inherited form are not counted.
		$width_i:=Num($form_o.width)
		$height_i:=Num($form_o.height)
		If (($width_i=0) | ($height_i=0))
			$right_i:=0
			$bottom_i:=0
			$page_i:=0
			If ($form_o.pages#Null)
				For each ($page_o; $form_o.pages)
					If (($page_o#Null) && ($page_o.objects#Null))
						For each ($key_t; $page_o.objects)
							$object_o:=$page_o.objects[$key_t]
							Case of 
								: (String($form_o.formSizeAnchor)#"")
									If ($key_t=String($form_o.formSizeAnchor))
										$right_i:=Num($object_o.left)+Num($object_o.width)
										$bottom_i:=Num($object_o.top)+Num($object_o.height)
									End if 
								: ($page_i<=1)
									If ((Num($object_o.left)+Num($object_o.width))>$right_i)
										$right_i:=Num($object_o.left)+Num($object_o.width)
									End if 
									If ((Num($object_o.top)+Num($object_o.height))>$bottom_i)
										$bottom_i:=Num($object_o.top)+Num($object_o.height)
									End if 
							End case 
						End for each 
					End if 
					$page_i:=$page_i+1
				End for each 
			End if 
			If ($right_i>0)
				$width_i:=$right_i+Num($form_o.rightMargin)
			End if 
			If ($bottom_i>0)
				$height_i:=$bottom_i+Num($form_o.bottomMargin)
			End if 
		End if 
	End if 
	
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