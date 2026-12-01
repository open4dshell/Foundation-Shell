//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Dlg_SetText (text 1{; text 2})


// Sets the message texts for the upcoming alert.


// Access: Shared

// Parameters: 

//   $text1_t : Text : The primary alert text

//   $inText2_t : Text : The smaller alert text (optional)


// Returns: Nothing


// Created by Dave Batton on Jul 4, 2003

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($text1_t : Text; $inText2_t : Text)

Fnd_Dlg_Init

Fnd.Dlg.Text1_t:=$text1_t

If (Count parameters>=2)
	Fnd.Dlg.Text2_t:=$inText2_t
Else 
	Fnd.Dlg.Text2_t:=""
End if 
