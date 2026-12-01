//%attributes = {"lang":"en","folder":"Fnd_FCS"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_ResizeDesignWindows

// Hosts call this through Fnd_Dev_ResizeDesignWindows.

// Resizes any open Method or Form windows. Used to resize the windows
//   while developing.
// To use this method, just open the windows you want resized and
//   then switch to the User environment and select this method from
//   the Execute dialog.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jan 28, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $winRef_i; $element_i; $leftOffset_i; $topOffest_i; $width_i; $height_i : Integer
var $title_t : Text

$leftOffset_i:=100
$topOffest_i:=100+Fnd_Wnd_ToolbarHeight  // Allow for toolbar if open
$width_i:=800
$height_i:=600


ARRAY LONGINT($windowRefs_ai; 0)

$winRef_i:=Frontmost window

While ($winRef_i>0)
	$title_t:=Get window title($winRef_i)
	If (($title_t="Structure for @") | ($title_t="Explorer") | ($title_t="Method:@") | ($title_t="Form Method:@") | ($title_t="Form:@") | ($title_t="Object Method:@"))
		$element_i:=Size of array($windowRefs_ai)+1
		INSERT IN ARRAY($windowRefs_ai; $element_i)
		$windowRefs_ai{$element_i}:=$winRef_i
	End if 
	$winRef_i:=Next window($winRef_i)
End while 


For ($element_i; 1; Size of array($windowRefs_ai))
	SET WINDOW RECT($leftOffset_i; $topOffest_i; $leftOffset_i+$width_i; $topOffest_i+$height_i; $windowRefs_ai{$element_i})
End for 