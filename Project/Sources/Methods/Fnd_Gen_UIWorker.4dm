//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_UIWorker --> $worker_v : Variant

// Returns the identifier of the UI worker every Foundation UI message is
//   dispatched to — the host's "UI Process" hook value when one exists,
//   otherwise "$Fnd_UI". Pass the result straight to CALL WORKER.

// Access: Shared

// Parameters: None

// Returns:
//   $worker_v : Variant : The UI worker's process name (Text) or process number (Integer)

// Created by Wayne Stewart (Claude) on 2026-08-21
// ----------------------------------------------------

#DECLARE()->$worker_v : Variant

// A scalar on Storage.Fnd.Gen, the flat key-value store Fnd_Gen_SetDatabaseInfo
//   already uses, rather than a nested shared object. Nesting one shared object
//   inside another is what raised -10724 in the store this replaces.
If (Storage.Fnd.Gen.bugAlertWorker#Null)
	$worker_v:=Storage.Fnd.Gen.bugAlertWorker

Else
	// Cache is seeded by Fnd_Gen_Init from the host's "UI Process" hook;
	//   before init has run, the default name serves.
	$worker_v:="$Fnd_UI"

End if
