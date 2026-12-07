//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_BugAlert2 (title; description{; options})

// Reports a code bug without blocking the caller. Kept as a name only:
//   Fnd_Gen_BugAlert now does this, and this passes straight through to it.

// Prefer Fnd_Gen_BugAlert in new code. This one exists so that the call sites
//   migrated to it between 2026-05-09 and 2026-08-14 keep working, and so that
//   a host calling it is unaffected.

// Access: Shared

// Parameters:
//   $title_t : Text : Short title, usually Current method name
//   $description_t : Text : Shown in the alert and logged
//   $options_o : Object : { columns : Collection } extra detail, logged only (optional)

// Returns: Nothing

// Created by Wayne Stewart (2026-05-09)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($title_t : Text; $description_t : Text; $options_o : Object)

If (Count parameters>=3)
	Fnd_Gen_BugAlert($title_t; $description_t; $options_o)
	
Else 
	Fnd_Gen_BugAlert($title_t; $description_t)
	
End if 
