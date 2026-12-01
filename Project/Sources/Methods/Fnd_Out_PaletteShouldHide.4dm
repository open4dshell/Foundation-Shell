//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_PaletteShouldHide ($front_i : Integer; $own_i : Integer) --> $hide_b : Boolean

// Should the View Options palette be hidden because the frontmost window is not a list?
//   False when the palette is not open, when the front window is a registered list window,
//   when it is the palette itself, or when it is $own_i - the window of the calling process,
//   which may be mid-close and already deregistered.

// Access: Private

// Parameters:
//   $front_i : Integer : The frontmost window's reference number
//   $own_i : Integer : The calling process's own list window, or 0

// Returns:
//   $hide_b : Boolean : True when the palette should be hidden

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE($front_i : Integer; $own_i : Integer)->$hide_b : Boolean

$hide_b:=(Storage.Fnd.Out.paletteWindow#0) && (Storage.Fnd.Out.listWindows.indexOf($front_i)<0) && ($front_i#$own_i) && ($front_i#Storage.Fnd.Out.paletteWindow)
