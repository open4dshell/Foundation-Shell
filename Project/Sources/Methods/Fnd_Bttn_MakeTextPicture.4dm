//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_MakeTextPicture (button label) --> Picture

// Creates a picture of the specified label.

// Access: Private

// Parameters: 
//   $buttonText_t : Text : The label for the button

// Returns: 
//   $combinedText_pic : Picture : A picture of the label (x4)

// Created by Mark Mitchenall on 18/9/01
//   Original Method Name: rollover_MakeTextPicture
//   Part of the toolbar_Component, ©2001 mitchenall.com
//   Used with permission.
// Modified by Dave Batton on Feb 20, 2004
//   Updated specifically for use by the Foundation Shell.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($buttonText_t : Text)->$combinedText_pic : Picture

var $singleText_pic; $singleTextDown_pic; $singleTextDisabled_pic : Picture
var $index_i; $width_i; $height_i : Integer


If (Fnd.Bttn.labelPlacement#None)
	//Determine the size of the button text.
	$width_i:=Fnd_Ext_TextWidth($buttonText_t; Fnd.Bttn.fontName; Fnd.Bttn.fontSize; Fnd.Bttn.fontStyle)
	$width_i:=$width_i+Fnd.Bttn.textRightPadding
	
	//$height_i:=Fnd_CT_Get_FontHeight (Fnd.Bttn.fontName;Fnd.Bttn.fontSize)
	// Modified by: Walt Nelson (1/21/11) replace with Wayne's way
	$height_i:=Fnd_SVG_GetStringHeight($buttonText_t; Fnd.Bttn.fontName; Fnd.Bttn.fontSize; Fnd.Bttn.fontStyle)
	// Modified by: Walt Nelson (11/20/10)
	$height_i:=$height_i+Fnd.Bttn.textBottomPadding
	
	//Create the normal version of the text in the default colour
	$singleText_pic:=Fnd_Bttn_TextToPict($buttonText_t; Fnd.Bttn.fontName; Fnd.Bttn.fontSize; Fnd.Bttn.fontStyle; $width_i; $height_i)
	$singleTextDisabled_pic:=Fnd_Bttn_TextToPict($buttonText_t; Fnd.Bttn.fontName; Fnd.Bttn.fontSize; Fnd.Bttn.fontStyle; $width_i; $height_i; 0x00888888)  //Create the disabled version of the text which is 50% grey
	
	Case of 
		: (Fnd.Bttn.textDownStyle=Bold)
			COMBINE PICTURES($singleTextDown_pic; $singleTextDisabled_pic; Superimposition; $singleText_pic; 0; -1)
		Else 
			$singleTextDown_pic:=$singleText_pic  // Plain
	End case 
	
	//Arrange the normal text in the picture.
	$combinedText_pic:=$singleText_pic
	TRANSFORM PICTURE($combinedText_pic; Translate; Fnd.Bttn.horizontalShift[1]; Fnd.Bttn.verticalShift[1])
	
	COMBINE PICTURES($combinedText_pic; $combinedText_pic; Superimposition; $singleTextDown_pic; Fnd.Bttn.horizontalShift[2]; ((Fnd.Bttn.buttonHeight*1)+(Fnd.Bttn.verticalShift[2])))
	COMBINE PICTURES($combinedText_pic; $combinedText_pic; Superimposition; $singleText_pic; Fnd.Bttn.horizontalShift[3]; ((Fnd.Bttn.buttonHeight*2)+(Fnd.Bttn.verticalShift[3])))
	COMBINE PICTURES($combinedText_pic; $combinedText_pic; Superimposition; $singleTextDisabled_pic; Fnd.Bttn.horizontalShift[4]; ((Fnd.Bttn.buttonHeight*3)+(Fnd.Bttn.verticalShift[4])))
	
Else 
	$combinedText_pic:=$combinedText_pic*0  // No labels = no picture.
End if 
