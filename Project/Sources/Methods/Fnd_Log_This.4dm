//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_This (Log Entry; Log Folder Path; Log File)

// Instructs the log writer worker to write the log entry
// Files exceeding the configured maximum size roll over using a local-time
// timestamp, preserving the filename extension, and are compressed as ZIP.
// A filename without an extension receives the run-wide preferred extension.

// Access: Private

// Parameters: 
//   $logEntry_t : Text : The log entry
//   $PathToLogFolder_t : Text : The path to the log folder
//   $inPathToLogFile_t : Text : The path to the log file

// ? I'm confused as why I have both paths? //  NEED TO LOOK AT

// Created by Wayne Stewart (2021-04-15)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-07 - Two rollovers in the same second no longer share an archive name
// ----------------------------------------------------

#DECLARE($logEntry_t : Text; $PathToLogFolder_t : Text; $inPathToLogFile_t : Text)->$written_b : Boolean

var $PathToLogFile_t : Text

var $docRef_h : Time
var $Position_i; $dot_i; $copy_i : Integer
var $ErrorHandler_t; $TimeStamp_t; $LogFileName_t; $extension_t; $archivedfileName_t; $archivedfilePath_t : Text

Fnd_Log_Init

$LogFileName_t:=Fnd_Log_ResolveFileName($inPathToLogFile_t)
$PathToLogFile_t:=$LogFileName_t

$ErrorHandler_t:=Method called on error

Fnd.Log.fileError:=False
ON ERR CALL("Fnd_Log_FileError")
$PathToLogFile_t:=$PathToLogFolder_t+$PathToLogFile_t

$Position_i:=Fnd.Log.paths.indexOf($PathToLogFile_t)  // 0-based, -1 if the file is not open yet
If ($Position_i>=0)
	$docRef_h:=Fnd.Log.docRefs[$Position_i]  // A Time variable, as 4D will not take the collection element itself
	
Else 
	
	If (Test path name($PathToLogFile_t)=Is a document)
		$docRef_h:=Append document($PathToLogFile_t)
	Else 
		If (Test path name($PathToLogFolder_t)#Is a folder)
			CREATE FOLDER($PathToLogFolder_t; *)
		End if 
		File($PathToLogFile_t; fk platform path).create()
		$docRef_h:=Append document($PathToLogFile_t)
		
	End if 
	
	If (Not(Fnd.Log.fileError))
		Fnd.Log.paths.push($PathToLogFile_t)
		Fnd.Log.docRefs.push($docRef_h)
		$Position_i:=Fnd.Log.docRefs.length-1
	End if 
	
End if 

If ((OK=1) && Not(Fnd.Log.fileError))
	SEND PACKET($docRef_h; $logEntry_t)
	$written_b:=Not(Fnd.Log.fileError)
	If (Storage.Fnd.Log.maxLogSize#0)\
		 & (Get document size($PathToLogFile_t)>Storage.Fnd.Log.maxLogSize)
		
		CLOSE DOCUMENT($docRef_h)
		
		$dot_i:=Fnd_Gen_PositionR("."; $LogFileName_t)
		If ($dot_i=0)  // There is no file extension
			$extension_t:=""
			$archivedfileName_t:=$LogFileName_t
		Else 
			$extension_t:="."+Substring($LogFileName_t; $dot_i+1)
			$archivedfileName_t:=Substring($LogFileName_t; 1; $dot_i-1)
		End if 
		
		$TimeStamp_t:=Replace string(Fnd_Date_DateAndTimeToISO(Current date; Current time); ":"; "")
		$TimeStamp_t:=Substring($TimeStamp_t; 1; 19)
		$archivedfileName_t:=$archivedfileName_t+" ("+$TimeStamp_t
		$archivedfilePath_t:=$PathToLogFolder_t+$archivedfileName_t+")"+$extension_t
		
		// A busy log can roll over twice in one second. The name is taken while
		//   either the renamed log or its ZIP is there.
		$copy_i:=1
		While ((Test path name($archivedfilePath_t)=Is a document) | (Test path name($archivedfilePath_t+".zip")=Is a document))
			$copy_i:=$copy_i+1
			$archivedfilePath_t:=$PathToLogFolder_t+$archivedfileName_t+"-"+String($copy_i)+")"+$extension_t
		End while 
		
		MOVE DOCUMENT($PathToLogFile_t; $archivedfilePath_t)  // Rename the current file
		
		File($PathToLogFile_t; fk platform path).create()
		$docRef_h:=Append document($PathToLogFile_t)
		Fnd.Log.docRefs[$Position_i]:=$docRef_h  // Update the collection
		Fnd_File_Compress($archivedfilePath_t)  //  Now compress the old file
		
	End if 
	
End if 


ON ERR CALL($ErrorHandler_t)
