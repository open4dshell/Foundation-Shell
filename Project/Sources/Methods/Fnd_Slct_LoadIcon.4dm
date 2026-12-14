//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_LoadIcon ($name_t : Text) --> $icon_pic : Picture

// The picture for an icon name from Fnd_Slct_Icon: a file path, one of Foundation's
//   button pictures, a picture in the component's or the host's library. Returns an
//   empty picture when none is found.

// Access: Private

// Parameters:
//   $name_t : Text : The icon name or path

// Returns:
//   $icon_pic : Picture : The picture

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($name_t : Text)->$icon_pic : Picture

var $posixAsSystem_t : Text

Fnd_Bttn_Init  // Sets the folders the button pictures are read from

$posixAsSystem_t:=""
If (Position("/"; $name_t)=1)  // An absolute POSIX path
	$posixAsSystem_t:=Convert path POSIX to system($name_t)
End if

Case of
	: ((Position(Folder separator; $name_t)>0) && (Test path name($name_t)=Is a document))
		READ PICTURE FILE($name_t; $icon_pic)

	: (($posixAsSystem_t#"") && (Test path name($posixAsSystem_t)=Is a document))
		READ PICTURE FILE($posixAsSystem_t; $icon_pic)

	: (Test path name(String(Storage.Fnd.Bttn.altPicturePath)+$name_t+".png")=Is a document)
		READ PICTURE FILE(String(Storage.Fnd.Bttn.altPicturePath)+$name_t+".png"; $icon_pic)

	: (Test path name(String(Storage.Fnd.Bttn.picturePath)+$name_t+".png")=Is a document)
		READ PICTURE FILE(String(Storage.Fnd.Bttn.picturePath)+$name_t+".png"; $icon_pic)

	Else
		GET PICTURE FROM LIBRARY($name_t; $icon_pic)
End case

If (Picture size($icon_pic)=0)  // The host's own library
	If (Fnd_Gen_RunningInHost)
		EXECUTE METHOD("Fnd_Host_GetPictureFromLibrary"; *; $name_t; ->$icon_pic)
	End if
End if
