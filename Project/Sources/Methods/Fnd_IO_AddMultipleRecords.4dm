//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_AddMultipleRecords (enable?) --> Boolean

// Allows the developer to get and set the value of the Fnd_IO_AddMultipleRecords_b variable.

// Access: Shared

// Parameters: 
//   $inEnable_b : Boolean : The new value of the setting to enable adding multiple records (optional)

// Returns: 
//   $multipleRecordsAllowed_b : Boolean : The current setting of the variable to indicate if the feature is enabled

// Created by Dave Batton on Jan 25, 2005
// Modified by Gary Boudreaux on Dec 21, 2008
//   Enhanced parameter descriptions in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inEnable_b : Boolean)->$multipleRecordsAllowed_b : Boolean

Fnd_IO_Init

If (Count parameters>=1)
	Fnd.IO.AddMultipleRecords_b:=$inEnable_b
End if 

$multipleRecordsAllowed_b:=Fnd.IO.AddMultipleRecords_b
