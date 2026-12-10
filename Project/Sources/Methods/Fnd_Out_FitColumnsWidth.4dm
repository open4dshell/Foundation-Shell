//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_FitColumnsWidth ($inCell_i : Integer; $inHeader_i : Integer; $inCap_i : Integer) --> $width_i : Integer
// The width Fnd_Out_FitColumns gives a column: room for its widest cell and
//   for its title with a sort arrow, at least 24 pixels and at most the cap.
// Access: Private
// Parameters:
//   $inCell_i : Integer : The best width of the widest cell measured, in pixels
//   $inHeader_i : Integer : The best width of the column's header, in pixels
//   $inCap_i : Integer : The widest the column may be, in pixels; 0 for no cap
// Returns:
//   $width_i : Integer : The width to set, in pixels
// Created by Wayne Stewart on 2026-12-10
// ----------------------------------------------------

#DECLARE($inCell_i : Integer; $inHeader_i : Integer; $inCap_i : Integer)->$width_i : Integer

var $header_i : Integer

$width_i:=$inCell_i+8  // The cell's own margins
$header_i:=$inHeader_i+16  // Room for the sort arrow
If ($header_i>$width_i)
	$width_i:=$header_i
End if 
If ($width_i<24)
	$width_i:=24
End if 
If (($inCap_i>0) & ($width_i>$inCap_i))
	$width_i:=$inCap_i
End if 
