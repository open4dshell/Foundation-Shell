//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_SanityRun ($requestedAt_t : Text; $requestBody_t : Text)

// Runs Fnd_FCS_SanityCheck on the host and writes its result to <Resources>/schedulerResult.json.
//   Spawned by Fnd_FCS_SchedStart on a request whose action is "sanity"; not called directly.
//   A 4D error during the run is listed in the result's errors, never shown.

// Access: Private

// Parameters:
//   $requestedAt_t : Text : Timestamp stamped by the watcher when it took the request
//   $requestBody_t : Text : The request JSON, as read by the watcher

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($requestedAt_t : Text; $requestBody_t : Text)

var $oldHandler_t; $key_t : Text
var $summary_o; $result_o : Object

If (Storage.sched#Null)
	Use (Storage.sched)
		Storage.sched.sanityErrors:=New shared collection
	End use
End if

// A whole run guarded, not one statement: an error dialog here would block the watcher for
//   good, and nobody is at the screen to dismiss it. Fnd_FCS_SanityOnErr records each error.
$result_o:=Null
$oldHandler_t:=Method called on error
ON ERR CALL("Fnd_FCS_SanityOnErr")
$result_o:=Fnd_FCS_SanityCheck
ON ERR CALL($oldHandler_t)

$summary_o:=Fnd_FCS_RequestEcho($requestBody_t; $requestedAt_t)
$summary_o.project:=File(Convert path system to POSIX(Structure file(*))).name  // The host's, when run from one
$summary_o.action:="sanity"

If ($result_o#Null)
	For each ($key_t; $result_o)
		$summary_o[$key_t]:=$result_o[$key_t]
	End for each
End if

$summary_o.errors:=New collection
If (Storage.sched#Null)
	If (Storage.sched.sanityErrors#Null)
		$summary_o.errors:=Storage.sched.sanityErrors.copy()
	End if
	Use (Storage.sched)
		OB REMOVE(Storage.sched; "sanityErrors")
	End use
End if

$summary_o.success:=(($result_o#Null) && ($summary_o.errors.length=0))
$summary_o.completedAt:=Fnd_Date_LocalTimestamp

TEXT TO DOCUMENT(Get 4D folder(Current resources folder; *)+"schedulerResult.json"; JSON Stringify($summary_o))
