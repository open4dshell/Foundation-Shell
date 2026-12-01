//%attributes = {"invisible":true,"folder":"Fnd_File","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_File_Compress (Path to file/folder {; Delete Source })

// Creates a zip archive of a file or folder passed to it
// It does this in another thread so as not to
// slow down execution of main thread

// A document is archived beside itself keeping its extension, so
// "report.txt" becomes "report.txt.zip". A folder drops its trailing separator,
// so "payload/" becomes "payload.zip"; a package keeps its extension the way a
// document does, so "bundle.app" becomes "bundle.app.zip".

// Pass a path, or an object carrying the options a bare path cannot:
// ```
//   Fnd_File_Compress({sourceDocument: $path_t; deleteSource: True; synchronous: True})
// ```
// synchronous runs the work in the calling process instead of handing it to the
// "$zip worker" process, and is available only through the object form.
// deleteSource defaults to True for a path and to False for an object.

// Access: Private

// Parameters:
//   $inPath_t : Variant : Path to the file or folder, or an options object
//   $inDelete_b : Boolean : Delete source document (optional - default is to delete)

// Created by Wayne Stewart (2021-08-08)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inPath_t : Variant; $inDelete_b : Boolean)


var $Path_t; $archivePath_t; $desiredProcessName_t : Text
var $Source_o; $results_o; $destination_o : Object
var $delete_b; $synchronous_b : Boolean
var $pathType_i; $valueType_i; $Parameters_i : Integer

// Check the parameters
$Parameters_i:=Count parameters

If ($Parameters_i=0)
	CALL WORKER(1; "Fnd_Gen_BugAlert"; "Fnd_File_Compress"; "Method called without parameters")
	
Else 
	$valueType_i:=Value type($inPath_t)
	
	Case of 
		: ($valueType_i=Is object)
			If ($inPath_t.sourceDocument=Null)
				CALL WORKER(1; "Fnd_Gen_BugAlert"; "Fnd_File_Compress"; "No Source Document")  // Run in application process to prevent interrupting execution
			Else 
				$Path_t:=$inPath_t.sourceDocument
				$delete_b:=Choose(($inPath_t.deleteSource=Null); False; $inPath_t.deleteSource)
				$synchronous_b:=Choose(($inPath_t.synchronous=Null); False; $inPath_t.synchronous)
			End if 
			
		: ($valueType_i=Is text)
			$Path_t:=$inPath_t
			If ($Parameters_i>1)
				$delete_b:=$inDelete_b
			Else 
				$delete_b:=True
			End if 
	End case 
	
End if 

If ($synchronous_b)
	$DesiredProcessName_t:=Current process name
Else 
	$DesiredProcessName_t:="$zip worker"
End if 

If (Length($Path_t)>0)  // Only continue if we have a path
	If (Current process name#$DesiredProcessName_t)  // Move to a new worker
		If ($valueType_i=Is text)
			CALL WORKER($DesiredProcessName_t; "Fnd_File_Compress"; $Path_t; $delete_b)
		Else 
			CALL WORKER($DesiredProcessName_t; "Fnd_File_Compress"; $inPath_t)
		End if 
	Else 
		
		$pathType_i:=Test path name($Path_t)
		
		Case of 
			: ($pathType_i=Is a document)
				$Source_o:=File($path_t; fk platform path)
				$ArchivePath_t:=$Path_t+".zip"
				
			: ($pathType_i=Is a folder)
				$Source_o:=Folder($path_t; fk platform path)
				
				// Only the separator comes off, and only when it is there. The
				//   old line took the last character unconditionally, and was
				//   reached for no folder at all: the isPackage test above it
				//   read Folder($Path_t) with no fk platform path, which is Null
				//   for the platform path in hand, and Not(Null.isPackage) is
				//   False. So every folder fell through to ZIP Create archive
				//   with the destination still empty. FND-29.
				$ArchivePath_t:=$Path_t
				
				If (Substring($ArchivePath_t; Length($ArchivePath_t))=Folder separator)
					$ArchivePath_t:=Substring($ArchivePath_t; 1; Length($ArchivePath_t)-1)
				End if 
				
				$ArchivePath_t:=$ArchivePath_t+".zip"
				
			Else 
				CALL WORKER(1; "Fnd_Gen_BugAlert"; "Fnd_File_Compress"; "Incorrect file path\r"+$Path_t)
				
		End case 
		
		If ($Source_o#Null)
			
			$destination_o:=File($ArchivePath_t; fk platform path)
			$results_o:=ZIP Create archive($Source_o; $destination_o)
			
			If ($results_o.success) & ($delete_b)  // Get rid of source document?
				If ($pathType_i=Is a document)
					DELETE DOCUMENT($Path_t)
				Else 
					DELETE FOLDER($Path_t; Delete with contents)
				End if 
			End if 
			
			// Do we want to kill worker? I'm not sure
			//TimetoDie
		End if 
		
		
	End if 
	
End if 
