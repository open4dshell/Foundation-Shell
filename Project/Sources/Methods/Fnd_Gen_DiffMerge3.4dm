//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffMerge3 ($base_c : Collection; $ours_c : Collection; $theirs_c : Collection {; $keys_o : Object}) --> $merge_o : Object

// Three-way merge of text lines. Lines are compared by key: $keys_o.base, .ours and .theirs are
//   collections of text parallel to the three line collections; without $keys_o the lines are
//   their own keys, so a caller can pass normalised lines as keys and still get its own lines back.
//   The output takes ours' lines wherever ours changed or nothing changed, and theirs' lines
//   where only theirs changed. Changes that overlap or touch are a conflict unless both sides
//   made the same change (by key), which is applied once. A conflict is written into the text
//   with markers (<<<<<<< ours, =======, >>>>>>> theirs), as git does.
//   Returns {clean; conflicts; oursHunks; theirsHunks; lines; text; segments}. text is lines
//   joined by carriage returns with a trailing one. Each segment is {kind; lines; removed}:
//     "base"     lines of ours that neither side changed
//     "ours"     only ours changed: its lines; removed is the base lines they replace
//     "theirs"   only theirs changed: its lines; removed is the base lines they replace and
//                oursLines ours' own copy of them
//     "both"     both made the same change: ours' lines; removed is the base lines
//     "conflict" {base; ours; theirs}: the three versions of the lines

// Access: Private

// Parameters:
//   $base_c   : Collection : The common ancestor's lines (text)
//   $ours_c   : Collection : Our lines
//   $theirs_c : Collection : Their lines
//   $keys_o   : Object     : {base; ours; theirs} collections of keys, parallel to the lines (optional)

// Returns:
//   $merge_o : Object : {clean; conflicts; oursHunks; theirsHunks; lines; text; segments}

// Created by Wayne Stewart (Claude) on 2026-11-23
// ----------------------------------------------------

#DECLARE($base_c : Collection; $ours_c : Collection; $theirs_c : Collection; $keys_o : Object) -> $merge_o : Object

var $baseKeys_c; $oursKeys_c; $theirsKeys_c : Collection
var $oursHunks_c; $theirsHunks_c; $items_c; $cluster_c; $oursSide_c; $theirsSide_c; $removed_c : Collection
var $oursKeySide_c; $theirsKeySide_c : Collection
var $h_o; $item_o; $seg_o : Object
var $k_i; $pos_i; $clusterStart_i; $clusterEnd_i; $oursDelta_i; $theirsDelta_i : Integer
var $hasOurs_b; $hasTheirs_b : Boolean

$baseKeys_c:=$base_c
$oursKeys_c:=$ours_c
$theirsKeys_c:=$theirs_c
If ($keys_o#Null)
	If ($keys_o.base#Null)
		$baseKeys_c:=$keys_o.base
	End if
	If ($keys_o.ours#Null)
		$oursKeys_c:=$keys_o.ours
	End if
	If ($keys_o.theirs#Null)
		$theirsKeys_c:=$keys_o.theirs
	End if
End if

$oursHunks_c:=Fnd_Gen_DiffKeyed($baseKeys_c; $oursKeys_c)
$theirsHunks_c:=Fnd_Gen_DiffKeyed($baseKeys_c; $theirsKeys_c)

$merge_o:={clean: True; conflicts: 0; oursHunks: $oursHunks_c.length; theirsHunks: $theirsHunks_c.length; lines: []; text: ""; segments: []}

// Every hunk, tagged with its side and its base range [s; e)
$items_c:=[]
For each ($h_o; $oursHunks_c)
	$items_c.push({side: "ours"; s: $h_o.startA; e: ($h_o.startA+$h_o.deletedA); b: $h_o.startB; n: $h_o.insertedB})
End for each
For each ($h_o; $theirsHunks_c)
	$items_c.push({side: "theirs"; s: $h_o.startA; e: ($h_o.startA+$h_o.deletedA); b: $h_o.startB; n: $h_o.insertedB})
End for each
$items_c:=$items_c.orderBy("s, e")

$pos_i:=0  // next base line not yet written
$oursDelta_i:=0  // ours' lines sit this far from the base's, up to $pos_i
$theirsDelta_i:=0
$k_i:=0
While ($k_i<$items_c.length)

	// Gather the cluster: hunks that overlap or touch
	$clusterStart_i:=$items_c[$k_i].s
	$clusterEnd_i:=$items_c[$k_i].e
	$cluster_c:=[$items_c[$k_i]]
	$k_i+=1
	While (($k_i<$items_c.length) && ($items_c[$k_i].s<=$clusterEnd_i))
		$cluster_c.push($items_c[$k_i])
		If ($items_c[$k_i].e>$clusterEnd_i)
			$clusterEnd_i:=$items_c[$k_i].e
		End if
		$k_i+=1
	End while

	// Base lines before the cluster that neither side changed
	If ($pos_i<$clusterStart_i)
		$merge_o.segments.push({kind: "base"; lines: $ours_c.slice($pos_i+$oursDelta_i; $clusterStart_i+$oursDelta_i); removed: $base_c.slice($pos_i; $clusterStart_i)})
	End if

	$hasOurs_b:=($cluster_c.query("side = :1"; "ours").length>0)
	$hasTheirs_b:=($cluster_c.query("side = :1"; "theirs").length>0)
	$removed_c:=$base_c.slice($clusterStart_i; $clusterEnd_i)
	$oursSide_c:=Fnd_Gen_DiffSide($ours_c; $cluster_c; "ours"; $clusterStart_i; $clusterEnd_i; $oursDelta_i)
	$theirsSide_c:=Fnd_Gen_DiffSide($theirs_c; $cluster_c; "theirs"; $clusterStart_i; $clusterEnd_i; $theirsDelta_i)

	Case of
		: ($hasOurs_b && (Not($hasTheirs_b)))
			$merge_o.segments.push({kind: "ours"; lines: $oursSide_c; removed: $removed_c})

		: ($hasTheirs_b && (Not($hasOurs_b)))
			$merge_o.segments.push({kind: "theirs"; lines: $theirsSide_c; removed: $removed_c; oursLines: $oursSide_c})

		Else
			$oursKeySide_c:=Fnd_Gen_DiffSide($oursKeys_c; $cluster_c; "ours"; $clusterStart_i; $clusterEnd_i; $oursDelta_i)
			$theirsKeySide_c:=Fnd_Gen_DiffSide($theirsKeys_c; $cluster_c; "theirs"; $clusterStart_i; $clusterEnd_i; $theirsDelta_i)
			If (Fnd_Gen_DiffSame($oursKeySide_c; $theirsKeySide_c))
				$merge_o.segments.push({kind: "both"; lines: $oursSide_c; removed: $removed_c})
			Else
				$merge_o.segments.push({kind: "conflict"; base: $removed_c; ours: $oursSide_c; theirs: $theirsSide_c})
				$merge_o.clean:=False
				$merge_o.conflicts+=1
			End if
	End case

	// Each side's offset after the cluster comes from its last hunk in it
	For each ($item_o; $cluster_c)
		If ($item_o.side="ours")
			$oursDelta_i:=($item_o.b+$item_o.n)-$item_o.e
		Else
			$theirsDelta_i:=($item_o.b+$item_o.n)-$item_o.e
		End if
	End for each

	$pos_i:=$clusterEnd_i
End while

// Base lines after the last cluster
If ($pos_i<$base_c.length)
	$merge_o.segments.push({kind: "base"; lines: $ours_c.slice($pos_i+$oursDelta_i; $base_c.length+$oursDelta_i); removed: $base_c.slice($pos_i)})
End if

// Flatten
For each ($seg_o; $merge_o.segments)
	If ($seg_o.kind="conflict")
		$merge_o.lines.push("<<<<<<< ours")
		$merge_o.lines:=$merge_o.lines.concat($seg_o.ours)
		$merge_o.lines.push("=======")
		$merge_o.lines:=$merge_o.lines.concat($seg_o.theirs)
		$merge_o.lines.push(">>>>>>> theirs")
	Else
		$merge_o.lines:=$merge_o.lines.concat($seg_o.lines)
	End if
End for each

If ($merge_o.lines.length>0)
	$merge_o.text:=($merge_o.lines.join(Char(Carriage return))+Char(Carriage return))
End if
