//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffHtml ($a_c : Collection; $b_c : Collection; $labelA_t : Text; $labelB_t : Text {; $keys_o : Object}) --> $html_t : Text

// Renders the differences between two collections of text lines as an HTML fragment: a side-by-side
//   <table class="fnd-diff"> with line numbers, A on the left and B on the right. A hunk gives as
//   many rows as the longer side: deleted lines red on the left, inserted lines green on the
//   right, a blank filler where a side has no line. All text is escaped. Style it with
//   Resources/Fnd_Shell_Installer/diff.css. $keys_o.a and .b are optional collections of text
//   parallel to the lines, compared in place of them (the rows show the lines).

// Access: Private

// Parameters:
//   $a_c      : Collection : The left (original) lines
//   $b_c      : Collection : The right (changed) lines
//   $labelA_t : Text       : Heading of the left column
//   $labelB_t : Text       : Heading of the right column
//   $keys_o   : Object     : {a; b} collections of keys parallel to the lines (optional)

// Returns:
//   $html_t : Text : The HTML table

// Created by Wayne Stewart (Claude) on 2026-11-23
// ----------------------------------------------------

#DECLARE($a_c : Collection; $b_c : Collection; $labelA_t : Text; $labelB_t : Text; $keys_o : Object) -> $html_t : Text

var $keysA_c; $keysB_c; $hunks_c : Collection
var $h_o : Object
var $oldNo_i; $newNo_i; $i; $rows_i : Integer

$keysA_c:=$a_c
$keysB_c:=$b_c
If ($keys_o#Null)
	If ($keys_o.a#Null)
		$keysA_c:=$keys_o.a
	End if
	If ($keys_o.b#Null)
		$keysB_c:=$keys_o.b
	End if
End if

$hunks_c:=Fnd_Gen_DiffKeyed($keysA_c; $keysB_c)

$html_t:=Fnd_Gen_DiffHead($labelA_t; $labelB_t)
$oldNo_i:=0  // lines of A written so far
$newNo_i:=0

For each ($h_o; $hunks_c)
	While ($oldNo_i<$h_o.startA)
		$html_t+=Fnd_Gen_DiffRow("eq"; $oldNo_i+1; $a_c[$oldNo_i]; "eq"; $newNo_i+1; $b_c[$newNo_i])
		$oldNo_i+=1
		$newNo_i+=1
	End while

	$rows_i:=Choose($h_o.deletedA>$h_o.insertedB; $h_o.deletedA; $h_o.insertedB)
	For ($i; 0; $rows_i-1)
		Case of
			: (($i<$h_o.deletedA) && ($i<$h_o.insertedB))
				$html_t+=Fnd_Gen_DiffRow("del"; ($oldNo_i+$i)+1; $a_c[$oldNo_i+$i]; "add"; ($newNo_i+$i)+1; $b_c[$newNo_i+$i])
			: ($i<$h_o.deletedA)
				$html_t+=Fnd_Gen_DiffRow("del"; ($oldNo_i+$i)+1; $a_c[$oldNo_i+$i]; "fill"; 0; "")
			Else
				$html_t+=Fnd_Gen_DiffRow("fill"; 0; ""; "add"; ($newNo_i+$i)+1; $b_c[$newNo_i+$i])
		End case
	End for
	$oldNo_i+=$h_o.deletedA
	$newNo_i+=$h_o.insertedB
End for each

While ($oldNo_i<$a_c.length)
	$html_t+=Fnd_Gen_DiffRow("eq"; $oldNo_i+1; $a_c[$oldNo_i]; "eq"; $newNo_i+1; $b_c[$newNo_i])
	$oldNo_i+=1
	$newNo_i+=1
End while

$html_t+=("</table>"+Char(Line feed))
