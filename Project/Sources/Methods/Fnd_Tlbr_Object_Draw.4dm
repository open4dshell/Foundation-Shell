//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Object_Draw (object number; variation; left offset; top offset{; width; height})

// Draws a toolbar object in the specified position. Doesn't actually do any
//   drawing. It just moves a picture button into the right location and makes
//   it visible.

// Access: Private

// Parameters: 
//   $objectNumber_i : Text : The object number
//   $variation_t : Text : The object's variation
//   $leftOffset_i : Longint : The left offset
//   $topOffset_i : Longint : The top offset
//   $newWidth_i : Integer : The width, for a native button (optional)
//   $newHeight_i : Integer : The height, for a native button (optional)

// Returns: Nothing

// Created by Dave Batton on Feb 15, 2004
//   Based on the Mark Mitchenall's toolbar drawing routines.
// Modified by Dave Batton on May 10, 2005
//   Changed the Fnd_Tlbr_ObjectStates_at array to a Boolean array named Fnd_Tlbr_ObjectEnabled_ab.
// Modified by Dave Batton on Nov 18, 2005
//   Added support for the new variation parameter.
// Modified by Walt Nelson (9/10/09) to fix problem of passing an array of pointers to host variables in compiled apps
//[1] Added by: John Craig (8/17/09)
// Modified by Ed Heckman, October 27, 2015
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-09 - Optional size, for the native buttons of the modern toolbar form
// ----------------------------------------------------
#DECLARE($objectNumber_i : Integer; $variation_t : Text; $leftOffset_i : Integer; $topOffset_i : Integer; $newWidth_i : Integer; $newHeight_i : Integer)
var $width_i; $height_i; $iconWidth_i : Integer
var $objectName_t : Text
var $picture : Picture
var $hostButtonName_t : Text


If ($objectNumber_i<=Storage.Fnd.Tlbr.maxObjects)  // The host form has that many buttons.
	If (Count parameters>=6)  // A native button, which has no picture to take its size from
		$width_i:=$newWidth_i
		$height_i:=$newHeight_i
		
	Else 
		$picture:=Fnd.Tlbr.ButtonImages_c[$objectNumber_i-1]  // A copy, which is also what the host is given below
		PICTURE PROPERTIES($picture; $width_i; $height_i)
		$height_i:=$height_i/4  // Because we have 4 images for a rollover button.
	End if 
	
	$hostButtonName_t:="Fnd_Tlbr_PictureButton"+String($objectNumber_i)+"_i"
	OBJECT SET VISIBLE(*; $hostButtonName_t; True)
	OBJECT MOVE(*; $hostButtonName_t; $leftOffset_i; $topOffset_i; $leftOffset_i+$width_i; $topOffset_i+$height_i; *)
	
	// We need to set the host database's picture variable.
	If ((Count parameters<6) & ($objectNumber_i<=Fnd.Tlbr.HostPictureVars_c.length))
		If (Fnd.Tlbr.HostPictureVars_c[$objectNumber_i-1]#Null)  // A nil pointer is held as Null.
			
			//EXECUTE METHOD("Fnd_HOST_Tlbr_SetBtnPict";*;$objectNumber_i;$picture_ptr->)  `[1] Added by: John Craig (8/17/09) 
			// wwn (9/14/09) when host is compiled and component is intrepreted $picture_ptr-> is gibberish
			
			EXECUTE METHOD("Fnd_HOST_Tlbr_SetBtnPict"; *; $objectNumber_i; $picture)  //[1] Added by: John Craig (8/17/09) wwn 9/14/09 was $picture_ptr
			
			//Fnd.Tlbr.HostPictureVars_c[$objectNumber_i-1]->:=$picture_ptr->
		End if 
	End if 
	
	If (Bool(Fnd.Tlbr.Enabled_c[$objectNumber_i-1]))
		//The button is enabled  
		//OBJECT SET ENABLED(Fnd_Tlbr_PictureButtons_aptr{$objectNumber_i}->)
		OBJECT SET ENABLED(*; "Fnd_Tlbr_PictureButton"+String($objectNumber_i)+"_i"; True)
		
		// DB051107 - If it's a menu button, put an invisible button on top of the normal button.
		// Also put a menu indicator beside the button.
		If ($variation_t="menu")
			$objectName_t:="Fnd_Tlbr_InvisibleButton"+String($objectNumber_i)+"_i"
			OBJECT SET VISIBLE(*; $objectName_t; True)
			OBJECT MOVE(*; $objectName_t; $leftOffset_i; $topOffset_i; $leftOffset_i+$width_i; $topOffset_i+$height_i; *)
			OBJECT SET ENABLED(*; $objectName_t; True)
			
			//$iconWidth_i:=Fnd_Bttn_GetPictureWidth (Fnd.Tlbr.IconNames_c[$objectNumber_i-1];"")  ` Since we use a blank label, we get just the icon width.
			//$objectName_t:="Fnd_Tlbr_MenuIndicator"+String($objectNumber_i)
			//SET VISIBLE(*;$objectName_t;True)
			//$left_i:=$leftOffset_i+Round(($width_i+$iconWidth_i)/2;0)+2+Fnd_Tlbr_MenuIndicatorHOffset_i
			//$top_i:=$topOffset_i+Fnd.Tlbr.ButtonTopOffset_i+Fnd_Tlbr_MenuIndicatorVOffset_i
			//MOVE OBJECT(*;$objectName_t;$left_i;$top_i;$left_i+7;$top_i+4;*)  ` 7 and 4 are the width and height of the indicator graphic.
		End if 
		
		If (Length(Fnd.Tlbr.Shortcuts_c[$objectNumber_i-1])>0)  // Length, not #"": Char(Backspace)#"" is False
			$objectName_t:="Fnd_Tlbr_Shortcut_"+Fnd_Tlbr_ShortcutKeyName_Get(Fnd.Tlbr.Shortcuts_c[$objectNumber_i-1])
			//SET VISIBLE(*;$objectName_t;True)
			OBJECT MOVE(*; $objectName_t; $leftOffset_i; $topOffset_i; $leftOffset_i+1; $topOffset_i+1; *)
			OBJECT SET ENABLED(*; $objectName_t; True)
		End if 
		
	Else 
		//The button is disabled, so disabled the picture button and hide the shortcut 
		//button if there is one.  
		//OBJECT SET ENABLED(Fnd_Tlbr_PictureButtons_aptr{$objectNumber_i}->)
		OBJECT SET ENABLED(*; "Fnd_Tlbr_PictureButton"+String($objectNumber_i)+"_i"; False)
		If (Length(Fnd.Tlbr.Shortcuts_c[$objectNumber_i-1])>0)
			$objectName_t:="Fnd_Tlbr_Shortcut_"+Fnd_Tlbr_ShortcutKeyName_Get(Fnd.Tlbr.Shortcuts_c[$objectNumber_i-1])
			OBJECT MOVE(*; $objectName_t; -1; -1; -1; -1; *)
			OBJECT SET ENABLED(*; $objectName_t; False)
		End if 
	End if 
	
	//If (Bool(Fnd.Tlbr.Enabled_c[$objectNumber_i-1]))
	//Fnd_Tlbr_PictureButtons_aptr{$objectNumber_i}->:=1
	//Else 
	//Fnd_Tlbr_PictureButtons_aptr{$objectNumber_i}->:=0
	//End if 
	
	//Fnd_Tlbr_Item_ToolTip_Draw ($objectNumber_i)
End if 