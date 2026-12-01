//%attributes = {"invisible":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_LoadIcon

// Loads the picture named by Fnd.Dlg.IconPictureName_t into Fnd.Dlg.IconPicture.
// The name is a full file path (system or POSIX form), the name of a PNG in the alternative picture
//   folder (Fnd_Bttn_AlternativePicturePath) or the Fnd_Bttn picture folder, in that
//   order, or the name of a picture in the picture library (the host's library as
//   a last resort).

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-01
// Adapted from the On Load code of the Fnd_Dlg_OSX_Dialog form method.
// ----------------------------------------------------

var $icon_pic : Picture
var $posixAsSystem_t : Text

Fnd_Bttn_Init  // [2] John Craig (12/10/09) - to use external image library

$posixAsSystem_t:=""
If (Position("/"; Fnd.Dlg.IconPictureName_t)=1)  // An absolute POSIX path
	$posixAsSystem_t:=Convert path POSIX to system(Fnd.Dlg.IconPictureName_t)
End if

Case of
	: (Position(Folder separator; Fnd.Dlg.IconPictureName_t)>0)\
		 && (Test path name(Fnd.Dlg.IconPictureName_t)=Is a document)  // They have provided a full path
		READ PICTURE FILE(Fnd.Dlg.IconPictureName_t; $icon_pic)

	: ($posixAsSystem_t#"") && (Test path name($posixAsSystem_t)=Is a document)  // A full path in POSIX form
		READ PICTURE FILE($posixAsSystem_t; $icon_pic)

	: (Test path name(String(Storage.Fnd.Bttn.altPicturePath)+Fnd.Dlg.IconPictureName_t+".png")=Is a document)
		READ PICTURE FILE(String(Storage.Fnd.Bttn.altPicturePath)+Fnd.Dlg.IconPictureName_t+".png"; $icon_pic)
		
	: (Test path name(String(Storage.Fnd.Bttn.picturePath)+Fnd.Dlg.IconPictureName_t+".png")=Is a document)  // [2]
		READ PICTURE FILE(String(Storage.Fnd.Bttn.picturePath)+Fnd.Dlg.IconPictureName_t+".png"; $icon_pic)  // [2]
		
	Else 
		GET PICTURE FROM LIBRARY(Fnd.Dlg.IconPictureName_t; $icon_pic)
		
End case 

If (Picture size($icon_pic)=0)  // [1] John Craig (7/2/09) Check if the picture is in the host database's library.
	If (Fnd_Gen_RunningInHost)  // was If (Structure file(*)#"Foundation_@")
		EXECUTE METHOD("Fnd_Host_GetPictureFromLibrary"; *; Fnd.Dlg.IconPictureName_t; ->$icon_pic)  // [1]
	End if 
End if 

Fnd.Dlg.IconPicture:=$icon_pic
