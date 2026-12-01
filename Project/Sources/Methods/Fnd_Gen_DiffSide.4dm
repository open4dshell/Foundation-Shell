//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffSide ($src_c : Collection; $items_c : Collection; $side_t : Text; $from_i : Integer; $to_i : Integer; $delta_i : Integer) --> $lines_c : Collection

// For the merge: rebuilds base lines [from; to) as one side has them, taking the side's own lines.
//   $items_c holds the hunks of the cluster ({side; s; e; b; n}: base range [s; e) replaced by n
//   lines of the side from b); only those of $side_t count. $delta_i is how far the side's lines
//   are shifted from the base's before the first of them.

// Access: Private

// Parameters:
//   $src_c   : Collection : The side's lines (or keys)
//   $items_c : Collection : The hunks of the cluster, by base start
//   $side_t  : Text       : "ours" or "theirs"
//   $from_i  : Integer    : First base line of the range (0-based)
//   $to_i    : Integer    : Base line after the range
//   $delta_i : Integer    : The side's offset from the base at $from_i

// Returns:
//   $lines_c : Collection : The side's lines for the range

// Created by Wayne Stewart (Claude) on 2026-11-23
// ----------------------------------------------------

#DECLARE($src_c : Collection; $items_c : Collection; $side_t : Text; $from_i : Integer; $to_i : Integer; $delta_i : Integer) -> $lines_c : Collection

var $item_o : Object
var $pos_i; $delta_i2 : Integer

$lines_c:=[]
$pos_i:=$from_i
$delta_i2:=$delta_i

For each ($item_o; $items_c)
	If ($item_o.side=$side_t)
		$lines_c:=$lines_c.concat($src_c.slice($pos_i+$delta_i2; $item_o.s+$delta_i2))
		$lines_c:=$lines_c.concat($src_c.slice($item_o.b; $item_o.b+$item_o.n))
		$pos_i:=$item_o.e
		$delta_i2:=($item_o.b+$item_o.n)-$item_o.e
	End if
End for each

$lines_c:=$lines_c.concat($src_c.slice($pos_i+$delta_i2; $to_i+$delta_i2))
