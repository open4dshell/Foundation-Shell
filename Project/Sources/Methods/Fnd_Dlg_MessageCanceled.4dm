//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_MessageCanceled

// Returns True if the user clicked the Cancel button.

// Access: Shared

// Parameters: None

// Returns: 
//   $wasCanceled_b : Boolean : True if the user clicked Cancel

// Created by Dave Batton on Jul 26, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE()->$wasCanceled_b : Boolean

Fnd_Dlg_Init

$wasCanceled_b:=Storage.Fnd.Dlg.ProgAborted_b
