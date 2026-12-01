//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffList ($modA_ptr : Pointer; $modB_ptr : Pointer; $lengthA_i : Integer; $lengthB_i : Integer) --> $hunks_c : Collection

// Scans the changed-line flags of the two sequences and returns the edit script in forward order
//   as hunks {startA; deletedA; startB; insertedB}, 0-based ("CreateDiffs" in Hertel's code).

// Access: Private

// Parameters:
//   $modA_ptr  : Pointer : Boolean array of changed lines of A
//   $modB_ptr  : Pointer : Boolean array of changed lines of B
//   $lengthA_i : Integer : Number of lines in A
//   $lengthB_i : Integer : Number of lines in B

// Returns:
//   $hunks_c : Collection : Hunk objects {startA; deletedA; startB; insertedB}

// Created by Dani Beaubien (and David Dancy)
// Adapted by Wayne Stewart (Claude) on 2026-11-23

// Diff algorithm Copyright (c) 2005-2007 by Matthias Hertel, http://www.mathertel.de/,
//   under the BSD licence in Resources/Third-Party Licences.txt

// ----------------------------------------------------

#DECLARE($modA_ptr : Pointer; $modB_ptr : Pointer; $lengthA_i : Integer; $lengthB_i : Integer) -> $hunks_c : Collection

var $lineA_i; $lineB_i; $startA_i; $startB_i : Integer
var $equal_b : Boolean

$hunks_c:=[]
$lineA_i:=0
$lineB_i:=0

While (($lineA_i<$lengthA_i) || ($lineB_i<$lengthB_i))
	$equal_b:=False

	If (($lineA_i<$lengthA_i) && ($lineB_i<$lengthB_i))
		If ((Not($modA_ptr->{$lineA_i})) && (Not($modB_ptr->{$lineB_i})))
			// the lines are equal
			$lineA_i+=1
			$lineB_i+=1
			$equal_b:=True
		End if
	End if

	If (Not($equal_b))
		// deleted and/or inserted lines
		$startA_i:=$lineA_i
		$startB_i:=$lineB_i

		While (($lineA_i<$lengthA_i) && (($lineB_i>=$lengthB_i) || ($modA_ptr->{$lineA_i})))
			$lineA_i+=1
		End while

		While (($lineB_i<$lengthB_i) && (($lineA_i>=$lengthA_i) || ($modB_ptr->{$lineB_i})))
			$lineB_i+=1
		End while

		If (($startA_i<$lineA_i) || ($startB_i<$lineB_i))
			$hunks_c.push({startA: $startA_i; deletedA: ($lineA_i-$startA_i); startB: $startB_i; insertedB: ($lineB_i-$startB_i)})
		End if
	End if
End while
