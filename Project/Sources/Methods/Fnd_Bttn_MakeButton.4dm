//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_MakeButton (icon name; button label; variation) --> Picture

// Returns a picture of the button * 4 for use as a 4D picture button.
// Assumes the button style has been previously defined.
// This isn't called directly. Call Fnd_Bttn_GetPicture. It will check
//   the cache first, then call this only if necessary.

// Supports these variations:
//   "" : A standard button
//   "current" : The currently selected button (Mac OS X Prefs style)
//   "menu" : Adds a menu indicator triangle

// Access: Private

// Parameters: 
//   $iconName_t : Text : The name of the icon to use from the 4D picture library
//   $buttonText_t : Text : The label for the button
//   $variation_t : Text : The variation name

// Returns: 
//   $rollover_pic : Picture : A picture to use for a 4D picture rollover button

// Created by Mark Mitchenall on 18/9/01
//   Original Method Name: rollover_MakeButton
//   Part of the toolbar_Component, ©2001 mitchenall.com
//   Used with permission.
// Modified by Dave Batton on Feb 20, 2004
//   Updated specifically for use by the Foundation Shell.
// Modified by Dave Batton on Apr 13, 2005
//   Added the new "variation" parameter to support "Prefs" buttons.
// Modified by Dave Batton on Nov 18, 2005
//   Added support for the menu indicator graphic.
// Modified: [1] John Craig, 02/07/2014, 13:45:22 Changed | picture operator to COMBINE PICTURES with Superimposition method
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($iconName_t : Text; $buttonText_t : Text; $variation_t : Text)->$rollover_pic : Picture

var $icon_pic; $text_pic; $menu_pic : Picture
var $buttonWidth_i; $iconWidth_i; $iconHeight_i; $textWidth_i : Integer
var $contentShift_i; $iconLeftOffset_i; $textHeight_i; $textLeftOffset_i; $menuLeftOffset_i : Integer


$iconWidth_i:=0
$textWidth_i:=0

$iconLeftOffset_i:=Fnd.Bttn.iconLeftOffset  // We may temporarily change these values.
$textLeftOffset_i:=Fnd.Bttn.textLeftOffset

//Get the icon picture for this rollover if applicable
If ($iconName_t#"")
	//Icon was specified, so create the picture containing the 4 copies of it  
	$icon_pic:=Fnd_Bttn_MakeIconPicture($iconName_t)
	
	//Determine the overall width of the icon, including any padding
	PICTURE PROPERTIES($icon_pic; $iconWidth_i; $iconHeight_i)
	$iconWidth_i:=Fnd.Bttn.iconLeftOffset+$iconWidth_i+Fnd.Bttn.iconRightOffset
End if 

//Get the text picture for this rollover if applicable
If ($buttonText_t#"")
	//Text was specified, so create the picture with the 4 copies of it
	$text_pic:=Fnd_Bttn_MakeTextPicture($buttonText_t)
	
	//Determine the overall width and offset of the text depending on the actual width
	//plus any padding also depending on whether there was an icon.
	PICTURE PROPERTIES($text_pic; $textWidth_i; $textHeight_i)
	$textWidth_i:=Fnd.Bttn.textLeftOffset+$textWidth_i+Fnd.Bttn.textRightOffset
End if 


Case of 
	: ((Fnd.Bttn.labelPlacement=On the right) & ($buttonText_t=""))  // Just an icon, no text.
		If ($variation_t="menu")
			$menuLeftOffset_i:=$iconLeftOffset_i+$iconWidth_i+Fnd.Bttn.menuIndicatorHOffset
			$buttonWidth_i:=$iconLeftOffset_i+$iconWidth_i+Fnd.Bttn.menuIndicatorPadding
		Else 
			$buttonWidth_i:=$iconWidth_i
		End if 
		
	: ((Fnd.Bttn.labelPlacement=On the right) & ($iconName_t=""))  // Just text, no icon.
		If ($variation_t="menu")
			$menuLeftOffset_i:=$textLeftOffset_i+$textWidth_i+Fnd.Bttn.menuIndicatorHOffset
			$buttonWidth_i:=$textLeftOffset_i+$textWidth_i+Fnd.Bttn.menuIndicatorPadding
		Else 
			$buttonWidth_i:=$textWidth_i
		End if 
		
	: (Fnd.Bttn.labelPlacement=On the right)  // Text to the right of the button.
		$textLeftOffset_i:=$iconWidth_i
		If ($variation_t="menu")
			$menuLeftOffset_i:=$iconLeftOffset_i+$iconWidth_i+$textWidth_i+Fnd.Bttn.menuIndicatorHOffset-4
			$buttonWidth_i:=$iconWidth_i+$textWidth_i+Fnd.Bttn.menuIndicatorPadding
		Else 
			$buttonWidth_i:=$iconWidth_i+$textWidth_i-Fnd.Bttn.iconRightOffset
		End if 
		
	: (Fnd.Bttn.labelPlacement=At the bottom)  // Text below the button.
		If ($textWidth_i>$iconWidth_i)
			$buttonWidth_i:=$textWidth_i
			$iconLeftOffset_i:=Fnd.Bttn.iconLeftOffset+(($buttonWidth_i-$iconWidth_i)/2)
		Else 
			$buttonWidth_i:=$iconWidth_i
			$textLeftOffset_i:=Fnd.Bttn.textLeftOffset+(($buttonWidth_i-$textWidth_i)/2)
		End if 
		If ($variation_t="menu")
			$menuLeftOffset_i:=$iconLeftOffset_i+$iconWidth_i+Fnd.Bttn.menuIndicatorHOffset
			If ($buttonWidth_i<($iconWidth_i+Fnd.Bttn.menuIndicatorPadding))
				$buttonWidth_i:=$iconWidth_i+Fnd.Bttn.menuIndicatorPadding
			End if 
		End if 
		
	Else   // Label placement = None
		$buttonWidth_i:=$iconWidth_i
End case 


// Some styles have a minimum button width. Make sure all of the buttons are at least this wide.
If ($buttonWidth_i<Fnd.Bttn.minButtonWidth)
	$contentShift_i:=(Fnd.Bttn.minButtonWidth-$buttonWidth_i)/2
	$iconLeftOffset_i:=$iconLeftOffset_i+$contentShift_i
	$textLeftOffset_i:=$textLeftOffset_i+$contentShift_i
	$menuLeftOffset_i:=$menuLeftOffset_i+$contentShift_i
	$buttonWidth_i:=Fnd.Bttn.minButtonWidth
End if 

// Mod by Wayne Stewart, 2016-11-17 - Don't bother with background
If (True)
	//Now that we've determined the width of the button, we can create the button
	//background and apply the images into the correct places
	If (($variation_t="current") & (Fnd.Bttn.style="Prefs"))  // "current" only works with this style.
		$rollover_pic:=Fnd_Bttn_MakeCrntBackground($buttonWidth_i)
	Else 
		$rollover_pic:=Fnd_Bttn_MakeBackground($buttonWidth_i)
	End if 
	
End if 
// Modified: [1] John Craig, 02/07/2014, 13:45:22 Changed | picture operator to COMBINE PICTURES with Superimposition method -->
//$rollover_pic:=$rollover_pic | (($icon_pic+$iconLeftOffset_i)/Fnd.Bttn.iconTopOffset)
//$rollover_pic:=$rollover_pic | (($text_pic+$textLeftOffset_i)/Fnd.Bttn.textTopOffset)
COMBINE PICTURES($rollover_pic; $rollover_pic; Superimposition; $icon_pic; $iconLeftOffset_i; Fnd.Bttn.iconTopOffset)
COMBINE PICTURES($rollover_pic; $rollover_pic; Superimposition; $text_pic; $textLeftOffset_i; Fnd.Bttn.textTopOffset)
// Modified: [1] John Craig, 02/07/2014, 13:45:22 Changed | picture operator to COMBINE PICTURES with Superimposition method <--

If ($variation_t="menu")
	$menu_pic:=Fnd_Bttn_MakeMenuIndicatorPic
	
	// Modified: [1] John Craig, 02/07/2014, 13:45:22 Changed | picture operator to COMBINE PICTURES with Superimposition method -->
	//$rollover_pic:=$rollover_pic | (($menu_pic+$menuLeftOffset_i)/Fnd.Bttn.menuIndicatorVOffset)
	COMBINE PICTURES($rollover_pic; $rollover_pic; Superimposition; $menu_pic; $menuLeftOffset_i; Fnd.Bttn.menuIndicatorVOffset)
	// Modified: [1] John Craig, 02/07/2014, 13:45:22 Changed | picture operator to COMBINE PICTURES with Superimposition method <--
	
End if 

//Return the picture.

