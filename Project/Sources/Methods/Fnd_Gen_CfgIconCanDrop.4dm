//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconCanDrop --> Integer

// What a drop area of the icon converter answers to On Drag Over: 0 to accept the drop when files or
//   folders are being dragged, -1 to refuse it. Call it from an object method's $0 only.

// Access: Private

// Parameters: None

// Returns:
//   $answer_i : Integer : 0 to accept, -1 to refuse

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE()->$answer_i : Integer

If (Get file from pasteboard(1)#"")
	$answer_i:=0
Else 
	$answer_i:=-1
End if 
