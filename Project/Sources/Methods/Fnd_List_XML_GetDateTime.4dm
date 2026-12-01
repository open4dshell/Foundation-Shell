//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_XML_GetDateTime --> Text

// Returns the date-time value stored in the Fnd_List.xml file.

// Access: Private

// Parameters: None

// Returns: 
//   $dateTime_t : Text : The date-time value

// Created by Dave Batton on Oct 5, 2007
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$dateTime_t : Text

var $productName_t; $Path_t : Text
var $xmlRootRef_t; $dateTimeRef_t : Text

$dateTime_t:=""  // Default return value.


// Modified by: Wayne Stewart (Sep 24, 2009)
//  Checked for the existence of the Fnd_List.xml document prior to reading it
$Path_t:=Fnd_List_XML_FilePath

If (Test path name($Path_t)=Is a document)
	$xmlRootRef_t:=DOM Parse XML source($Path_t)
	$dateTimeRef_t:=DOM Find XML element($xmlRootRef_t; "last_exit/date_time")
	
	If (OK=1)  // A match was found.
		DOM GET XML ELEMENT VALUE($dateTimeRef_t; $dateTime_t)
	End if 
	
End if 
