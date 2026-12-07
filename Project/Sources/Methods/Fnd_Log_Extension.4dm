//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_Extension {($inExtension_t : Text)} --> Text

// Gets or sets the preferred log extension for this application run.
// Call from On Startup with "log" or ".log"; the initial default is ".txt".
// Changes affect new filenames and default-log selections. The calling process
// follows the new default if it was using the old default filename. Existing
// named logs and filenames selected by other processes keep their extensions.
// Explicit filename extensions override this preference. Nothing is saved to disk.
// Case, Unicode, internal spaces and dots are preserved. Rejects ASCII 0-31,
// <>:"/\|?*, and a trailing dot or space. Invalid input leaves the setting unchanged.
// Full filename and path-length limits still depend on the target filesystem.

// Access: Shared

// Parameters:
//   $inExtension_t : Text : Extension with an optional leading dot; empty resets to .txt (optional)

// Returns:
//   $extension_t : Text : Current preferred extension, including the leading dot

// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($inExtension_t : Text)->$extension_t : Text

var $candidate_t; $oldDefault_t; $newDefault_t; $character_t; $forbidden_t : Text
var $valid_b : Boolean
var $i : Integer

Fnd_Log_Init

If (Count parameters=1)
	$candidate_t:=$inExtension_t
	If ($candidate_t="")
		$candidate_t:="txt"
	Else
		If (Substring($candidate_t; 1; 1)=".")
			$candidate_t:=Substring($candidate_t; 2)
		End if
	End if
	$valid_b:=(Length($candidate_t)>0)
	$forbidden_t:="<>:/|?*"+Char(34)+Char(92)
	For ($i; 1; Length($candidate_t))
		$character_t:=Substring($candidate_t; $i; 1)
		If ((Character code($character_t)<32) || (Position($character_t; $forbidden_t; *)>0))
			$valid_b:=False
		End if
	End for
	If ($valid_b)
		$character_t:=Substring($candidate_t; Length($candidate_t); 1)
		$valid_b:=($character_t#".") && ($character_t#" ")
	End if
	If ($valid_b)
		$newDefault_t:=Fnd_Gen_GetDatabaseInfo("DatabaseName")+" log."+$candidate_t
		Use (Storage.Fnd.Log)
			$oldDefault_t:=Storage.Fnd.Log.defaultLog
			Storage.Fnd.Log.extension:="."+$candidate_t
			Storage.Fnd.Log.defaultLog:=$newDefault_t
		End use
		If (Fnd.Log.file=$oldDefault_t)
			Fnd.Log.file:=$newDefault_t
		End if
	End if
End if

$extension_t:=Storage.Fnd.Log.extension
