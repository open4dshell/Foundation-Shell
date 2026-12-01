//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffCode ($key_t : Text; $buckets_o : Object; $unique_c : Collection) --> $code_i : Integer

// Gives each distinct text a number, so that the diff compares numbers. Two keys have the same
//   number only if they are identical by character codes. 

// $buckets_o and $unique_c are the shared table: 
//   pass the same two, initially {} and [], for every key of both sequences.

// Access: Private

// Parameters:
//   $key_t     : Text       : The key to number
//   $buckets_o : Object     : Table of known keys by hash (updated)
//   $unique_c  : Collection : The distinct keys seen so far, by number (updated)

// Returns:
//   $code_i : Integer : The key's number

// Created by Dani Beaubien (and David Dancy)
// Adapted by Wayne Stewart (Claude) on 2026-11-23

// Diff algorithm Copyright (c) 2005-2007 by Matthias Hertel, http://www.mathertel.de/,
//   under the BSD licence in Resources/Third-Party Licences.txt

// ----------------------------------------------------

#DECLARE($key_t : Text; $buckets_o : Object; $unique_c : Collection)->$code_i : Integer

var $hash_i; $i; $length_i; $slot_i : Integer
var $name_t : Text
var $bucket_c : Collection

$length_i:=Length($key_t)
$hash_i:=0
For ($i; 1; $length_i)
	$hash_i:=(($hash_i*31)+Character code($key_t[[$i]]))%1000003
End for 

$name_t:=String($hash_i)
$bucket_c:=$buckets_o[$name_t]
If ($bucket_c=Null)
	$bucket_c:=[]
	$buckets_o[$name_t]:=$bucket_c
End if 

// The hash only picks the bucket; the keys in it are confirmed by character codes.
$code_i:=-1
$slot_i:=0
While (($code_i<0) && ($slot_i<$bucket_c.length))
	If (Compare strings($unique_c[$bucket_c[$slot_i]]; $key_t; sk char codes)=0)
		$code_i:=$bucket_c[$slot_i]
	End if 
	$slot_i+=1
End while 

If ($code_i<0)
	$code_i:=$unique_c.length
	$unique_c.push($key_t)
	$bucket_c.push($code_i)
End if 
