//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValMergeHook ($hook_t : Text; $tableName_t : Text; $formName_t : Text; $body_t : Text) --> Object

// Adds code to the text of Fnd_Hook_IO_OnValidate, under a two-level Case: outer on the table,
//   written : ($table_ptr=(->[TableName])), or : (Is nil pointer($table_ptr)) for a project form;
//   inner on the form, written : ($formName_t="FormName").
// The outer Case is the first active Case of with a branch testing $table_ptr. Without one, a
//   new outer Case goes between the //MARK:- Your code markers, or at the end of the method when
//   they are missing. An existing table entry gets the form's entry in its inner Case, and an
//   existing form entry gets the code added at its end. Everything else is left as it was.
// Line ends in the result are carriage returns.

// Access: Private

// Parameters:
//   $hook_t : Text : The hook's text, without its //%attributes line
//   $tableName_t : Text : The table's name, or "" for a project form
//   $formName_t : Text : The form's name
//   $body_t : Text : The code to add, not indented

// Returns:
//   $result_o : Object : text (the hook's new text) and note (Text: what to check, or "")

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($hook_t : Text; $tableName_t : Text; $formName_t : Text; $body_t : Text)->$result_o : Object

var $cr_t; $tab_t; $tableTest_t; $formTest_t; $tableKey_t; $tableKeyBare_t; $formKey_t; $squashed_t; $indent_t; $bodyIndent_t; $trimmed_t : Text
var $lines_c; $stripped_c; $body_c; $block_c : Collection
var $i; $j; $at_i; $outer_i; $table_i; $tableEnd_i; $inner_i; $form_i; $formEnd_i; $start_i; $finish_i : Integer
var $outer_o; $case_o; $inner_o : Object

$cr_t:=Char(Carriage return)
$tab_t:=Char(Tab)
$result_o:=New object("text"; ""; "note"; "")

$lines_c:=Split string(Replace string(Replace string($hook_t; $cr_t+Char(Line feed); $cr_t; *); Char(Line feed); $cr_t; *); $cr_t)
$stripped_c:=Split string(Fnd_IO_StripComments($lines_c.join($cr_t)); $cr_t)
$body_c:=Split string(Replace string(Replace string($body_t; $cr_t+Char(Line feed); $cr_t; *); Char(Line feed); $cr_t; *); $cr_t)

If (Length($tableName_t)=0)
	$tableTest_t:="(Is nil pointer($table_ptr))"
	$tableKeyBare_t:=$tableTest_t
Else
	$tableTest_t:="($table_ptr=(->["+$tableName_t+"]))"
	$tableKeyBare_t:="($table_ptr=->["+$tableName_t+"])"
End if
$formTest_t:="($formName_t=\""+$formName_t+"\")"

// Compared without spaces, tabs or case
$tableKey_t:=Lowercase(Replace string(Replace string(":"+$tableTest_t; " "; ""; *); $tab_t; ""; *); *)
$tableKeyBare_t:=Lowercase(Replace string(Replace string(":"+$tableKeyBare_t; " "; ""; *); $tab_t; ""; *); *)
$formKey_t:=Lowercase(Replace string(Replace string(":"+$formTest_t; " "; ""; *); $tab_t; ""; *); *)

//MARK: Find the outer Case
$outer_i:=-1
$i:=0
While (($outer_i<0) && ($i<$stripped_c.length))
	If (Substring(Lowercase(Fnd_Text_Trim($stripped_c[$i])); 1; 7)="case of")
		$case_o:=Fnd_FCS_OnValCaseEnd($stripped_c; $i)
		If ($case_o.end>=0)
			For each ($j; $case_o.branches)
				$squashed_t:=Lowercase(Replace string(Replace string($stripped_c[$j]; " "; ""; *); $tab_t; ""; *); *)
				If ((Position(":($table_ptr"; $squashed_t)=1) || (Position(":(isnilpointer($table_ptr"; $squashed_t)=1))
					$outer_i:=$i
					$outer_o:=$case_o
				End if
			End for each
		End if
	End if
	$i:=$i+1
End while

$block_c:=New collection

Case of
	: ($outer_i<0)
		//MARK: No outer Case: add one
		$block_c.push("Case of ")
		$block_c.push($tab_t+": "+$tableTest_t)
		$block_c.push($tab_t+$tab_t+"Case of ")
		$block_c.push($tab_t+$tab_t+$tab_t+": "+$formTest_t)
		$block_c.combine(Fnd_FCS_OnValIndentAll($body_c; $tab_t+$tab_t+$tab_t+$tab_t))
		$block_c.push($tab_t+$tab_t+"End case ")
		$block_c.push("End case ")

		$start_i:=-1
		$finish_i:=-1
		For ($i; 0; $lines_c.length-1)
			$trimmed_t:=Fnd_Text_Trim($lines_c[$i])
			Case of
				: (($start_i<0) && (Compare strings($trimmed_t; "//MARK:- Your code"; sk case insensitive)=0))
					$start_i:=$i
				: (($start_i>=0) && ($finish_i<0) && (Compare strings($trimmed_t; "//MARK:- End of your code"; sk case insensitive)=0))
					$finish_i:=$i
			End case
		End for

		If ($finish_i>$start_i)
			$at_i:=$start_i+1
			$block_c.unshift("")
		Else
			// No markers: after the last line of code, so after the parameter defaults
			$at_i:=$lines_c.length
			While (($at_i>0) && (Length(Fnd_Text_Trim($lines_c[$at_i-1]))=0))
				$at_i:=$at_i-1
			End while
			$block_c.unshift("")
		End if

	Else
		//MARK: Find the table's entry
		$table_i:=-1
		For each ($j; $outer_o.branches)
			$squashed_t:=Lowercase(Replace string(Replace string($stripped_c[$j]; " "; ""; *); $tab_t; ""; *); *)
			If ((Compare strings($squashed_t; $tableKey_t; sk char codes)=0) || (Compare strings($squashed_t; $tableKeyBare_t; sk char codes)=0))
				$table_i:=$j
			End if
		End for each

		If ($table_i<0)
			// A new table entry, before the outer Else if there is one
			$indent_t:=Fnd_FCS_OnValIndent($lines_c[$outer_o.branches[0]])
			$block_c.push($indent_t+": "+$tableTest_t)
			$block_c.push($indent_t+$tab_t+"Case of ")
			$block_c.push($indent_t+$tab_t+$tab_t+": "+$formTest_t)
			$block_c.combine(Fnd_FCS_OnValIndentAll($body_c; $indent_t+$tab_t+$tab_t+$tab_t))
			$block_c.push($indent_t+$tab_t+"End case ")

			If ($outer_o.else>=0)
				$at_i:=$outer_o.else
			Else
				$at_i:=$outer_o.end
			End if

		Else
			// The entry ends at the next branch, the Else or the End case
			$tableEnd_i:=$outer_o.end
			If (($outer_o.else>$table_i) && ($outer_o.else<$tableEnd_i))
				$tableEnd_i:=$outer_o.else
			End if
			For each ($j; $outer_o.branches)
				If (($j>$table_i) && ($j<$tableEnd_i))
					$tableEnd_i:=$j
				End if
			End for each
			$indent_t:=Fnd_FCS_OnValIndent($lines_c[$table_i])

			// Its inner Case: the first Case of in the entry's body
			$inner_i:=-1
			For ($i; $tableEnd_i-1; $table_i+1; -1)
				If (Substring(Lowercase(Fnd_Text_Trim($stripped_c[$i])); 1; 7)="case of")
					$inner_i:=$i
				End if
			End for

			If ($inner_i<0)
				$block_c.push($indent_t+$tab_t+"Case of ")
				$block_c.push($indent_t+$tab_t+$tab_t+": "+$formTest_t)
				$block_c.combine(Fnd_FCS_OnValIndentAll($body_c; $indent_t+$tab_t+$tab_t+$tab_t))
				$block_c.push($indent_t+$tab_t+"End case ")
				// After the entry's last line of code
				$at_i:=$tableEnd_i
				While (($at_i>($table_i+1)) && (Length(Fnd_Text_Trim($lines_c[$at_i-1]))=0))
					$at_i:=$at_i-1
				End while

			Else
				$inner_o:=Fnd_FCS_OnValCaseEnd($stripped_c; $inner_i)
				$form_i:=-1
				For each ($j; $inner_o.branches)
					$squashed_t:=Lowercase(Replace string(Replace string($stripped_c[$j]; " "; ""; *); $tab_t; ""; *); *)
					If (Compare strings($squashed_t; $formKey_t; sk char codes)=0)
						$form_i:=$j
					End if
				End for each

				If ($form_i<0)
					If ($inner_o.branches.length>0)
						$indent_t:=Fnd_FCS_OnValIndent($lines_c[$inner_o.branches[0]])
					Else
						$indent_t:=Fnd_FCS_OnValIndent($lines_c[$inner_i])+$tab_t
					End if
					$block_c.push($indent_t+": "+$formTest_t)
					$block_c.combine(Fnd_FCS_OnValIndentAll($body_c; $indent_t+$tab_t))

					If ($inner_o.else>=0)
						$at_i:=$inner_o.else
					Else
						$at_i:=$inner_o.end
					End if

				Else
					$formEnd_i:=$inner_o.end
					If (($inner_o.else>$form_i) && ($inner_o.else<$formEnd_i))
						$formEnd_i:=$inner_o.else
					End if
					For each ($j; $inner_o.branches)
						If (($j>$form_i) && ($j<$formEnd_i))
							$formEnd_i:=$j
						End if
					End for each

					// After the entry's last line of code, at its indentation
					$at_i:=$formEnd_i
					While (($at_i>($form_i+1)) && (Length(Fnd_Text_Trim($lines_c[$at_i-1]))=0))
						$at_i:=$at_i-1
					End while
					If ($at_i>($form_i+1))
						$bodyIndent_t:=Fnd_FCS_OnValIndent($lines_c[$at_i-1])
					Else
						$bodyIndent_t:=Fnd_FCS_OnValIndent($lines_c[$form_i])+$tab_t
					End if
					$block_c.combine(Fnd_FCS_OnValIndentAll($body_c; $bodyIndent_t))
					$result_o.note:="The hook already had an entry for this form; the code was added at its end. Check that the two pieces belong together."
				End if
			End if
		End if
End case

$result_o.text:=$lines_c.slice(0; $at_i).combine($block_c).combine($lines_c.slice($at_i)).join($cr_t)
