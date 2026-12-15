//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_FitColumns ({$inPages_i : Integer})

// Sets each column of the Select list to the width its contents need, from its header
//   and the rows of the first few screens, as Fnd_Out_FitColumns does for a list
//   window: the list scrolls a page at a time while it measures, then returns to where
//   it was. A column is never narrower than its title nor wider than 250 pixels;
//   picture columns keep their width; the last column fills the list as usual.
//   Cmd-Option-R in the Select dialog calls it, and the widths are then remembered for
//   that chooser, in place of any the user set by hand. It finishes in later steps, so the
//   widths are not all set on return. Called when the Select dialog is not the form
//   in front of the process, it does nothing.

// Access: Shared

// Parameters:
//   $inPages_i : Integer : How many screens of rows to measure (optional, default 3)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($inPages_i : Integer)

var $state_o : Object
var $pages_i; $topRow_i; $leftColumn_i : Integer

Fnd_Slct_Init

$pages_i:=3
If (Count parameters>=1)
	If ($inPages_i>0)
		$pages_i:=$inPages_i
	End if
End if

If (OBJECT Get type(*; "Fnd_Slct_List")#Object type unknown)  // Only in the Select form
	OBJECT GET SCROLL POSITION(*; "Fnd_Slct_List"; $topRow_i; $leftColumn_i)
	$state_o:=New object(\
		"pages"; $pages_i; \
		"page"; 0; \
		"topRow"; Choose($topRow_i>0; $topRow_i; 1); \
		"cells"; New object; \
		"headers"; New object)
	Fnd_Slct_FitColumnsStep($state_o)
End if
