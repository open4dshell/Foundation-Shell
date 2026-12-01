//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_ConfirmHostChanges --> Boolean

// True when Foundation may add to the host: its generated methods (Fnd_Hook_, Fnd_Host_,
//   Compiler_Fnd_HookAndHost), the tables its modules use (Fnd_Pref, Fnd_List, Fnd_SqNo) and the
//   forms its windows are built on (never replacing one already there).
//   The developer is asked once per session, the first time something needs adding, through the
//   installer dialog (Fnd_Gen_InstallerRun), which on Install adds everything missing at once; the
//   one answer covers everything for the session. Always False in a compiled host. Always True,
//   without asking, during a Fnd_Test run. Call it only after Fnd_Gen_Init has run.

// Access: Private

// Parameters: None

// Returns:
//   $allowed_b : Boolean : True if Foundation may add its methods, tables and forms to the host

// Created by Wayne Stewart (Claude) on 2026-11-14
// ----------------------------------------------------

#DECLARE()->$allowed_b : Boolean

Case of
	: (Fnd_Test_IsRunning)  // Never a dialog under the test runner
		$allowed_b:=True

	: (Is compiled mode(*))  // Nothing can be written, and an end user is never asked

	: (Storage.Fnd.Gen.hostChangesAllowed#Null)  // Already answered this session
		$allowed_b:=Bool(Storage.Fnd.Gen.hostChangesAllowed)

	Else
		$allowed_b:=Fnd_Gen_InstallerRun  // The installer dialog; Install adds everything missing at once

		// The lock is not held across the dialog; two processes arriving together may both ask.
		Use (Storage.Fnd.Gen)
			Storage.Fnd.Gen.hostChangesAllowed:=$allowed_b
		End use
End case
