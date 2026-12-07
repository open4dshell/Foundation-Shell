//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_SilentError

// A method with no code. Foundation's single no-op, for the two places one is
//   wanted: swallowing an error, and satisfying a parameter that demands a
//   method name but has nothing to do.

// As an error handler, install it with ON ERR CALL around a call that is
//   expected to fail and whose failure is not interesting, then restore the
//   previous handler immediately:

// ```
//   $oldHandler_t:=Method called on error
//   ON ERR CALL("Fnd_Gen_SilentError")
//   ...the call that may fail...
//   ON ERR CALL($oldHandler_t)
// ```

// Leaving it installed suppresses every subsequent error in the process,
//   including the ones that matter, so the restore is not optional.

// As a close box method, pass its name to Open window when the close is handled
//   in the form method:

// ```
//   $windowRef_i:=Open window($l; $t; $r; $b; $type_i; $title_t; "Fnd_Gen_SilentError")
// ```

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (2019-10-30)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------