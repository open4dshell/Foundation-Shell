//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffOptimise ($data_ptr : Pointer; $mod_ptr : Pointer; $length_i : Integer)

// Shifts each run of changed lines to the end when its first line equals the line that follows
//   the run, so that the changes read better (the appended line is the one marked, not the
//   starting line).

// Access: Private

// Parameters:
//   $data_ptr : Pointer : Longint array of the codes of the sequence
//   $mod_ptr  : Pointer : Boolean array of changed lines (updated)
//   $length_i : Integer : Number of lines in the sequence

// Created by Dani Beaubien (and David Dancy)
// Adapted by Wayne Stewart (Claude) on 2026-11-23

// Diff algorithm Copyright (c) 2005-2007 by Matthias Hertel, http://www.mathertel.de/,
//   under the BSD licence in Resources/Third-Party Licences.txt

// ----------------------------------------------------

#DECLARE($data_ptr : Pointer; $mod_ptr : Pointer; $length_i : Integer)

var $start_i; $end_i : Integer

$start_i:=0
While ($start_i<$length_i)

	While (($start_i<$length_i) && (Not($mod_ptr->{$start_i})))
		$start_i+=1
	End while

	$end_i:=$start_i
	While (($end_i<$length_i) && ($mod_ptr->{$end_i}))
		$end_i+=1
	End while

	If (($end_i<$length_i) && ($data_ptr->{$start_i}=$data_ptr->{$end_i}))
		$mod_ptr->{$start_i}:=False
		$mod_ptr->{$end_i}:=True
	Else
		$start_i:=$end_i
	End if
End while
