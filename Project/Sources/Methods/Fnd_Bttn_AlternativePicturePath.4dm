//%attributes = {"invisible":true,"shared":true,"preemptive":"incapable","folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_AlternativePicturePath {(Path)} --> Text

// Foundation normally creates buttons based on icons in the 
//  Fnd_Bttn_Pictures folder within the component resource folder.
//  This allows the developer to specify an alternative location
//  for example in the host resource folder.
//  Foundation will first of all check this location first 
//  and then the  Fnd_Bttn_Pictures folder in component resoure folder

// Access: Shared

// Parameters: 
//   $inPath_t : Text : The Path (optional)

// Returns: 
//   $bttnAlternativePicturePath_t : Text : The path

// Created by Wayne Stewart (2016-11-23)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inPath_t : Text)->$bttnAlternativePicturePath_t : Text

Fnd_Bttn_Init

If (Count parameters=1)
	Use (Storage.Fnd.Bttn)
		Storage.Fnd.Bttn.altPicturePath:=$inPath_t
	End use 
End if 

$bttnAlternativePicturePath_t:=String(Storage.Fnd.Bttn.altPicturePath)
