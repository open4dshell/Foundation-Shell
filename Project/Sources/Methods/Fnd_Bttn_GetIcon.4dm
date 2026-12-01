//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_GetIcon (name{; state}) --> Picture

// This method just wraps the GET PICTURE FROM LIBRARY command, but if  
//   you wanted to store your pictures in resources or some other way, you  
//   could modify this command for getting the pictures.

// Access: Private

// Parameters: 
//   $inIconName_t : Text : The picture name
//   $inState_t : Text : The icon state: "selected" or "disabled" (optional)

// Returns: 
//   $theIcon_pic : Picture : The picture

// Created by Mark Mitchenall on 20/9/01
//   Original Method Name: rollover_GetIcon
//   Part of the toolbar_Component, ©2001 mitchenall.com
//   Used with permission.
// Modified by Dave Batton on Feb 20, 2004
//   Updated specifically for use by the Foundation Shell.
// Modified by Dave Batton on Jan 8, 2005
//   Added the second parameter to specify the icon state to return.
// [1] Added by: John Craig (12/10/09) - to use external image library
// [2] Modified by: John Craig (12/10/09) - replaced local variable with process variable
// [3] Modified by Wayne Stewart, 2016-11-24 - Looks in alternative location for icons before default loaction
// [4] Modified by Wayne Stewart, 2018-04-16 - Checks if file is present etc
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inIconName_t : Text; $inState_t : Text)->$theIcon_pic : Picture

var $iconName_t : Text

$iconName_t:=$inIconName_t

Fnd_Bttn_Init

Case of 
	: (Count parameters=1)
		$iconName_t:=$iconName_t+"_a"
	: ($inState_t="selected")
		$iconName_t:=$iconName_t+"_b"
	: ($inState_t="disabled")
		$iconName_t:=$iconName_t+"_c"
	Else 
		$iconName_t:=$iconName_t+"_a"
End case 

Case of 
	: (Test path name(String(Storage.Fnd.Bttn.altPicturePath)+$iconName_t+".png")=Is a document)  // [3],[4]
		READ PICTURE FILE(String(Storage.Fnd.Bttn.altPicturePath)+$iconName_t+".png"; $theIcon_pic)
		
	: (Test path name(String(Storage.Fnd.Bttn.picturePath)+$iconName_t+".png")=Is a document)  // [1],[4]
		READ PICTURE FILE(String(Storage.Fnd.Bttn.picturePath)+$iconName_t+".png"; $theIcon_pic)
		
	Else 
		GET PICTURE FROM LIBRARY($iconName_t; $theIcon_pic)  // [2]
		
End case 

If (Picture size($theIcon_pic)=0)  // [2]
	Fnd_Gen_RequiredHostMethod("Fnd_Host_GetPictureFromLibrary")
	
	// See if the icon exists in the host database's picture library.
	If (Fnd_Gen_RunningInHost)  // was If (Structure file(*)="@Fnd_Bttn.4DB") - Modified by: Walt Nelson (2/19/10)
		// Guy Algot, 02/22/09, 21:45:40
		// updated this so it looks in the component picture lib
		If (String(Storage.Fnd.Bttn.picturePath)#"")  // [1]
			READ PICTURE FILE(String(Storage.Fnd.Bttn.picturePath)+$iconName_t; $theIcon_pic)  // [1]
		Else 
			GET PICTURE FROM LIBRARY($iconName_t; $theIcon_pic)  // [2]
			
		End if 
		
	Else 
		EXECUTE METHOD("Fnd_Host_GetPictureFromLibrary"; *; $iconName_t; ->$theIcon_pic)  // [2]
	End if 
	
	If (Picture size($theIcon_pic)=0)
		If ($iconName_t#"_a")
			$iconName_t:=Change string($iconName_t; "a"; Length($iconName_t))  // Change the "_b" or "_c" to "_a".
			If (String(Storage.Fnd.Bttn.picturePath)#"")  // [1]
				READ PICTURE FILE(String(Storage.Fnd.Bttn.picturePath)+$iconName_t; $theIcon_pic)  // [1]
			Else 
				GET PICTURE FROM LIBRARY($iconName_t; $theIcon_pic)  // [2]
				
			End if 
			
			
			If (Picture size($theIcon_pic)=0)
				// See if the icon exists in the host database's picture library.
				If (String(Storage.Fnd.Bttn.picturePath)#"")  // [1]
					READ PICTURE FILE(String(Storage.Fnd.Bttn.picturePath)+$iconName_t; $theIcon_pic)  // [1]
				Else 
					GET PICTURE FROM LIBRARY($iconName_t; $theIcon_pic)  // [2]
				End if 
			End if 
		End if 
	End if 
End if 

// The icon is in $theIcon_pic.