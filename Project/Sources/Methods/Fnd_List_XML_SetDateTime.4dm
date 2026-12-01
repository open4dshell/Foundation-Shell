//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_XML_SetDateTime (date-time string)

// Updates the Fnd_List.xml file with the last use date for this structure file.

// Access: Private

// Parameters: 
//   $dateTime_t : Text : A date-time string (e.g.: "2007-10-16T17:55:04")

// Returns: Nothing

// Created by Dave Batton on Oct 5, 2007
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dateTime_t : Text)

var $xmlRootRef_t; $dateTimeRef_t : Text


$xmlRootRef_t:=DOM Create XML Ref("last_exit")

$dateTimeRef_t:=DOM Create XML element($xmlRootRef_t; "date_time")
DOM SET XML ELEMENT VALUE($dateTimeRef_t; $dateTime_t)

DOM EXPORT TO FILE($xmlRootRef_t; Fnd_List_XML_FilePath)

DOM CLOSE XML($xmlRootRef_t)