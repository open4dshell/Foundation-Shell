//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffSMS ($dataA_ptr : Pointer; $lowerA_i : Integer; $upperA_i : Integer; $dataB_ptr : Pointer; $lowerB_i : Integer; $upperB_i : Integer; $down_ptr : Pointer; $up_ptr : Pointer; $x_ptr : Pointer; $y_ptr : Pointer)

// Finds the shortest middle snake of the box A[lowerA; upperA) by B[lowerB; upperB) and returns
//   its end point in $x_ptr and $y_ptr.

// Access: Private

// Parameters:
//   $dataA_ptr : Pointer : Longint array of the codes of sequence A
//   $lowerA_i  : Integer : Lower bound of the range in A
//   $upperA_i  : Integer : Upper bound of the range in A
//   $dataB_ptr : Pointer : Longint array of the codes of sequence B
//   $lowerB_i  : Integer : Lower bound of the range in B
//   $upperB_i  : Integer : Upper bound of the range in B
//   $down_ptr  : Pointer : Longint work array for the forward search
//   $up_ptr    : Pointer : Longint work array for the reverse search
//   $x_ptr     : Pointer : Longint, set to x of the middle snake
//   $y_ptr     : Pointer : Longint, set to y of the middle snake

// Created by Dani Beaubien (and David Dancy)
// Adapted by Wayne Stewart (Claude) on 2026-11-23

// Diff algorithm Copyright (c) 2005-2007 by Matthias Hertel, http://www.mathertel.de/,
//   under the BSD licence in Resources/Third-Party Licences.txt

// ----------------------------------------------------

#DECLARE($dataA_ptr : Pointer; $lowerA_i : Integer; $upperA_i : Integer; $dataB_ptr : Pointer; $lowerB_i : Integer; $upperB_i : Integer; $down_ptr : Pointer; $up_ptr : Pointer; $x_ptr : Pointer; $y_ptr : Pointer)

var $max_i; $downK_i; $upK_i; $delta_i; $downOffset_i; $upOffset_i; $maxD_i : Integer
var $d_i; $k_i; $x_i; $y_i : Integer
var $oddDelta_b; $continue_b; $overlap_b : Boolean

$max_i:=((Size of array($dataA_ptr->)+1)+(Size of array($dataB_ptr->)+1))+1

$downK_i:=$lowerA_i-$lowerB_i  // the k-line to start the forward search
$upK_i:=$upperA_i-$upperB_i  // the k-line to start the reverse search

$delta_i:=($upperA_i-$lowerA_i)-($upperB_i-$lowerB_i)
$oddDelta_b:=(($delta_i%2)#0)

// The vectors in the publication take negative indexes; these are 0-based with an offset.
$downOffset_i:=$max_i-$downK_i
$upOffset_i:=$max_i-$upK_i

$maxD_i:=((($upperA_i-$lowerA_i)+($upperB_i-$lowerB_i))\2)+1

$down_ptr->{($downOffset_i+$downK_i)+1}:=$lowerA_i
$up_ptr->{($upOffset_i+$upK_i)-1}:=$upperA_i

$overlap_b:=False

For ($d_i; 0; $maxD_i)

	If (Not($overlap_b))

		// Extend the forward path
		For ($k_i; $downK_i-$d_i; $downK_i+$d_i; 2)

			// find the only or better starting point
			If ($k_i=($downK_i-$d_i))
				$x_i:=$down_ptr->{($downOffset_i+$k_i)+1}  // step down
			Else
				$x_i:=$down_ptr->{($downOffset_i+$k_i)-1}+1  // step right
				If (($k_i<($downK_i+$d_i)) && ($down_ptr->{($downOffset_i+$k_i)+1}>=$x_i))
					$x_i:=$down_ptr->{($downOffset_i+$k_i)+1}  // step down instead
				End if
			End if

			$y_i:=$x_i-$k_i

			// find the end of the furthest reaching forward D-path in diagonal k
			$continue_b:=True
			While ($continue_b)
				If (($x_i<$upperA_i) && ($y_i<$upperB_i) && ($dataA_ptr->{$x_i}=$dataB_ptr->{$y_i}))
					$x_i+=1
					$y_i+=1
				Else
					$continue_b:=False
				End if
			End while

			$down_ptr->{$downOffset_i+$k_i}:=$x_i

			// overlap?
			If ($oddDelta_b && (($upK_i-$d_i)<$k_i) && ($k_i<($upK_i+$d_i)))
				If ($up_ptr->{$upOffset_i+$k_i}<=$down_ptr->{$downOffset_i+$k_i})
					$x_ptr->:=$down_ptr->{$downOffset_i+$k_i}
					$y_ptr->:=$down_ptr->{$downOffset_i+$k_i}-$k_i
					$overlap_b:=True
				End if
			End if

			If ($overlap_b)
				$k_i:=$downK_i+$d_i  // leave the loop
			End if
		End for
	End if

	If (Not($overlap_b))

		// Extend the reverse path
		For ($k_i; $upK_i-$d_i; $upK_i+$d_i; 2)

			// find the only or better starting point
			If ($k_i=($upK_i+$d_i))
				$x_i:=$up_ptr->{($upOffset_i+$k_i)-1}  // step up
			Else
				$x_i:=$up_ptr->{($upOffset_i+$k_i)+1}-1  // step left
				If (($k_i>($upK_i-$d_i)) && ($up_ptr->{($upOffset_i+$k_i)-1}<$x_i))
					$x_i:=$up_ptr->{($upOffset_i+$k_i)-1}  // step up instead
				End if
			End if

			$y_i:=$x_i-$k_i

			$continue_b:=True
			While ($continue_b)
				If (($x_i>$lowerA_i) && ($y_i>$lowerB_i) && ($dataA_ptr->{$x_i-1}=$dataB_ptr->{$y_i-1}))
					$x_i-=1
					$y_i-=1
				Else
					$continue_b:=False
				End if
			End while

			$up_ptr->{$upOffset_i+$k_i}:=$x_i

			// overlap?
			If ((Not($oddDelta_b)) && (($downK_i-$d_i)<=$k_i) && ($k_i<=($downK_i+$d_i)))
				If ($up_ptr->{$upOffset_i+$k_i}<=$down_ptr->{$downOffset_i+$k_i})
					$x_ptr->:=$down_ptr->{$downOffset_i+$k_i}
					$y_ptr->:=$down_ptr->{$downOffset_i+$k_i}-$k_i
					$overlap_b:=True
				End if
			End if

			If ($overlap_b)
				$k_i:=$upK_i+$d_i  // leave the loop
			End if
		End for
	End if

	If ($overlap_b)
		$d_i:=$maxD_i  // leave the loop
	End if
End for
