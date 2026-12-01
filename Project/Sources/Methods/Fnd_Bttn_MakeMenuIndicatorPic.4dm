//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_MakeMenuIndicatorPic --> Picture

// Creates a picture of the specified label.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 16, 2005
// Modified: [1] John Craig, 02/07/2014, 13:53:11 Changed | picture operator to COMBINE PICTURES with Superimposition method
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE()->$indicator_pic : Picture

var $menuDisabled_pic; $menuEnabled_pic : Picture
var $cacheName_t; $ImageName_t; $Path_t : Text

//Check to see if the image is the in cache.
$cacheName_t:=Fnd_Bttn_GetPictureName("menuIndicator"; Fnd.Bttn.style; Fnd.Bttn.platform)
$indicator_pic:=Fnd_Bttn_Cache_Image_Get($cacheName_t)

If (Picture size($indicator_pic)=0)
	// Mod by Wayne Stewart, 2016-11-24
	//  Now retrieve images from the resources folder
	$Path_t:=Get 4D folder(Current resources folder)+"Fnd_Bttn_Pictures"+Folder separator
	
	$ImageName_t:="Fnd_Bttn_Menu_"+Fnd.Bttn.platform+"_Enabled.png"
	READ PICTURE FILE($Path_t+$ImageName_t; $menuEnabled_pic)
	
	$ImageName_t:="Fnd_Bttn_Menu_"+Fnd.Bttn.platform+"_Disabled.png"
	READ PICTURE FILE($Path_t+$ImageName_t; $menuDisabled_pic)
	
	COMBINE PICTURES($indicator_pic; $indicator_pic; Superimposition; $menuEnabled_pic; Fnd.Bttn.horizontalShift[1]; Fnd.Bttn.verticalShift[1])
	COMBINE PICTURES($indicator_pic; $indicator_pic; Superimposition; $menuEnabled_pic; Fnd.Bttn.horizontalShift[2]; (Fnd.Bttn.buttonHeight*1)+(Fnd.Bttn.verticalShift[2]))
	COMBINE PICTURES($indicator_pic; $indicator_pic; Superimposition; $menuEnabled_pic; Fnd.Bttn.horizontalShift[3]; (Fnd.Bttn.buttonHeight*2)+(Fnd.Bttn.verticalShift[3]))
	COMBINE PICTURES($indicator_pic; $indicator_pic; Superimposition; $menuDisabled_pic; Fnd.Bttn.horizontalShift[4]; (Fnd.Bttn.buttonHeight*3)+(Fnd.Bttn.verticalShift[4]))
	// Modified: [1] John Craig, 02/07/2014, 13:53:11 Changed | picture operator to COMBINE PICTURES with Superimposition method <--
	
	// Add the new image to the cache.
	Fnd_Bttn_Cache_Image_Add($cacheName_t; $indicator_pic)
End if 
