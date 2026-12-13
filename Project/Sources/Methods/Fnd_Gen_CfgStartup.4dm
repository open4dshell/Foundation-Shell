//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgStartup --> Object

// Creates the host's On Startup and On Exit database methods, each only when the host still has
//   none: a single line calling Fnd_Shell_OnStartup or Fnd_Shell_OnExit. Existence is read from the
//   host's project files and a database method the host already has is never read or changed.
//   Each is confirmed by its file existing afterwards. Call it in an interpreted project host,
//   after the developer has agreed.

// Access: Private

// Parameters: None

// Returns:
//   $result_o : Object : created (Collection of "On Startup" and "On Exit" now made) and failed (Collection of those that could not be)

// Created by Wayne Stewart (Claude) on 2026-12-12, from Fnd_Gen_InstallerRun
// ----------------------------------------------------

#DECLARE()->$result_o : Object

var $oldHandler_t : Text
var $startup_file; $exit_file : 4D.File

$result_o:=New object("created"; New collection; "failed"; New collection)

$startup_file:=Folder(Get 4D folder(Database folder; *); fk platform path).file("Project/Sources/DatabaseMethods/onStartup.4dm")
$exit_file:=Folder(Get 4D folder(Database folder; *); fk platform path).file("Project/Sources/DatabaseMethods/onExit.4dm")

If (Not($startup_file.exists))
	$oldHandler_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	METHOD SET CODE(METHOD Get path(Path database method; "onStartup"; *); "Fnd_Shell_OnStartup"; *)
	ON ERR CALL($oldHandler_t)

	If ($startup_file.exists)
		$result_o.created.push("On Startup")
	Else
		$result_o.failed.push("On Startup")
	End if
End if

If (Not($exit_file.exists))
	$oldHandler_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	METHOD SET CODE(METHOD Get path(Path database method; "onExit"; *); "Fnd_Shell_OnExit"; *)
	ON ERR CALL($oldHandler_t)

	If ($exit_file.exists)
		$result_o.created.push("On Exit")
	Else
		$result_o.failed.push("On Exit")
	End if
End if
