//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_ResolveFileName ($fileName_t : Text) --> Text

// Ensures a log filename has an extension. Explicit extensions are preserved;
// otherwise the run-wide preference is appended. Empty names use the default log.
// Surrounding whitespace and trailing dots are removed before resolving the name.

// Access: Private

// Parameters:
//   $fileName_t : Text : Filename without a folder path

// Returns:
//   $resolved_t : Text : Filename with an extension

// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($fileName_t : Text)->$resolved_t : Text

var $dot_i : Integer

Fnd_Log_Init
$resolved_t:=Fnd_Text_Trim($fileName_t)
While ((Length($resolved_t)>0) && (Substring($resolved_t; Length($resolved_t); 1)="."))
	$resolved_t:=Substring($resolved_t; 1; Length($resolved_t)-1)
End while
If ($resolved_t="")
	$resolved_t:=Storage.Fnd.Log.defaultLog
Else
	$dot_i:=Fnd_Gen_PositionR("."; $resolved_t)
	If ($dot_i<=1)
		$resolved_t:=$resolved_t+Storage.Fnd.Log.extension
	End if
End if
