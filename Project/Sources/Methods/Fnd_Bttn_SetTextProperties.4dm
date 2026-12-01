//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Bttn_SetTextProperties (font name; font size; font style)


// Sets the text properties for the button labels.


// Access: Shared


// Parameters: 

//   $fontName_t : Text : The font name

//   $fontSize_i : Longint : The font size

//   $fontStyle_i : Longint : The font style (use 4D constants)


// Returns: Nothing


// Created by Mark Mitchenall on 12/5/02

//   Original Method Name: rollover_SetTextProperties

//   Part of the toolbar_Component, ©2001 mitchenall.com

//   Used with permission.

// Modified by Dave Batton on Feb 20, 2004

//   Updated specifically for use by the Foundation Shell.

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($fontName_t : Text; $fontSize_i : Integer; $fontStyle_i : Integer)

Fnd_Bttn_Init

Fnd.Bttn.fontName:=$fontName_t
Fnd.Bttn.fontSize:=$fontSize_i
Fnd.Bttn.fontStyle:=$fontStyle_i
