//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffLCS ($dataA_ptr : Pointer; $modA_ptr : Pointer; $lowerA_i : Integer; $upperA_i : Integer; $dataB_ptr : Pointer; $modB_ptr : Pointer; $lowerB_i : Integer; $upperB_i : Integer; $down_ptr : Pointer; $up_ptr : Pointer)

// The divide-and-conquer longest common subsequence: marks in the Boolean arrays the lines of
//   each sequence that are not part of it. Recursive; the ranges are [lower; upper).

// Access: Private

// Parameters:
//   $dataA_ptr : Pointer : Longint array of the codes of sequence A
//   $modA_ptr  : Pointer : Boolean array, set True for the lines of A that changed
//   $lowerA_i  : Integer : Lower bound of the range in A
//   $upperA_i  : Integer : Upper bound of the range in A
//   $dataB_ptr : Pointer : Longint array of the codes of sequence B
//   $modB_ptr  : Pointer : Boolean array, set True for the lines of B that changed
//   $lowerB_i  : Integer : Lower bound of the range in B
//   $upperB_i  : Integer : Upper bound of the range in B
//   $down_ptr  : Pointer : Longint work array for the forward search
//   $up_ptr    : Pointer : Longint work array for the reverse search

// Created by Dani Beaubien (and David Dancy)
// Adapted by Wayne Stewart (Claude) on 2026-11-23

// Diff algorithm Copyright (c) 2005-2007 by Matthias Hertel, http://www.mathertel.de/,
//   under the BSD licence in Resources/Third-Party Licences.txt

// ----------------------------------------------------

#DECLARE($dataA_ptr : Pointer; $modA_ptr : Pointer; $lowerA_i : Integer; $upperA_i : Integer; $dataB_ptr : Pointer; $modB_ptr : Pointer; $lowerB_i : Integer; $upperB_i : Integer; $down_ptr : Pointer; $up_ptr : Pointer)

var $continue_b : Boolean
var $x_i; $y_i : Integer
var $x_ptr; $y_ptr : Pointer

// Skip the equal lines at the start
$continue_b:=True
While ($continue_b)
	If (($lowerA_i<$upperA_i) && ($lowerB_i<$upperB_i) && ($dataA_ptr->{$lowerA_i}=$dataB_ptr->{$lowerB_i}))
		$lowerA_i+=1
		$lowerB_i+=1
	Else
		$continue_b:=False
	End if
End while

// Skip the equal lines at the end
$continue_b:=True
While ($continue_b)
	If (($lowerA_i<$upperA_i) && ($lowerB_i<$upperB_i) && ($dataA_ptr->{$upperA_i-1}=$dataB_ptr->{$upperB_i-1}))
		$upperA_i-=1
		$upperB_i-=1
	Else
		$continue_b:=False
	End if
End while

Case of
	: ($lowerA_i=$upperA_i)  // B has more lines than A: they are all changed
		While ($lowerB_i<$upperB_i)
			$modB_ptr->{$lowerB_i}:=True
			$lowerB_i+=1
		End while

	: ($lowerB_i=$upperB_i)  // A has more lines than B: they are all changed
		While ($lowerA_i<$upperA_i)
			$modA_ptr->{$lowerA_i}:=True
			$lowerA_i+=1
		End while

	Else
		// Find the middle snake of an optimal path, then solve each half
		$x_ptr:=->$x_i
		$y_ptr:=->$y_i
		Fnd_Gen_DiffSMS($dataA_ptr; $lowerA_i; $upperA_i; $dataB_ptr; $lowerB_i; $upperB_i; $down_ptr; $up_ptr; $x_ptr; $y_ptr)
		Fnd_Gen_DiffLCS($dataA_ptr; $modA_ptr; $lowerA_i; $x_i; $dataB_ptr; $modB_ptr; $lowerB_i; $y_i; $down_ptr; $up_ptr)
		Fnd_Gen_DiffLCS($dataA_ptr; $modA_ptr; $x_i; $upperA_i; $dataB_ptr; $modB_ptr; $y_i; $upperB_i; $down_ptr; $up_ptr)
End case
