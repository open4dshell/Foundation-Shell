//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_ConfirmCreateTable --> Boolean

// True when the host has no table of that name and the developer has agreed, through
//   Fnd_Gen_ConfirmHostChanges (asked once per session), to Foundation adding to the host.
//   Never asks, and returns False, when the table exists, when Foundation is not running in a
//   host, in a compiled host, or during a Fnd_Test run.

// Access: Private

// Parameters:
//   $tableName_t : Text : The table name, without brackets

// Returns:
//   $create_b : Boolean : True if the table is missing and the developer has agreed

// Created by Wayne Stewart (Claude) on 2026-11-14
// ----------------------------------------------------

#DECLARE($tableName_t : Text)->$create_b : Boolean

If ((Not(Fnd_Gen_TableExists($tableName_t))) && Fnd_Gen_RunningInHost && (Not(Is compiled mode(*))) && (Not(Fnd_Test_IsRunning)))
	$create_b:=Fnd_Gen_ConfirmHostChanges  // The one answer for the session, shared with the generated methods
End if 
