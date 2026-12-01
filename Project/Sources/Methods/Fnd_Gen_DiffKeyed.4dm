//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffKeyed ($keysA_c : Collection; $keysB_c : Collection) --> $hunks_c : Collection

// The diff itself: compares two collections of text keys (exactly, by character codes) and returns
//   hunks {startA; deletedA; startB; insertedB}, 0-based, as Fnd_Gen_DiffLines does.
//   Fnd_Gen_DiffLines passes the lines as their own keys; the merge and the HTML view pass keys
//   derived from the lines.

// Access: Private

// Parameters:
//   $keysA_c : Collection : Keys of the original lines (text)
//   $keysB_c : Collection : Keys of the changed lines (text)

// Returns:
//   $hunks_c : Collection : Hunk objects {startA; deletedA; startB; insertedB}

// Created by Dani Beaubien (and David Dancy)
// Adapted by Wayne Stewart (Claude) on 2026-11-23

// Diff algorithm Copyright (c) 2005-2007 by Matthias Hertel, http://www.mathertel.de/,
//   under the BSD licence in Resources/Third-Party Licences.txt

// ----------------------------------------------------

#DECLARE($keysA_c : Collection; $keysB_c : Collection) -> $hunks_c : Collection

var $buckets_o : Object
var $unique_c : Collection
var $i; $lengthA_i; $lengthB_i; $max_i : Integer
var $dataA_ptr; $dataB_ptr; $modA_ptr; $modB_ptr; $down_ptr; $up_ptr : Pointer

ARRAY LONGINT($dataA_ai; 0)
ARRAY LONGINT($dataB_ai; 0)
ARRAY LONGINT($down_ai; 0)
ARRAY LONGINT($up_ai; 0)
ARRAY BOOLEAN($modA_ab; 0)
ARRAY BOOLEAN($modB_ab; 0)

$hunks_c:=[]
$lengthA_i:=$keysA_c.length
$lengthB_i:=$keysB_c.length

Case of
	: (($lengthA_i=0) && ($lengthB_i=0))
		// nothing to compare

	: ($lengthA_i=0)
		$hunks_c.push({startA: 0; deletedA: 0; startB: 0; insertedB: $lengthB_i})

	: ($lengthB_i=0)
		$hunks_c.push({startA: 0; deletedA: $lengthA_i; startB: 0; insertedB: 0})

	Else
		$buckets_o:={}
		$unique_c:=[]

		// The arrays are used 0-based: element 0 is a valid slot, so an array of n-1 elements holds n lines.
		ARRAY LONGINT($dataA_ai; $lengthA_i-1)
		ARRAY LONGINT($dataB_ai; $lengthB_i-1)
		For ($i; 0; $lengthA_i-1)
			$dataA_ai{$i}:=Fnd_Gen_DiffCode($keysA_c[$i]; $buckets_o; $unique_c)
		End for
		For ($i; 0; $lengthB_i-1)
			$dataB_ai{$i}:=Fnd_Gen_DiffCode($keysB_c[$i]; $buckets_o; $unique_c)
		End for

		ARRAY BOOLEAN($modA_ab; $lengthA_i-1)
		ARRAY BOOLEAN($modB_ab; $lengthB_i-1)
		$max_i:=($lengthA_i+$lengthB_i)+1
		ARRAY LONGINT($down_ai; (2*$max_i)+2)
		ARRAY LONGINT($up_ai; (2*$max_i)+2)

		$dataA_ptr:=->$dataA_ai
		$dataB_ptr:=->$dataB_ai
		$modA_ptr:=->$modA_ab
		$modB_ptr:=->$modB_ab
		$down_ptr:=->$down_ai
		$up_ptr:=->$up_ai

		Fnd_Gen_DiffLCS($dataA_ptr; $modA_ptr; 0; $lengthA_i; $dataB_ptr; $modB_ptr; 0; $lengthB_i; $down_ptr; $up_ptr)
		Fnd_Gen_DiffOptimise($dataA_ptr; $modA_ptr; $lengthA_i)
		Fnd_Gen_DiffOptimise($dataB_ptr; $modB_ptr; $lengthB_i)
		$hunks_c:=Fnd_Gen_DiffList($modA_ptr; $modB_ptr; $lengthA_i; $lengthB_i)

End case
