//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_UpdateButtons

// Enables Choose, and the Return key that stands for it, only while a row is
//   highlighted. Runs in the Select form.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

var $enabled_b : Boolean

$enabled_b:=(Form.currentItem#Null)

OBJECT SET ENABLED(*; "Fnd_Slct_ChooseButton_i"; $enabled_b)
OBJECT SET ENABLED(*; "Fnd_Slct_TrapReturn_i"; $enabled_b)
