//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Art","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Art_VersionHistory ({$inVersionHistory_t : Text}) --> $versionHistory_t : Text

// Allows the developer to supply a version history or release notes for the
// About box. The About tab shows it below the copyright line; with none set,
// nothing is shown.

// Access: Shared

// Parameters:
//   $inVersionHistory_t : Text : The release notes, may contain style tags (optional)

// Returns:
//   $versionHistory_t : Text : The current release notes

// Created by Wayne Stewart on 2026-10-27
// ----------------------------------------------------

#DECLARE($inVersionHistory_t : Text)->$versionHistory_t : Text

Fnd_Art_Init

If (Count parameters=1)
	Use (Storage.Fnd.Art)
		Storage.Fnd.Art.versionHistory:=$inVersionHistory_t
	End use
End if

$versionHistory_t:=Storage.Fnd.Art.versionHistory
