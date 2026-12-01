//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Gen_Diff

// Tests the diff engine: Fnd_Gen_DiffLines (hunks), Fnd_Gen_DiffMerge3 (three-way merge, with
//   and without keys), Fnd_Gen_DiffHtml and Fnd_Gen_DiffMergeHtml (escaping and structure).

// Access: Private

// Created by Wayne Stewart (Claude) on 2026-11-23
// ----------------------------------------------------

var $hunks_c; $lines_c : Collection
var $merge_o : Object
var $html_t; $expected_t; $cr_t : Text

$cr_t:=Char(Carriage return)

//MARK:- identical inputs

$hunks_c:=Fnd_Gen_DiffLines(["a"; "b"; "c"]; ["a"; "b"; "c"])
Fnd_Test_Assert($hunks_c.length=0; "identical inputs should give no hunks but give "+String($hunks_c.length))

$hunks_c:=Fnd_Gen_DiffLines([]; [])
Fnd_Test_Assert($hunks_c.length=0; "two empty inputs should give no hunks but give "+String($hunks_c.length))

//MARK:- pure insertion, deletion and replacement

$hunks_c:=Fnd_Gen_DiffLines(["a"; "b"; "c"]; ["a"; "x"; "b"; "c"])
$expected_t:="[{\"startA\":1,\"deletedA\":0,\"startB\":1,\"insertedB\":1}]"
Fnd_Test_Assert(JSON Stringify($hunks_c)=$expected_t; "an insertion should be "+$expected_t+" but is "+JSON Stringify($hunks_c))

$hunks_c:=Fnd_Gen_DiffLines(["a"; "b"; "c"]; ["a"; "c"])
$expected_t:="[{\"startA\":1,\"deletedA\":1,\"startB\":1,\"insertedB\":0}]"
Fnd_Test_Assert(JSON Stringify($hunks_c)=$expected_t; "a deletion should be "+$expected_t+" but is "+JSON Stringify($hunks_c))

$hunks_c:=Fnd_Gen_DiffLines(["a"; "b"; "c"]; ["a"; "X"; "c"])
$expected_t:="[{\"startA\":1,\"deletedA\":1,\"startB\":1,\"insertedB\":1}]"
Fnd_Test_Assert(JSON Stringify($hunks_c)=$expected_t; "a replacement should be "+$expected_t+" but is "+JSON Stringify($hunks_c))

//MARK:- empty a or b

$hunks_c:=Fnd_Gen_DiffLines([]; ["x"; "y"])
$expected_t:="[{\"startA\":0,\"deletedA\":0,\"startB\":0,\"insertedB\":2}]"
Fnd_Test_Assert(JSON Stringify($hunks_c)=$expected_t; "an empty A should be "+$expected_t+" but is "+JSON Stringify($hunks_c))

$hunks_c:=Fnd_Gen_DiffLines(["x"; "y"]; [])
$expected_t:="[{\"startA\":0,\"deletedA\":2,\"startB\":0,\"insertedB\":0}]"
Fnd_Test_Assert(JSON Stringify($hunks_c)=$expected_t; "an empty B should be "+$expected_t+" but is "+JSON Stringify($hunks_c))

//MARK:- positions are exact and 0-based

$hunks_c:=Fnd_Gen_DiffLines(["l1"; "l2"; "l3"; "l4"; "l5"; "l6"; "l7"; "l8"]; ["l1"; "X"; "l3"; "l4"; "l5"; "l7"; "l8"])
$expected_t:="[{\"startA\":1,\"deletedA\":1,\"startB\":1,\"insertedB\":1},{\"startA\":5,\"deletedA\":1,\"startB\":5,\"insertedB\":0}]"
Fnd_Test_Assert(JSON Stringify($hunks_c)=$expected_t; "two hunks should be "+$expected_t+" but are "+JSON Stringify($hunks_c))

$hunks_c:=Fnd_Gen_DiffLines(["a"; "b"; "c"]; ["a"; "b"; "c"; "d"; "e"])
$expected_t:="[{\"startA\":3,\"deletedA\":0,\"startB\":3,\"insertedB\":2}]"
Fnd_Test_Assert(JSON Stringify($hunks_c)=$expected_t; "an append should be "+$expected_t+" but is "+JSON Stringify($hunks_c))

//MARK:- lines are compared by character codes

$hunks_c:=Fnd_Gen_DiffLines(["A"]; ["a"])
Fnd_Test_Assert($hunks_c.length=1; "lines differing only in case should differ but give "+String($hunks_c.length)+" hunks")

$hunks_c:=Fnd_Gen_DiffLines(["a@"]; ["abc"])
Fnd_Test_Assert($hunks_c.length=1; "a line with @ should not match as a wildcard but gives "+String($hunks_c.length)+" hunks")

$hunks_c:=Fnd_Gen_DiffLines(["x"; Char(8)]; ["x"; ""])
Fnd_Test_Assert($hunks_c.length=1; "Char(8) should differ from an empty line but gives "+String($hunks_c.length)+" hunks")

//MARK:- merge: clean, changes on both sides in different places

$merge_o:=Fnd_Gen_DiffMerge3(["a"; "b"; "c"; "d"; "e"]; ["a"; "B"; "c"; "d"; "e"]; ["a"; "b"; "c"; "d"; "E"])
Fnd_Test_Assert(Bool($merge_o.clean); "non-overlapping changes should merge cleanly")
Fnd_Test_Assert($merge_o.conflicts=0; "there should be no conflicts but there are "+String($merge_o.conflicts))
Fnd_Test_Assert(($merge_o.oursHunks=1) && ($merge_o.theirsHunks=1); "each side should have one hunk but ours has "+String($merge_o.oursHunks)+" and theirs "+String($merge_o.theirsHunks))
$expected_t:="[\"a\",\"B\",\"c\",\"d\",\"E\"]"
Fnd_Test_Assert(JSON Stringify($merge_o.lines)=$expected_t; "merged lines should be "+$expected_t+" but are "+JSON Stringify($merge_o.lines))
$expected_t:="a"+$cr_t+"B"+$cr_t+"c"+$cr_t+"d"+$cr_t+"E"+$cr_t
Fnd_Test_Assert(Compare strings($merge_o.text; $expected_t; sk char codes)=0; "text should be the lines joined by carriage returns with a trailing one")
Fnd_Test_Assert(Substring($merge_o.text; Length($merge_o.text); 1)=$cr_t; "text should end with a carriage return")

$merge_o:=Fnd_Gen_DiffMerge3(["a"; "b"; "c"]; ["a"; "b"; "c"]; ["a"; "b"; "c"])
Fnd_Test_Assert(Bool($merge_o.clean) && ($merge_o.lines.length=3); "an unchanged merge should be clean with three lines")

$merge_o:=Fnd_Gen_DiffMerge3(["a"; "b"]; ["a"; "b"; "c"]; ["z"; "a"; "b"])
Fnd_Test_Assert(Bool($merge_o.clean) && (JSON Stringify($merge_o.lines)="[\"z\",\"a\",\"b\",\"c\"]"); "an insertion at each end should merge to z, a, b, c but gives "+JSON Stringify($merge_o.lines))

$merge_o:=Fnd_Gen_DiffMerge3([]; []; [])
Fnd_Test_Assert(Bool($merge_o.clean) && ($merge_o.text=""); "an empty merge should be clean and empty")

//MARK:- merge: conflict when both change the same line differently

$merge_o:=Fnd_Gen_DiffMerge3(["a"; "b"; "c"; "d"; "e"]; ["a"; "B1"; "c"; "d"; "e"]; ["a"; "B2"; "c"; "d"; "e"])
Fnd_Test_Assert(Not(Bool($merge_o.clean)); "a different change to the same line should conflict")
Fnd_Test_Assert($merge_o.conflicts=1; "there should be one conflict but there are "+String($merge_o.conflicts))
$lines_c:=$merge_o.lines
Fnd_Test_Assert($lines_c.length=9; "the merged lines should hold the markers and both versions (9) but number "+String($lines_c.length))
Fnd_Test_Assert(Compare strings(String($lines_c[1]); "<<<<<<< ours"; sk char codes)=0; "line 1 should open the conflict")
Fnd_Test_Assert((Compare strings(String($lines_c[2]); "B1"; sk char codes)=0) && (Compare strings(String($lines_c[4]); "B2"; sk char codes)=0); "ours and theirs should be either side of the divider")
Fnd_Test_Assert((Compare strings(String($lines_c[3]); "======="; sk char codes)=0) && (Compare strings(String($lines_c[5]); ">>>>>>> theirs"; sk char codes)=0); "the divider and the closing marker should be in place")
Fnd_Test_Assert($merge_o.segments.query("kind = :1"; "conflict").length=1; "there should be one conflict segment")

//MARK:- merge: the same change on both sides is clean

$merge_o:=Fnd_Gen_DiffMerge3(["a"; "b"; "c"; "d"; "e"]; ["a"; "B"; "c"; "d"; "e"]; ["a"; "B"; "c"; "d"; "e"])
Fnd_Test_Assert(Bool($merge_o.clean) && ($merge_o.conflicts=0); "an identical change on both sides should not conflict")
$expected_t:="[\"a\",\"B\",\"c\",\"d\",\"e\"]"
Fnd_Test_Assert(JSON Stringify($merge_o.lines)=$expected_t; "the change should be applied once: "+JSON Stringify($merge_o.lines))
Fnd_Test_Assert($merge_o.segments.query("kind = :1"; "both").length=1; "there should be one both segment")

//MARK:- merge: keys

// Ours differs from the base only in indentation (the keys are stripped lines); theirs changes y.
$merge_o:=Fnd_Gen_DiffMerge3(["x"; "if"; "y"; "z"]; ["x"; Char(9)+"if"; "y"; "z"]; ["x"; "if"; "Y"; "z"]; {base: ["x"; "if"; "y"; "z"]; ours: ["x"; "if"; "y"; "z"]; theirs: ["x"; "if"; "Y"; "z"]})
Fnd_Test_Assert(Bool($merge_o.clean); "lines equal by key should merge cleanly")
Fnd_Test_Assert($merge_o.oursHunks=0; "ours should have no hunks by key but has "+String($merge_o.oursHunks))
Fnd_Test_Assert(Compare strings(String($merge_o.lines[1]); Char(9)+"if"; sk char codes)=0; "the output should keep ours' indentation")
Fnd_Test_Assert(Compare strings(String($merge_o.lines[2]); "Y"; sk char codes)=0; "theirs' change should be applied")

// The same lines without keys: the two changes touch, and differ, so they conflict.
$merge_o:=Fnd_Gen_DiffMerge3(["x"; "if"; "y"; "z"]; ["x"; Char(9)+"if"; "y"; "z"]; ["x"; "if"; "Y"; "z"])
Fnd_Test_Assert(Not(Bool($merge_o.clean)); "without keys the indentation change should count as a change")

// Both sides re-indent the same line differently: equal by key, so not a conflict.
$merge_o:=Fnd_Gen_DiffMerge3(["if"; "y"]; [Char(9)+"if"; "y"]; ["  if"; "y"]; {base: ["if"; "y"]; ours: ["if"; "y"]; theirs: ["if"; "y"]})
Fnd_Test_Assert(Bool($merge_o.clean) && (Compare strings(String($merge_o.lines[0]); Char(9)+"if"; sk char codes)=0); "no change by key should leave ours as it is")

//MARK:- html escaping

$html_t:=Fnd_Gen_DiffHtml(["<a href=\"x\">&'"; "same"]; ["b"; "same"]; "L<"; "R&")
Fnd_Test_Assert(Position("<table class=\"fnd-diff\">"; $html_t)=1; "the fragment should open with the fnd-diff table")
Fnd_Test_Assert(Position("&lt;a href=&quot;x&quot;&gt;&amp;&#39;"; $html_t)>0; "<, >, &, double and single quotes should be escaped")
Fnd_Test_Assert(Position("<a href"; $html_t)=0; "no raw markup from the lines should remain")
Fnd_Test_Assert((Position("L&lt;"; $html_t)>0) && (Position("R&amp;"; $html_t)>0); "the labels should be escaped")
Fnd_Test_Assert(Position("fnd-diff-del"; $html_t)>0; "a deleted line should be marked")
Fnd_Test_Assert(Position("fnd-diff-add"; $html_t)>0; "an added line should be marked")
Fnd_Test_Assert(Position("fnd-diff-eq"; $html_t)>0; "an unchanged line should be marked")

$html_t:=Fnd_Gen_DiffHtml(["a"]; ["a"]; "L"; "R")
Fnd_Test_Assert((Position("fnd-diff-del"; $html_t)=0) && (Position("fnd-diff-add"; $html_t)=0); "identical input should show no changes")

//MARK:- merge html

$merge_o:=Fnd_Gen_DiffMerge3(["a"; "b"; "c"]; ["a"; "<B1>"; "c"]; ["a"; "B2"; "c"])
$html_t:=Fnd_Gen_DiffMergeHtml($merge_o; {conflict: "Both changed <it>"})
Fnd_Test_Assert(Position("fnd-diff-chead"; $html_t)>0; "a conflict should be marked")
Fnd_Test_Assert(Position("Both changed &lt;it&gt;"; $html_t)>0; "a supplied label should be used, escaped")
Fnd_Test_Assert(Position("&lt;B1&gt;"; $html_t)>0; "ours' conflicting line should be escaped")
Fnd_Test_Assert(Position("<B1>"; $html_t)=0; "no raw markup from the lines should remain")

$merge_o:=Fnd_Gen_DiffMerge3(["a"; "b"; "c"; "d"; "e"]; ["a"; "B"; "c"; "d"; "e"]; ["a"; "b"; "c"; "d"; "E"])
$html_t:=Fnd_Gen_DiffMergeHtml($merge_o; Null)
Fnd_Test_Assert((Position("fnd-diff-chead"; $html_t)=0) && (Position("fnd-diff-ours"; $html_t)>0) && (Position("fnd-diff-add"; $html_t)>0); "a clean merge should show ours' and theirs' changes and no conflict")
Fnd_Test_Assert(Position("Merged result"; $html_t)>0; "the default labels should be used")

//MARK:- done

Fnd_Test_End
