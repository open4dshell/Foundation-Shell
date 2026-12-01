//%attributes = {"shared":true,"folder":"Fnd_Dev","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dev_SanityCheck --> Object

// Sweeps your forms for what the compiler cannot see, and returns what it found: each form
//   against 4D's forms schema, the events each form and object enables against the events
//   its methods test, and, in table forms, what stops working when the form opens with
//   DIALOG. Reads the sources on disk, so run it interpreted. Nothing is shown on screen.
// ```
//   $result_o:=Fnd_Dev_SanityCheck
//   // $result_o.counts.error, .warning, .note; $result_o.findings[0].message
// ```
// The compile-check watcher runs the same sweep on {"action": "sanity"}.

// Access: Shared

// Parameters: None

// Returns:
//   $result_o : Object : findings (collection of {check; severity ("error", "warning" or
//      "note"); where; message}), counts ({error; warning; note}), checks (names run),
//      forms, methods (numbers read) and ms (time taken)

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE()->$result_o : Object

$result_o:=Fnd_FCS_SanityCheck
