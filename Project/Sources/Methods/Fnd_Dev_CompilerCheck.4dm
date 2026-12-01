//%attributes = {"shared":true,"folder":"Fnd_Dev","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dev_CompilerCheck ({$projectPath_t : Text})

// Runs a syntax check of your project (Compile project with no targets) and
//   reports the result: a summary goes to the pasteboard and an alert shows it.
//   Holding Option (Alt on Windows) while the check finishes puts the concise
//   rather than the indented JSON on the pasteboard.

// Files edited outside the 4D IDE are picked up first, so the check sees
//   the current source.

// Given the path of another project's .4DProject file, checks that project instead, on
//   this 4D's version, with 4D's own components (4D Progress and the rest) loaded for it.

// Interpreted mode only.

// Access: Shared

// Parameters:
//   $projectPath_t : Text : Platform path of another project's .4DProject file (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-25
// ----------------------------------------------------

#DECLARE($projectPath_t : Text)

If ($projectPath_t="")
	Fnd_FCS_CompilerCheck
Else
	Fnd_FCS_CompilerCheck(False; Fnd_Date_LocalTimestamp; ""; $projectPath_t)
End if
