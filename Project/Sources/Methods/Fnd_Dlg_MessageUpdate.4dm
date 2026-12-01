//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_MessageUpdate (number)

// Updates the message dialog's progress indicator.

// Access: Shared

// Parameters: 
//   $current_i : Longint : The next number in the sequence.

// Returns: Nothing

// Created by Dave Batton on Jul 25, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($current_i : Integer)

var $numerator_i; $denominator_i : Integer
var $percent_r : Real


Fnd_Dlg_Init

If ((Storage.Fnd.Dlg.ProgTo_i#0) | (Storage.Fnd.Dlg.ProgFrom_i#0))
	$numerator_i:=$current_i-Storage.Fnd.Dlg.ProgFrom_i
	$denominator_i:=Storage.Fnd.Dlg.ProgTo_i-Storage.Fnd.Dlg.ProgFrom_i
	$percent_r:=Storage.Fnd.Dlg.ProgPercent_r
	If ($denominator_i#0)  // A safety feature, so we don't divide by zero.
		$percent_r:=$numerator_i/$denominator_i
	End if 
	
	// If we're counting backwards, make the indicator go backwards.
	If (Storage.Fnd.Dlg.ProgTo_i<Storage.Fnd.Dlg.ProgFrom_i)
		$percent_r:=1-$percent_r
	End if 
	
	Use (Storage.Fnd.Dlg)
		Storage.Fnd.Dlg.ProgPercent_r:=$percent_r
	End use 
	
	POST OUTSIDE CALL(Process number(Storage.Fnd.Dlg.MessageProcessName_t))
	IDLE  // Give the indicator an opportunity to update.
End if 