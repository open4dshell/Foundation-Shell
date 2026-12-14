//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_HideControls ({$hide_b : Boolean}) --> $hidden_b : Boolean

// Sets, and returns, whether the developer controls of the Select dialog are hidden.
//   The dialog has none now (the old column-width copy button went with the arrays), so
//   the setting is kept only so existing callers still work. Default True.

// Access: Shared

// Parameters:
//   $hide_b : Boolean : True to hide the developer controls (optional)

// Returns:
//   $hidden_b : Boolean : The current setting

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($hide_b : Boolean)->$hidden_b : Boolean

Fnd_Slct_Init

If (Count parameters>=1)
	Fnd.Slct.hideControls:=$hide_b
End if

$hidden_b:=Bool(Fnd.Slct.hideControls)
