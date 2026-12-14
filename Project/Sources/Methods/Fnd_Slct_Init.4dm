//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Init

// Prepares the Fnd_Slct module for this process. Every Fnd_Slct method calls it first.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

If (Fnd.Slct=Null)
	Fnd.Slct:=New object
	Fnd.Slct.fields:=New object  // Field pointers to show, by table number as text. See Fnd_Slct_SetFields
	Fnd.Slct.icon:="Fnd_Dlg_OSX_NoteIcon"
	Fnd.Slct.text1:=""
	Fnd.Slct.text2:=""
	Fnd.Slct.hideControls:=True
	Fnd.Slct.geometry:=Null  // The window's last position, or the one the host asked for
End if
