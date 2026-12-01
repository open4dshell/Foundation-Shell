//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_OnStartup

// Called when the database is launched to determine if the lists in the structure file
//   neeed to be updated from the lists in the data file.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Oct 11, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $structLastExit_t; $dataLastExit_t : Text
var $dataclass_o; $entity_o : Object
var $blob_x : Blob

Fnd_List_Init

$dataclass_o:=Fnd_List_Dataclass
If ((Application type#4D Remote mode) & ($dataclass_o#Null))  // Run this with standalone and 4D Server.
	// Get the last exit information from the Fnd_List.xml file in the preferences folder.
	$structLastExit_t:=Fnd_List_XML_GetDateTime

	// Get the matching entry from the data file.
	$dataLastExit_t:=""
	$entity_o:=$dataclass_o.query("List_Name = :1"; Storage.Fnd.List.infoName).first()
	If ($entity_o#Null)
		$blob_x:=$entity_o.List_Blob
		$dataLastExit_t:=BLOB to text($blob_x; Mac text without length)
	End if 

	// If the date-time stamp from the data and structure file don't match, we need to
	//   update the lists in the structure using the lists in the data file.
	If ($structLastExit_t#$dataLastExit_t)
		Fnd_List_UpdateStructureLists
	End if 

	// The date-time stamp in the structure and data file will be updated when the
	//   On Quit database method runs.
End if 
