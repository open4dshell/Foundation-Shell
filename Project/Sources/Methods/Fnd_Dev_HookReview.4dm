//%attributes = {"shared":true,"folder":"Fnd_Dev","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dev_HookReview

// Opens the hook review window, as the installer does after an upgrade, so you can review your
//   hook methods again without restarting. Lists every hook method holding your own code that
//   Foundation would change, except those you chose Keep My Version for in this release.
//   Shows an alert when there is none. Run it interpreted: in a compiled host nothing opens.
// ```
//   Fnd_Dev_HookReview
// ```

// Access: Shared

// Parameters: None

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

If (Fnd_Gen_HookStates.query("offer # :1"; "replace").length=0)
	ALERT("No hook methods need reviewing.")

Else
	Fnd_Gen_HookReview
End if
