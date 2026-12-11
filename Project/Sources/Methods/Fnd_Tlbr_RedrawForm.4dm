//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_RedrawForm

// Redraws the toolbar of the form it runs in, if the form has one. Sent to each window
//   by Fnd_Tlbr_RedrawAll.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

If (OBJECT Get type(*; "Fnd_Tlbr_PictureButton1_i")#Object type unknown)
	Fnd_Tlbr_Init
	Fnd.Tlbr.ButtonsAreValid_b:=False
	Fnd.Tlbr.BackgroundIsValid_b:=False
	Fnd_Tlbr_Redraw
End if 
