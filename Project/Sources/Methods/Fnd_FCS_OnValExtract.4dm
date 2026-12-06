//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValExtract ($code_t : Text) --> Object

// Finds the Case branch of a method that runs on On Validate (see Fnd_FCS_OnValIsBranch),
//   ignoring comments, and drafts the method without it: the branch line and its body go, and
//   so does a Case of left with no branch and no Else. The body runs from the line after the
//   branch to the next line, at the branch's indentation or less, that starts a sibling branch,
//   Else or End case. Lines of the body that only call Fnd_Hook_IO_OnValidate are not moved.
// When the method has no such branch, more than one, or tests On Validate any other way, the
//   result is not recognised, its method is the code unchanged and its reason says why.
// Line ends in the results are carriage returns.

// Access: Private

// Parameters:
//   $code_t : Text : The method's code, without its //%attributes line

// Returns:
//   $result_o : Object : recognised (Boolean), reason (Text, "" when recognised), line (the
//      line the reason is about, or ""), body (the code to move, de-indented, "" when there is
//      none), hookCalls (Integer: the body's lines that called the hook, left out of body) and
//      method (the proposed text of the method)

// Created by Wayne Stewart (Claude) (2026-11-27)
// Wayne Stewart (Claude), 2026-12-07 - JSON Validate no longer counts as On Validate
// ----------------------------------------------------

#DECLARE($code_t : Text)->$result_o : Object

var $cr_t; $trimmed_t; $kind_t; $indent_t; $line_t; $hookName_t; $squashed_t : Text
var $lines_c; $stripped_c; $branches_c; $body_c; $new_c; $kept_c : Collection
var $i; $branch_i; $end_i; $first_i; $last_i; $min_i; $case_i; $removeFrom_i; $removeTo_i : Integer
var $case_o : Object

$cr_t:=Char(Carriage return)
$lines_c:=Split string(Replace string(Replace string($code_t; $cr_t+Char(Line feed); $cr_t; *); Char(Line feed); $cr_t; *); $cr_t)
$stripped_c:=Split string(Fnd_IO_StripComments($lines_c.join($cr_t)); $cr_t)  // Line n is still line n
$result_o:=New object("recognised"; False; "reason"; ""; "line"; ""; "body"; ""; "hookCalls"; 0; "method"; $lines_c.join($cr_t))
$branches_c:=New collection

//MARK: Find the branch
For ($i; 0; $stripped_c.length-1)
	// Whole words, or JSON Validate would match
	If ((Length($result_o.reason)=0) && (Match regex("(?i)\\bOn Validate\\b"; $stripped_c[$i]; 1)))
		$kind_t:=Fnd_FCS_OnValIsBranch($stripped_c[$i])

		Case of
			: ($kind_t="branch")
				$branches_c.push($i)

			: ($kind_t="combined")
				$result_o.reason:="On Validate is tested together with something else in one Case condition."
				$result_o.line:=Fnd_Text_Trim($lines_c[$i])

			Else
				$result_o.reason:="On Validate is tested outside a Case branch (with If, or inside an expression)."
				$result_o.line:=Fnd_Text_Trim($lines_c[$i])
		End case
	End if
End for

Case of
	: (Length($result_o.reason)>0)

	: ($branches_c.length=0)
		$result_o.reason:="No Case branch testing On Validate was found."

	: ($branches_c.length>1)
		$result_o.reason:="More than one Case branch tests On Validate."
		$result_o.line:=Fnd_Text_Trim($lines_c[$branches_c[1]])
End case

//MARK: Find where the branch ends
If (Length($result_o.reason)=0)
	$branch_i:=$branches_c[0]
	$indent_t:=Fnd_FCS_OnValIndent($lines_c[$branch_i])
	$end_i:=-1
	$i:=$branch_i+1

	While (($end_i<0) && ($i<$lines_c.length))
		$trimmed_t:=Fnd_Text_Trim($stripped_c[$i])
		// A line that is only a comment is part of the body, whatever its indentation
		If ((Length($trimmed_t)>0) && (Length(Fnd_FCS_OnValIndent($lines_c[$i]))<=Length($indent_t)))
			$end_i:=$i
		End if
		$i:=$i+1
	End while

	If ($end_i<0)
		$result_o.reason:="The On Validate branch has no End case after it."
		$result_o.line:=Fnd_Text_Trim($lines_c[$branch_i])
	Else
		$trimmed_t:=Lowercase(Fnd_Text_Trim($stripped_c[$end_i]))
		If (Not((Substring($trimmed_t; 1; 1)=":") || ($trimmed_t="else") || (Substring($trimmed_t; 1; 8)="end case")))
			$result_o.reason:="The end of the On Validate branch could not be found: the next line at its indentation is not a branch, Else or End case."
			$result_o.line:=Fnd_Text_Trim($lines_c[$end_i])
		End if
	End if
End if

//MARK: Draft
If (Length($result_o.reason)=0)
	$hookName_t:="Fnd_Hook_IO_OnValidate"
	$first_i:=$branch_i+1
	$last_i:=$end_i-1

	// The body's lines, less any that only call the hook: Foundation calls it now
	$kept_c:=New collection
	For ($i; $first_i; $last_i)
		$squashed_t:=Replace string(Replace string(Fnd_Text_Trim($stripped_c[$i]); " "; ""; *); Char(Tab); ""; *)
		If ((Compare strings($squashed_t; $hookName_t; sk case insensitive)=0) || ((Compare strings(Substring($squashed_t; 1; Length($hookName_t)+1); $hookName_t+"("; sk case insensitive)=0) && (Substring($squashed_t; Length($squashed_t); 1)=")")))
			$result_o.hookCalls:=$result_o.hookCalls+1
		Else
			$kept_c.push($i)
		End if
	End for

	// Blank lines at either end are not moved
	While (($kept_c.length>0) && (Length(Fnd_Text_Trim($lines_c[$kept_c[0]]))=0))
		$kept_c.remove(0)
	End while
	While (($kept_c.length>0) && (Length(Fnd_Text_Trim($lines_c[$kept_c[$kept_c.length-1]]))=0))
		$kept_c.remove($kept_c.length-1)
	End while

	// The indentation to take off is the code's; a comment line may sit further left
	$min_i:=MAXLONG
	For each ($i; $kept_c)
		If ((Length(Fnd_Text_Trim($stripped_c[$i]))>0) && (Length(Fnd_FCS_OnValIndent($lines_c[$i]))<$min_i))
			$min_i:=Length(Fnd_FCS_OnValIndent($lines_c[$i]))
		End if
	End for each
	If ($min_i=MAXLONG)  // Comments only
		$min_i:=0
	End if

	$body_c:=New collection
	For each ($i; $kept_c)
		$line_t:=$lines_c[$i]
		Case of
			: (Length(Fnd_Text_Trim($line_t))=0)
				$body_c.push("")
			: (Length(Fnd_FCS_OnValIndent($line_t))<$min_i)
				$body_c.push(Fnd_Text_Trim($line_t))
			Else
				$body_c.push(Substring($line_t; $min_i+1))
		End case
	End for each

	// The branch goes, with its body and the blank lines after it; so does a Case left empty
	$removeFrom_i:=$branch_i
	$removeTo_i:=$end_i-1
	$case_i:=-1
	$i:=$branch_i-1
	While (($case_i<0) && ($i>=0))
		If (Substring(Lowercase(Fnd_Text_Trim($stripped_c[$i])); 1; 7)="case of")
			$case_o:=Fnd_FCS_OnValCaseEnd($stripped_c; $i)
			If ($case_o.branches.indexOf($branch_i)>=0)
				$case_i:=$i
			End if
		End if
		$i:=$i-1
	End while

	If (($case_i>=0) && ($case_o.branches.length=1) && ($case_o.else<0) && ($case_o.end>=0))
		$removeFrom_i:=$case_i
		$removeTo_i:=$case_o.end
	End if

	$new_c:=$lines_c.slice(0; $removeFrom_i)
	$new_c.combine($lines_c.slice($removeTo_i+1))

	$result_o.recognised:=True
	$result_o.body:=$body_c.join($cr_t)
	$result_o.method:=$new_c.join($cr_t)
End if
