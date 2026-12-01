//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Bttn_MakeIconPicture (icon name) --> Picture


// Creates a picture containing the 4 icons arranged for the rollover button,

//   spaced according to the button height.


// Access: Private


// Parameters: 

//   $iconName_t : Text : The name of the icon


// Returns: 

//   $icons_pic : Picture : A picture of the icon over the background


// Created by Mark Mitchenall on 17/9/01

//   Original Method Name: rollover_MakeIconPicture

//   Part of the toolbar_Component, ©2001 mitchenall.com

//   Used with permission.

// Modified by Dave Batton on Feb 20, 2004

//   Updated specifically for use by the Foundation Shell.

// Modified by Dave Batton on Jan 8, 2005

//   Removed the calls to Fnd_Bttn_GetIcon and Fnd_Bttn_GetIcon and replaced

//      them with a call to the modified Fnd_Bttn_GetIcon method.
// Modified: [1] John Craig, 02/07/2014, 13:51:17 Changed | picture operator to COMBINE PICTURES with Superimposition method

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($iconName_t : Text)->$icons_pic : Picture

var $iconNormal_pic; $iconSelected_pic; $iconDisabled_pic : Picture


//Get the 2 pictures for the icon into local pictures variables


$iconNormal_pic:=Fnd_Bttn_GetIcon($iconName_t)
If (Fnd.Bttn.platform="Win")
	$iconSelected_pic:=Fnd_Bttn_GetIcon($iconName_t)
Else 
	$iconSelected_pic:=Fnd_Bttn_GetIcon($iconName_t; "selected")
End if 
$iconDisabled_pic:=Fnd_Bttn_GetIcon($iconName_t; "disabled")

//Now create a picture containing the 4 icons at the correct distances appart

// Modified: [1] John Craig, 02/07/2014, 13:51:17 Changed | picture operator to COMBINE PICTURES with Superimposition method -->
//$icons_pic:=$iconNormal_pic+(Fnd.Bttn.horizontalShift[1])/(Fnd.Bttn.verticalShift[1])
//$icons_pic:=$icons_pic | (($iconSelected_pic+(Fnd.Bttn.horizontalShift[2]))/((Fnd.Bttn.buttonHeight*1)+(Fnd.Bttn.verticalShift[2])))
//$icons_pic:=$icons_pic | (($iconNormal_pic+(Fnd.Bttn.horizontalShift[3]))/((Fnd.Bttn.buttonHeight*2)+(Fnd.Bttn.verticalShift[3])))
//$icons_pic:=$icons_pic | (($iconDisabled_pic+(Fnd.Bttn.horizontalShift[4]))/((Fnd.Bttn.buttonHeight*3)+(Fnd.Bttn.verticalShift[4])))
COMBINE PICTURES($icons_pic; $icons_pic; Superimposition; $iconNormal_pic; Fnd.Bttn.horizontalShift[1]; Fnd.Bttn.verticalShift[1])
COMBINE PICTURES($icons_pic; $icons_pic; Superimposition; $iconSelected_pic; Fnd.Bttn.horizontalShift[2]; (Fnd.Bttn.buttonHeight*1)+(Fnd.Bttn.verticalShift[2]))
COMBINE PICTURES($icons_pic; $icons_pic; Superimposition; $iconNormal_pic; Fnd.Bttn.horizontalShift[3]; (Fnd.Bttn.buttonHeight*2)+(Fnd.Bttn.verticalShift[3]))
COMBINE PICTURES($icons_pic; $icons_pic; Superimposition; $iconDisabled_pic; Fnd.Bttn.horizontalShift[4]; (Fnd.Bttn.buttonHeight*3)+(Fnd.Bttn.verticalShift[4]))
// Modified: [1] John Craig, 02/07/2014, 13:51:17 Changed | picture operator to COMBINE PICTURES with Superimposition method <--

//Return the 4 icons in one picture

