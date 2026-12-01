//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_UpdateNoticeDue ($record_o : Object; $version_t : Text) --> Boolean

// Tells whether the start-up notice about a new Foundation release is due. It is due when the
//   version is not empty and the host has no record (Null), or the record has not turned the
//   notice off (notice not False) and the version it last saw differs from this one. Versions are
//   compared character by character, so 6.0.0-beta.4 and 6.0.0-BETA.4 differ. Reads nothing and
//   shows nothing.

// Access: Private

// Parameters:
//   $record_o  : Object : The host's record (lastSeenVersion, notice), or Null if it has none
//   $version_t : Text   : This Foundation's release version (Fnd_Info("version"))

// Returns:
//   $due_b : Boolean : True if the notice should be shown

// Created by Wayne Stewart (Claude) on 2026-11-20
// ----------------------------------------------------

#DECLARE($record_o : Object; $version_t : Text)->$due_b : Boolean

If ($version_t#"")
	If ($record_o=Null)
		$due_b:=True

	Else
		// A record without "notice" has not opted out, so Bool() would be wrong here
		$due_b:=Not((Value type($record_o.notice)=Is boolean) && ($record_o.notice=False))
		$due_b:=($due_b && (Compare strings(String($record_o.lastSeenVersion); $version_t; sk char codes)#0))
	End if
End if
