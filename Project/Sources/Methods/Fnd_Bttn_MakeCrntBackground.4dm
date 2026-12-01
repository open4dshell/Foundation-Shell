//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_MakeCrntBackground (width) --> Picture

// Returns the background to use with the currently selected "Pref" style button.
// Similar to Fnd_Bttn_MakeBackground, but designed for the background
//   of the currently selected button (Mac OS X Prefs style).
// This routine also isn't as optimized as Fnd_Bttn_MakeBackground.

// Access: Private

// Parameters: 
//   $inWidth_i : Longint : The required width of the background

// Returns: 
//   $background_pic : Picture : The background picture

// Created by Dave Batton on Apr 13, 2005
// Modified by Dave Batton on Nov 18, 2005
//   Generated backgrounds are now added to the image cache.
// Modified: [1] John Craig, 02/07/2014, 13:48:18 Changed | picture operator to COMBINE PICTURES with Superimposition method
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inWidth_i : Integer)->$background_pic : Picture

var $width_i; $index_i; $bit_i; $background_picWidth_i; $leftEdgeSize_i; $rightEdgeSize_i; $height_i; $pixel_i : Integer
var $cacheName_t : Text
var $cached_b : Boolean

$width_i:=$inWidth_i

If ($width_i>0)
	//Check to see if the image is the in cache
	$cacheName_t:=Fnd_Bttn_GetPictureName("background"; String($width_i); "current")
	$cached_b:=(Fnd.Bttn.cache.query("name = :1"; $cacheName_t).length>0)
	
	If ($cached_b)
		$background_pic:=Fnd_Bttn_Cache_Image_Get($cacheName_t)
		
	Else 
		// Get the widths of the end caps.
		PICTURE PROPERTIES(Fnd.Bttn.bgLeftCrnt; $leftEdgeSize_i; $height_i)
		PICTURE PROPERTIES(Fnd.Bttn.bgRightCrnt; $rightEdgeSize_i; $height_i)
		
		//Decrement the width by the size of the end pieces
		If ($width_i>($leftEdgeSize_i+$rightEdgeSize_i))
			$width_i:=$width_i-($leftEdgeSize_i+$rightEdgeSize_i)
		End if 
		
		//Add the left hand edge of the rollover picture.
		$background_pic:=Fnd.Bttn.bgLeftCrnt
		$background_picWidth_i:=$leftEdgeSize_i
		
		//Build the background of the rollover to the correct width
		For ($pixel_i; 1; $width_i)
			// Modified: [1] John Craig, 02/07/2014, 13:48:18 Changed | picture operator to COMBINE PICTURES with Superimposition method -->
			//$background_pic:=$background_pic | (Fnd.Bttn.bgMidCrnt+$background_picWidth_i)
			COMBINE PICTURES($background_pic; $background_pic; Superimposition; Fnd.Bttn.bgMidCrnt; $background_picWidth_i; 0)
			// Modified: [1] John Craig, 02/07/2014, 13:48:18 Changed | picture operator to COMBINE PICTURES with Superimposition method <--
			
			$background_picWidth_i:=$background_picWidth_i+1
		End for 
		
		//Add the right hand edge to the rollover picture.
		// Modified: [1] John Craig, 02/07/2014, 13:48:18 Changed | picture operator to COMBINE PICTURES with Superimposition method -->
		//$background_pic:=$background_pic | (Fnd.Bttn.bgRightCrnt+$background_picWidth_i)
		COMBINE PICTURES($background_pic; $background_pic; Superimposition; Fnd.Bttn.bgRightCrnt; $background_picWidth_i; 0)
		// Modified: [1] John Craig, 02/07/2014, 13:48:18 Changed | picture operator to COMBINE PICTURES with Superimposition method <--
		
	End if 
End if 

//Return the background image.
