//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookAliases ($code_t : Text; $template_t : Text) --> Collection

// Finds where a developer's old hook code uses $0, $1, etc. that the hook's new template names in
//   its #DECLARE line. Pass the developer's whole method text and the template's text. Returns
//   a collection of objects, $0 last and the others in the order of their numbers:
//     param : Text    : "$1", "$2", "$0" etc.
//     name  : Text    : the name the template's #DECLARE gives it, e.g. "$button_t"
//     same  : Boolean : True if that local is the declared name (4D names ignore case), so
//                    the line that copies it only has to go
//     local : Text    : the local variable the developer's code copies it to ($1) or from ($0) in a
//                    line that is exactly "$local:=$1" or "$0:=$local", "" if there is no such
//                    line (or more than one, with different locals)
//   Only parameters the code uses (in lines that are not comments or C_xxx declarations) are
//   listed. The code is only read: the collection is empty when there is nothing to say.

// Access: Private

// Parameters:
//   $code_t     : Text : The developer's method text (CR, LF or CRLF line ends)
//   $template_t : Text : The template's text

// Returns:
//   $aliases_c : Collection : Objects {param; name; local}

// Created by Wayne Stewart (Claude) on 2026-12-03
// Wayne Stewart (Claude), 2026-12-03 - same: a local with the declared name is kept and flagged, not skipped
// ----------------------------------------------------

#DECLARE($code_t : Text; $template_t : Text)->$aliases_c : Collection

var $declare_t; $line_t; $part_t; $name_t; $param_t; $number_t; $local_t; $usePattern_t; $assignPattern_t; $before_t : Text
var $p_i; $quotes_i : Integer
var $used_b; $cut_b : Boolean
var $declared_c; $codeLines_c; $locals_c : Collection
var $declared_o : Object

ARRAY LONGINT($pos_ai; 0)
ARRAY LONGINT($len_ai; 0)

$aliases_c:=New collection
$declared_c:=New collection
$codeLines_c:=New collection

//MARK: The names the template's #DECLARE gives
For each ($line_t; Fnd_Gen_HookLines($template_t; True))

	If ((Length($declare_t)=0) && (Substring($line_t; 1; 8)="#DECLARE"))
		$declare_t:=$line_t
	End if

End for each

If ((Length($declare_t)>0) && Match regex("^#DECLARE\\s*\\(([^)]*)\\)\\s*(?:->\\s*(\\$[A-Za-z0-9_]+))?"; $declare_t; 1; $pos_ai; $len_ai))

	For each ($part_t; Split string(Substring($declare_t; $pos_ai{1}; $len_ai{1}); ";"; sk ignore empty strings))
		$p_i:=Position(":"; $part_t)
		$name_t:=$part_t

		If ($p_i>0)
			$name_t:=Substring($part_t; 1; ($p_i-1))
		End if

		$declared_c.push(New object("param"; ("$"+String($declared_c.length+1)); "name"; Fnd_Text_Trim($name_t); "local"; ""; "same"; False))
	End for each

	// The return name, if the template gives one, is the last entry
	If ((Size of array($pos_ai)>=2) && ($len_ai{2}>0))
		$declared_c.push(New object("param"; "$0"; "name"; Substring($declare_t; $pos_ai{2}; $len_ai{2}); "local"; ""; "same"; False))
	End if
End if

//MARK: The developer's lines of code: no comments, no C_ declarations, no trailing comments
If ($declared_c.length>0)

	For each ($line_t; Fnd_Gen_HookLines($code_t; True))

		If ((Substring($line_t; 1; 2)#"//") && Not(Match regex("(?i)^c_[a-z0-9_]+\\s*\\("; $line_t; 1)))
			$p_i:=Position("//"; $line_t)
			$cut_b:=False

			While (($p_i>0) && Not($cut_b))
				$before_t:=Substring($line_t; 1; ($p_i-1))

				$quotes_i:=(Length($before_t)-Length(Replace string($before_t; "\""; "")))

				If (($quotes_i%2)=0)  // Not inside a string
					$line_t:=Fnd_Text_Trim($before_t)
					$cut_b:=True

				Else
					$p_i:=Position("//"; $line_t; ($p_i+1))
				End if

			End while

			If (Length($line_t)>0)
				$codeLines_c.push($line_t)
			End if
		End if

	End for each
End if

//MARK: Which of them the code uses
For each ($declared_o; $declared_c)
	$param_t:=$declared_o.param
	$number_t:=Substring($param_t; 2)
	$usePattern_t:=("\\$"+$number_t+"(?![0-9A-Za-z_])")

	If ($param_t="$0")
		$assignPattern_t:="^\\$0\\s*:=\\s*(\\$[A-Za-z_][A-Za-z0-9_]*)$"

	Else
		$assignPattern_t:=("^(\\$[A-Za-z_][A-Za-z0-9_]*)\\s*:=\\s*\\$"+$number_t+"$")
	End if

	$used_b:=False
	$locals_c:=New collection

	For each ($line_t; $codeLines_c)

		If (Match regex($usePattern_t; $line_t; 1))
			$used_b:=True
		End if

		If (Match regex($assignPattern_t; $line_t; 1; $pos_ai; $len_ai))
			$locals_c.push(Substring($line_t; $pos_ai{1}; $len_ai{1}))
		End if

	End for each

	If ($used_b)
		$local_t:=""
		$locals_c:=$locals_c.distinct()

		If ($locals_c.length=1)
			$local_t:=$locals_c[0]
		End if

		// "=" ignores case, like 4D's variable names; a variable name holds no "@"
		$declared_o.local:=$local_t
		$declared_o.same:=((Length($local_t)>0) && ($local_t=String($declared_o.name)))
		$aliases_c.push($declared_o)
	End if

End for each
