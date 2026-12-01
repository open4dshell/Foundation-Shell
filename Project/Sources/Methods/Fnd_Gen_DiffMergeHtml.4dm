//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffMergeHtml ($merge_o : Object; $labels_o : Object) --> $html_t : Text

// Renders the result of Fnd_Gen_DiffMerge3 as an HTML fragment: a side-by-side
//   <table class="fnd-diff">, ours on the left and the merged result on the right. Lines only
//   theirs changed show as red on the left and green on the right; lines only ours changed, and
//   changes both made, are blue on both sides; a conflict spans both columns and shows the
//   original, ours and theirs. All text is escaped. Style it with
//   Resources/Fnd_Shell_Installer/diff.css. $labels_o may carry any of ours, merged, base, theirs
//   and conflict (text) to replace the English defaults Ours, Merged result, Original, Theirs and
//   "Conflict: both sides changed these lines (not merged)".

// Access: Private

// Parameters:
//   $merge_o  : Object : The result of Fnd_Gen_DiffMerge3
//   $labels_o : Object : Heading texts {ours; merged; base; theirs; conflict} (each optional)

// Returns:
//   $html_t : Text : The HTML table

// Created by Wayne Stewart (Claude) on 2026-11-23
// ----------------------------------------------------

#DECLARE($merge_o : Object; $labels_o : Object) -> $html_t : Text

var $seg_o : Object
var $line_t; $ours_t; $merged_t; $base_t; $theirs_t; $conflict_t : Text
var $left_i; $right_i; $i; $rows_i : Integer
var $removed_c : Collection

$ours_t:="Ours"
$merged_t:="Merged result"
$base_t:="Original"
$theirs_t:="Theirs"
$conflict_t:="Conflict: both sides changed these lines (not merged)"
If ($labels_o#Null)
	$ours_t:=Choose(Value type($labels_o.ours)=Is text; $labels_o.ours; $ours_t)
	$merged_t:=Choose(Value type($labels_o.merged)=Is text; $labels_o.merged; $merged_t)
	$base_t:=Choose(Value type($labels_o.base)=Is text; $labels_o.base; $base_t)
	$theirs_t:=Choose(Value type($labels_o.theirs)=Is text; $labels_o.theirs; $theirs_t)
	$conflict_t:=Choose(Value type($labels_o.conflict)=Is text; $labels_o.conflict; $conflict_t)
End if

$html_t:=Fnd_Gen_DiffHead($ours_t; $merged_t)
$left_i:=1
$right_i:=1

For each ($seg_o; $merge_o.segments)
	Case of
		: (($seg_o.kind="base") || ($seg_o.kind="ours") || ($seg_o.kind="both"))
			For each ($line_t; $seg_o.lines)
				If ($seg_o.kind="base")
					$html_t+=Fnd_Gen_DiffRow("eq"; $left_i; $line_t; "eq"; $right_i; $line_t)
				Else
					$html_t+=Fnd_Gen_DiffRow("ours"; $left_i; $line_t; "ours"; $right_i; $line_t)
				End if
				$left_i+=1
				$right_i+=1
			End for each

		: ($seg_o.kind="theirs")
			$removed_c:=$seg_o.oursLines
			$rows_i:=Choose($removed_c.length>$seg_o.lines.length; $removed_c.length; $seg_o.lines.length)
			For ($i; 0; $rows_i-1)
				Case of
					: (($i<$removed_c.length) && ($i<$seg_o.lines.length))
						$html_t+=Fnd_Gen_DiffRow("del"; $left_i+$i; $removed_c[$i]; "add"; $right_i+$i; $seg_o.lines[$i])
					: ($i<$removed_c.length)
						$html_t+=Fnd_Gen_DiffRow("del"; $left_i+$i; $removed_c[$i]; "fill"; 0; "")
					Else
						$html_t+=Fnd_Gen_DiffRow("fill"; 0; ""; "add"; $right_i+$i; $seg_o.lines[$i])
				End case
			End for
			$left_i+=$removed_c.length
			$right_i+=$seg_o.lines.length

		Else
			$html_t+=("<tr class=\"fnd-diff-chead\"><td colspan=\"4\">"+Fnd_Gen_DiffEsc($conflict_t)+"</td></tr>"+Char(Line feed))
			$html_t+=("<tr class=\"fnd-diff-clabel\"><td colspan=\"4\">"+Fnd_Gen_DiffEsc($base_t)+"</td></tr>"+Char(Line feed))
			For each ($line_t; $seg_o.base)
				$html_t+=("<tr><td colspan=\"4\" class=\"fnd-diff-c fnd-diff-del\">- "+Fnd_Gen_DiffEsc($line_t)+"</td></tr>"+Char(Line feed))
			End for each
			$html_t+=("<tr class=\"fnd-diff-clabel\"><td colspan=\"4\">"+Fnd_Gen_DiffEsc($ours_t)+"</td></tr>"+Char(Line feed))
			For each ($line_t; $seg_o.ours)
				$html_t+=("<tr><td colspan=\"4\" class=\"fnd-diff-c fnd-diff-ours\">~ "+Fnd_Gen_DiffEsc($line_t)+"</td></tr>"+Char(Line feed))
			End for each
			$html_t+=("<tr class=\"fnd-diff-clabel\"><td colspan=\"4\">"+Fnd_Gen_DiffEsc($theirs_t)+"</td></tr>"+Char(Line feed))
			For each ($line_t; $seg_o.theirs)
				$html_t+=("<tr><td colspan=\"4\" class=\"fnd-diff-c fnd-diff-add\">+ "+Fnd_Gen_DiffEsc($line_t)+"</td></tr>"+Char(Line feed))
			End for each
			// the merged text holds the markers and both versions
			$left_i+=$seg_o.ours.length
			$right_i+=(($seg_o.ours.length+$seg_o.theirs.length)+3)
	End case
End for each

$html_t+=("</table>"+Char(Line feed))
