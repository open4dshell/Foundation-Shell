//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_FitColumns ({$inPages_i : Integer})
// Sets each visible column of the front Fnd_Out list to the width its contents
//   need, from its header and the rows of the first few screens: the list
//   scrolls a page at a time while it measures, then returns to where it was.
//   A column is never narrower than its title nor wider than two-fifths of the
//   list; picture columns keep their width. The last column fills the window
//   as usual, and the widths are saved with the list like a dragged width.
// Called from the list window's own form, it starts at once; from anywhere else
//   in the list's process (a menu, the host) it posts itself to that window.
//   It finishes in later steps, so the widths are not all set on return.
// Access: Shared
// Parameters:
//   $inPages_i : Integer : How many screens of rows to measure (optional, default 3)
// Returns: Nothing
// Created by Wayne Stewart on 2026-12-10
// ----------------------------------------------------

#DECLARE($inPages_i : Integer)

var $state_o : Object
var $pages_i; $topRow_i; $leftColumn_i : Integer

Fnd_Out_Init

$pages_i:=3
If (Count parameters>=1)
	If ($inPages_i>0)
		$pages_i:=$inPages_i
	End if 
End if 

If (OBJECT Get type(*; "Fnd_Out_ListBox")=Object type unknown)  // Not the list's form: post it there
	If (Num(Fnd.out.windowReference)#0)
		CALL FORM(Fnd.out.windowReference; "Fnd_Out_FitColumns"; $pages_i)
	End if 
Else 
	If (Bool(Form.columnsReady))  // Not before Fnd_Out_FormMethod's (0-On Load) has set the widths
		OBJECT GET SCROLL POSITION(*; "Fnd_Out_ListBox"; $topRow_i; $leftColumn_i)
		$state_o:=New object(\
			"pages"; $pages_i; \
			"page"; 0; \
			"topRow"; Choose($topRow_i>0; $topRow_i; 1); \
			"cells"; New object; \
			"headers"; New object)
		Fnd_Out_FitColumnsStep($state_o)
	End if 
End if 
