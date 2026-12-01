//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_SuggestRestart

// Offers a restart after the constants file has been rebuilt.

// Call through CALL WORKER, so a startup rebuild is not held up by the dialog.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart on 2026-08-14
// ----------------------------------------------------

var $message_t : Text

$message_t:="The constants file has just been updated. You should restart now to see the constants."

CONFIRM($message_t; "Restart Later"; "Restart Now")

If (OK=0)  // The second button
	RESTART 4D

End if
