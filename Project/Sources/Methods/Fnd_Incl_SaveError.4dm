//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_SaveError

// The error handler Fnd_Incl_SaveEntity installs around a row's save or delete. Keeps the
//   error stack in Fnd.Incl.saveErrors, read here because Last errors is only reliable
//   inside the handler; read after it, it can return an older error. Nothing is shown.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

Fnd.Incl.saveErrors:=Last errors
If (Fnd.Incl.saveErrors=Null)
	Fnd.Incl.saveErrors:=New collection(New object("errCode"; Error; "message"; "Error "+String(Error)))
End if
