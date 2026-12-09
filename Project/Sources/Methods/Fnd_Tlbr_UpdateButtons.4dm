//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_UpdateButtons

// Redraws the toolbar, but only if it needs it.  If no code has been called which
//   effects the toolbar, then there is no reason to redraw it.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Mark Mitchenall on 7/2/02
// Modified by Dave Batton on May 15, 2004
//   Added some code to resize the background objects when the window is resized.
// Modified by Dave Batton on Mar 7, 2005
//   I was passing the button type as the third parameter to two routines that
//   didn't expect a third parameter. This has been fixed.
// Modified by Dave Batton on May 10, 2005
//   Removed the references to the unused references to the Fnd_Tlbr_ObjectStates_at array.
// Modified by Dave Batton on Nov 18, 2005
//   Added support for menu buttons.
// Modified by Dave Batton on Feb 18, 2006
//   Removed two unused parameters.
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-09 - The modern toolbar form is laid out by Fnd_Tlbr_ModernButtons
// ----------------------------------------------------

var $leftOffset_i; $numActualButtons_i; $objectNumber_i; $toolbarWidth_i; $windowBottom_i; $windowLeft_i; $windowRight_i; $windowTop_i : Integer
var $windowWidth_i : Integer
var $Picture_pic : Picture
var $IconName_t; $Label_t; $oldButtonPlatform_t; $oldButtonStyle_t; $Variation_t : Text

ARRAY LONGINT($objectSizes_ai; 0)
ARRAY LONGINT($objectWidths_ai; 0)
ARRAY LONGINT($topOffsets_ai; 0)
ARRAY TEXT($objectVariations_at; 0)


If ((Not(Fnd.Tlbr.ButtonsAreValid_b)) && (OBJECT Get type(*; "Fnd_Tlbr_TextSize")#Object type unknown))
	Fnd_Tlbr_ModernButtons  // Only the modern form has that object. Leaves the buttons valid.
End if 

If (Not(Fnd.Tlbr.ButtonsAreValid_b))
	Fnd.Tlbr.ButtonsAreValid_b:=True
	
	// Hide all of the buttons.
	OBJECT SET VISIBLE(*; "Fnd_Tlbr_PictureButton@"; False)
	
	// Hide the menu related stuff.
	OBJECT SET VISIBLE(*; "Fnd_Tlbr_InvisibleButton@"; False)
	OBJECT SET VISIBLE(*; "Fnd_Tlbr_MenuIndicator@"; False)
	
	// Hide all of the shortcut buttons and move them offscreen.
	//SET VISIBLE(*;"Fnd_Tlbr_Shortcut@";False)
	OBJECT SET ENABLED(*; "Fnd_Tlbr_Shortcut_@"; False)
	OBJECT MOVE(*; "Fnd_Tlbr_Shortcut_@"; -1; -1; -1; -1; *)
	
	ARRAY LONGINT($objectNumbers_ai; Fnd.Tlbr.UsedObjects_i)
	ARRAY TEXT($objectVariations_at; Fnd.Tlbr.UsedObjects_i)
	ARRAY LONGINT($objectWidths_ai; Fnd.Tlbr.UsedObjects_i)
	ARRAY LONGINT($objectSizes_ai; Fnd.Tlbr.UsedObjects_i)
	ARRAY LONGINT($topOffsets_ai; Fnd.Tlbr.UsedObjects_i)
	
	$toolbarWidth_i:=0
	
	//determine the width of each button and the total width of the toolbar
	$numActualButtons_i:=0
	
	// Set the style for the drawing we're about to do.
	$oldButtonStyle_t:=Fnd_Bttn_Style
	Fnd_Bttn_Style(Fnd.Tlbr.Style_t)
	
	$oldButtonPlatform_t:=Fnd_Bttn_Platform
	Fnd_Bttn_Platform(Fnd.Tlbr.Platform_t)
	
	//*************************************************
	//* DETERMINE BUTTON WIDTHS AND MAXIMUM WIDTH OF TOOLBAR
	//*************************************************
	For ($objectNumber_i; 1; Fnd.Tlbr.UsedObjects_i)
		
		Case of 
			: (Fnd.Tlbr.Types_c[$objectNumber_i-1]=4)  //it's a line
				Fnd.Tlbr.ButtonImages_c[$objectNumber_i-1]:=Fnd_Tlbr_Divider_GetPicture(Fnd.Tlbr.DividerImageName_t)  // DB060218
				$objectWidths_ai{$objectNumber_i}:=1
				$toolbarWidth_i:=$toolbarWidth_i+Fnd.Tlbr.DividerPadding_i+$objectWidths_ai{$objectNumber_i}+Fnd.Tlbr.DividerPadding_i
				$topOffsets_ai{$objectNumber_i}:=Fnd.Tlbr.DividerTopOffset_i
				$objectVariations_at{$objectNumber_i}:=""
				
			Else   // It's a button.
				$numActualButtons_i:=$numActualButtons_i+1
				Case of   // DB051118 - The whole Case statement is new.
					: ((Fnd.Tlbr.Style_t="prefs") & (Fnd.Tlbr.Names_c[$objectNumber_i-1]=Fnd.Tlbr.CurrentButton_t))
						$objectVariations_at{$objectNumber_i}:="current"
					: ((Fnd.Tlbr.Style_t#"prefs") & (Fnd.Tlbr.MenuItems_c[$objectNumber_i-1].length>0))
						$objectVariations_at{$objectNumber_i}:="menu"
					Else 
						$objectVariations_at{$objectNumber_i}:=""
				End case 
				$objectWidths_ai{$objectNumber_i}:=Fnd_Bttn_GetPictureWidth(Fnd.Tlbr.IconNames_c[$objectNumber_i-1]; Fnd.Tlbr.Labels_c[$objectNumber_i-1]; $objectVariations_at{$objectNumber_i})  // DB051118
				$objectNumbers_ai{$numActualButtons_i}:=$objectNumber_i
				$objectSizes_ai{$objectNumber_i}:=0
				$toolbarWidth_i:=$toolbarWidth_i+$objectWidths_ai{$objectNumber_i}+Fnd.Tlbr.ButtonPadding_i
				
				// Fnd_Log_Enable(True)
				
				$IconName_t:=Fnd.Tlbr.IconNames_c[$objectNumber_i-1]
				$Label_t:=Fnd.Tlbr.Labels_c[$objectNumber_i-1]
				$Variation_t:=$objectVariations_at{$objectNumber_i}
				
				$Picture_pic:=Fnd_Bttn_GetPicture($IconName_t; $Label_t; $Variation_t)  // DB051118
				//Fnd_Log_AddEntry ("Fnd_Bttn_GetPicture";"Object: "+String($objectNumber_i);"Icon: "+$IconName_t;"Label: "+$Label_t;"Variation: "+$Variation_t;"Picture: "+String(Picture size($Picture_pic)))\
					
				
				
				
				
				
				Fnd.Tlbr.ButtonImages_c[$objectNumber_i-1]:=$Picture_pic
				
				$topOffsets_ai{$objectNumber_i}:=Fnd.Tlbr.ButtonTopOffset_i
		End case 
	End for 
	
	ARRAY LONGINT($objectNumbers_ai; $numActualButtons_i)
	
	//Get the width of the window and compensate for a scrollbar
	GET WINDOW RECT($windowLeft_i; $windowTop_i; $windowRight_i; $windowBottom_i)
	$windowWidth_i:=$windowRight_i-$windowLeft_i
	$windowWidth_i:=$windowWidth_i-7  //space for the scrollbar
	
	//*************************************************
	//* ENSURE TOOLBAR FITS WINDOW SIZE
	//*************************************************
	//Now we have to find out if the toolbar is wider than the size of the window, and
	//if it is, we need to resize some of the buttons so that the toolbar will fit
	//nicely.
	If (Fnd.Tlbr.Style_t="Small@")  // The only way we put labels beside the icon.
		For ($objectNumber_i; Fnd.Tlbr.UsedObjects_i; 1; -1)
			If ($toolbarWidth_i>$windowWidth_i)  // We're still too wide.
				If (Fnd.Tlbr.Types_c[$objectNumber_i-1]=0)  // It's a button.
					If (Fnd.Tlbr.IconNames_c[$objectNumber_i-1]#"")  // It has an icon.
						If (Fnd.Tlbr.Labels_c[$objectNumber_i-1]#"")  // It has text.
							Fnd.Tlbr.ButtonImages_c[$objectNumber_i-1]:=Fnd_Bttn_GetPicture(Fnd.Tlbr.IconNames_c[$objectNumber_i-1]; ""; $objectVariations_at{$objectNumber_i})  // DB051118
							$toolbarWidth_i:=$toolbarWidth_i-$objectWidths_ai{$objectNumber_i}
							$objectWidths_ai{$objectNumber_i}:=Fnd_Bttn_GetPictureWidth(Fnd.Tlbr.IconNames_c[$objectNumber_i-1]; ""; $objectVariations_at{$objectNumber_i})  // DB051118
							$toolbarWidth_i:=$toolbarWidth_i+$objectWidths_ai{$objectNumber_i}
						End if 
					End if 
				End if 
			End if 
		End for 
	End if 
	
	//*************************************************
	//* DRAW THE TOOLBAR BUTTONS AT THE DETERMINED SIZES
	//*************************************************
	
	$leftOffset_i:=Fnd.Tlbr.ButtonLeftOffset_i
	
	OBJECT SET VISIBLE(*; "Fnd_Tlbr_PrefHighlight"; False)
	
	For ($objectNumber_i; 1; Fnd.Tlbr.UsedObjects_i)
		Case of 
			: (Fnd.Tlbr.Types_c[$objectNumber_i-1]=4)  //it's a divider line
				$leftOffset_i:=$leftOffset_i-Fnd.Tlbr.ButtonPadding_i+Fnd.Tlbr.DividerPadding_i  // Swap the last padding we added for the divider padding.
				Fnd_Tlbr_Object_Draw($objectNumber_i; $objectVariations_at{$objectNumber_i}; $leftOffset_i; $topOffsets_ai{$objectNumber_i})
				$leftOffset_i:=$leftOffset_i+$objectWidths_ai{$objectNumber_i}+Fnd.Tlbr.DividerPadding_i
				
			: ($objectSizes_ai{$objectNumber_i}=1)  // Draw a small button.
				Fnd_Tlbr_Object_Draw($objectNumber_i; $objectVariations_at{$objectNumber_i}; $leftOffset_i; $topOffsets_ai{$objectNumber_i})
				$leftOffset_i:=$leftOffset_i+$objectWidths_ai{$objectNumber_i}+Fnd.Tlbr.ButtonPadding_i
				
			Else 
				Fnd_Tlbr_Object_Draw($objectNumber_i; $objectVariations_at{$objectNumber_i}; $leftOffset_i; $topOffsets_ai{$objectNumber_i})
				$leftOffset_i:=$leftOffset_i+$objectWidths_ai{$objectNumber_i}+Fnd.Tlbr.ButtonPadding_i
		End case 
		
	End for 
	
	Fnd_Bttn_Style($oldButtonStyle_t)
	Fnd_Bttn_Platform($oldButtonPlatform_t)
End if 