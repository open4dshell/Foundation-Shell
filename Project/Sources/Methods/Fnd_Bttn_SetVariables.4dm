//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_SetVariables

// Updates the toolbar variables depending on the current platform, size, and style settings.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Feb 15, 2004
//   Based on code by Mark Mitchenall.
// Modified by Dave Batton on Jan 9, 2005
//   Changed the possible style names to Auto, Windows, Macintosh, and Small.
// Modified by Dave Batton on Apr 13, 2005
//   Added support for setting the "current" background images.
// Modified by Dave Batton on Nov 18, 2005
//   Added support for the menu indicator graphic.
// [1] Modified by: John Craig (7/03/2009) was mistakenly set to 40 and caused a one pixel line issue
// [2] Added by: John Craig (12/10/09) - to use external image library
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $leftImage_pic; $middleImage_pic; $rightImage_pic; $leftCrntImage_pic; $middleCrntImage_pic; $rightCrntImage_pic : Picture
var $backgroundPictureNamePrefix_t : Text
var $platform_i; $system_i : Integer

Case of 
	: ((Fnd.Bttn.style="Large") & (Fnd.Bttn.platform="Mac"))
		// Overall button settings.
		Fnd.Bttn.buttonHeight:=56  //height of the button
		Fnd.Bttn.minButtonWidth:=0  // The minumum button width.
		Fnd.Bttn.labelPlacement:=At the bottom  // Text label to the right of the icon.
		
		// The icon settings.
		Fnd.Bttn.iconLeftOffset:=0
		Fnd.Bttn.iconTopOffset:=5
		Fnd.Bttn.iconRightOffset:=0
		
		//The text settings.
		Fnd.Bttn.textLeftOffset:=1
		Fnd.Bttn.textRightOffset:=1
		Fnd.Bttn.textTopOffset:=39  // [1] Modified by: John Craig (7/03/2009) was mistakenly set to 40 and caused a one pixel line issue
		Fnd.Bttn.textRightPadding:=1
		Fnd.Bttn.textBottomPadding:=1
		Fnd_Bttn_SetTextProperties("Lucida Grande"; 11; Plain)
		Fnd.Bttn.textDownStyle:=Bold
		
		//Horizontal and vertical shift of the icon and text for each frame.
		Fnd.Bttn.horizontalShift[1]:=0  //Normal
		Fnd.Bttn.verticalShift[1]:=0
		Fnd.Bttn.horizontalShift[2]:=0  //Clicked
		Fnd.Bttn.verticalShift[2]:=0
		Fnd.Bttn.horizontalShift[3]:=0  //MouseOver
		Fnd.Bttn.verticalShift[3]:=0
		Fnd.Bttn.horizontalShift[4]:=0  //Disabled
		Fnd.Bttn.verticalShift[4]:=0
		
		Fnd.Bttn.menuIndicatorHOffset:=2
		Fnd.Bttn.menuIndicatorVOffset:=31
		Fnd.Bttn.menuIndicatorPadding:=0
		
		
	: (((Fnd.Bttn.style="Large") | (Fnd.Bttn.style="Prefs")) & (Fnd.Bttn.platform="Win"))
		// Overall button settings.
		Fnd.Bttn.buttonHeight:=52  //height of the button
		Fnd.Bttn.minButtonWidth:=67  // The minumum button width.
		Fnd.Bttn.labelPlacement:=At the bottom  // Text label to the right of the icon.
		
		// The icon settings.
		Fnd.Bttn.iconLeftOffset:=0
		Fnd.Bttn.iconTopOffset:=5
		Fnd.Bttn.iconRightOffset:=0
		
		//The text settings.
		Fnd.Bttn.textLeftOffset:=10
		Fnd.Bttn.textRightOffset:=10
		Fnd.Bttn.textTopOffset:=35
		Fnd.Bttn.textRightPadding:=1
		Fnd.Bttn.textBottomPadding:=1
		Fnd_Bttn_SetTextProperties("Verdana"; 11; Plain)
		Fnd.Bttn.textDownStyle:=Bold
		
		//Horizontal and vertical shift of the icon and text for each frame.
		Fnd.Bttn.horizontalShift[1]:=0  //Normal
		Fnd.Bttn.verticalShift[1]:=0
		Fnd.Bttn.horizontalShift[2]:=1  //Clicked
		Fnd.Bttn.verticalShift[2]:=0
		Fnd.Bttn.horizontalShift[3]:=0  //MouseOver
		Fnd.Bttn.verticalShift[3]:=0
		Fnd.Bttn.horizontalShift[4]:=0  //Disabled
		Fnd.Bttn.verticalShift[4]:=0
		
		Fnd.Bttn.menuIndicatorHOffset:=7
		Fnd.Bttn.menuIndicatorVOffset:=16
		Fnd.Bttn.menuIndicatorPadding:=0
		
		
	: (Fnd.Bttn.style="Prefs")  // Pretty much the same as Large-Mac.
		// Overall button settings.
		Fnd.Bttn.buttonHeight:=56  //height of the button
		Fnd.Bttn.minButtonWidth:=0  // The minumum button width.
		Fnd.Bttn.labelPlacement:=At the bottom  // Text label to the right of the icon.
		
		// The icon settings.
		Fnd.Bttn.iconLeftOffset:=6
		Fnd.Bttn.iconTopOffset:=5
		Fnd.Bttn.iconRightOffset:=6
		
		//The text settings.
		Fnd.Bttn.textLeftOffset:=6
		Fnd.Bttn.textRightOffset:=6
		Fnd.Bttn.textTopOffset:=40
		Fnd.Bttn.textRightPadding:=1
		Fnd.Bttn.textBottomPadding:=1
		If (Fnd.Bttn.platform="Mac")
			Fnd_Bttn_SetTextProperties("Lucida Grande"; 11; Plain)
		Else 
			Fnd_Bttn_SetTextProperties("Verdana"; 11; Plain)
		End if 
		Fnd.Bttn.textDownStyle:=Bold
		
		//Horizontal and vertical shift of the icon and text for each frame.
		Fnd.Bttn.horizontalShift[1]:=0  //Normal
		Fnd.Bttn.verticalShift[1]:=0
		Fnd.Bttn.horizontalShift[2]:=0  //Clicked
		Fnd.Bttn.verticalShift[2]:=0
		Fnd.Bttn.horizontalShift[3]:=0  //MouseOver
		Fnd.Bttn.verticalShift[3]:=0
		Fnd.Bttn.horizontalShift[4]:=0  //Disabled
		Fnd.Bttn.verticalShift[4]:=0
		
		Fnd.Bttn.menuIndicatorHOffset:=0
		Fnd.Bttn.menuIndicatorVOffset:=0
		Fnd.Bttn.menuIndicatorPadding:=0
		
		
	: (Fnd.Bttn.style="Small@")
		// Overall button settings.
		Fnd.Bttn.labelPlacement:=On the right  // Text label to the right of the icon.
		Fnd.Bttn.buttonHeight:=22  //height of the button
		Fnd.Bttn.minButtonWidth:=23  // The minumum button width.
		
		// The icon settings.
		Fnd.Bttn.iconLeftOffset:=4
		Fnd.Bttn.iconTopOffset:=3
		Fnd.Bttn.iconRightOffset:=4
		
		//Position of the text within the rollover
		Fnd.Bttn.textLeftOffset:=4
		Fnd.Bttn.textRightOffset:=3
		Fnd.Bttn.textTopOffset:=5
		Fnd.Bttn.textRightPadding:=1
		Fnd.Bttn.textBottomPadding:=1
		If (Is Windows)  // Try to stick to a font that will be available on the current platform.
			Fnd_Bttn_SetTextProperties("Verdana"; 11; Plain)
		Else 
			Fnd_Bttn_SetTextProperties("Lucida Grande"; 11; Plain)
		End if 
		Fnd.Bttn.textDownStyle:=Plain
		
		//Adjust the vertical and horizontal shift of the icon and text in each frame of 
		//the button.
		Fnd.Bttn.horizontalShift[1]:=0  //Normal
		Fnd.Bttn.verticalShift[1]:=0
		Fnd.Bttn.horizontalShift[2]:=0  //Clicked
		Fnd.Bttn.verticalShift[2]:=0
		Fnd.Bttn.horizontalShift[3]:=0  //MouseOver
		Fnd.Bttn.verticalShift[3]:=0
		Fnd.Bttn.horizontalShift[4]:=0  //Disabled
		Fnd.Bttn.verticalShift[4]:=0
		
		Fnd.Bttn.menuIndicatorHOffset:=-5
		Fnd.Bttn.menuIndicatorVOffset:=10
		Fnd.Bttn.menuIndicatorPadding:=6
		
		
	Else 
		Fnd_Gen_BugAlert(Current method name; "Unexpected button style name: "+Fnd.Bttn.style)
End case 


// Button background names look like: Fnd_Bttn_Bkgrnd_Mac_Prefs_M ("L"=Left, "M"=Middle, "R"=Right")
// Matching Pref backgrounds, if available, look like: Fnd_Bttn_Bkgrnd_Mac_Prefs_CM ("CL"=Current Left, etc.)
$backgroundPictureNamePrefix_t:="Fnd_Bttn_Bkgrnd_"+Fnd.Bttn.platform+"_"+Fnd.Bttn.style+"_"

//[2] Modified by: John Craig (12/10/09) ->
If (String(Storage.Fnd.Bttn.picturePath)#"")
	READ PICTURE FILE(String(Storage.Fnd.Bttn.picturePath)+$backgroundPictureNamePrefix_t+"L"+".png"; $leftImage_pic)
	READ PICTURE FILE(String(Storage.Fnd.Bttn.picturePath)+$backgroundPictureNamePrefix_t+"M"+".png"; $middleImage_pic)
	READ PICTURE FILE(String(Storage.Fnd.Bttn.picturePath)+$backgroundPictureNamePrefix_t+"R"+".png"; $rightImage_pic)
Else 
	GET PICTURE FROM LIBRARY($backgroundPictureNamePrefix_t+"L"; $leftImage_pic)  // DB050413 - Added it back to these.
	GET PICTURE FROM LIBRARY($backgroundPictureNamePrefix_t+"M"; $middleImage_pic)
	GET PICTURE FROM LIBRARY($backgroundPictureNamePrefix_t+"R"; $rightImage_pic)
End if 
//[2] Modified by: John Craig (12/10/09) <-

If (Fnd.Bttn.style#"Prefs")
	Fnd_Bttn_SetBackgroundPict($leftImage_pic; $middleImage_pic; $rightImage_pic)
	
Else 
	//[2] Modified by: John Craig (12/10/09) ->
	If (String(Storage.Fnd.Bttn.picturePath)#"")
		READ PICTURE FILE(String(Storage.Fnd.Bttn.picturePath)+$backgroundPictureNamePrefix_t+"CL"+".png"; $leftCrntImage_pic)
		READ PICTURE FILE(String(Storage.Fnd.Bttn.picturePath)+$backgroundPictureNamePrefix_t+"CM"+".png"; $middleCrntImage_pic)
		READ PICTURE FILE(String(Storage.Fnd.Bttn.picturePath)+$backgroundPictureNamePrefix_t+"CR"+".png"; $rightCrntImage_pic)
	Else 
		GET PICTURE FROM LIBRARY($backgroundPictureNamePrefix_t+"CL"; $leftCrntImage_pic)  // DB050413 - New stuff.
		GET PICTURE FROM LIBRARY($backgroundPictureNamePrefix_t+"CM"; $middleCrntImage_pic)
		GET PICTURE FROM LIBRARY($backgroundPictureNamePrefix_t+"CR"; $rightCrntImage_pic)
	End if 
	//[2] Modified by: John Craig (12/10/09) <-
	
	Fnd_Bttn_SetBackgroundPict($leftImage_pic; $middleImage_pic; $rightImage_pic; $leftCrntImage_pic; $middleCrntImage_pic; $rightCrntImage_pic)
End if 
