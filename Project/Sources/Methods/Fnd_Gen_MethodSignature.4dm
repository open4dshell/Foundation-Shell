//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_MethodSignature ($code_t) --> Text

// Reads the parameter and return types a method declares and returns them in a
//   canonical form such as "(Text;Object)->Boolean", or "()" for none.
// Returns "" when the code declares nothing at all, as its parameters may be
//   typed elsewhere (a Compiler_ method); callers should not compare that.

// Understands #DECLARE (including the grouped form "$a; $b : Text" and the
//   "->$r : Type" and ": Type" return forms), C_TEXT($1) style lines and
//   "var $1 : Type" lines. Only $0 and numbered $n arguments are read, and
//   comment lines and /* */ blocks are ignored. Longint is read as Integer.

// Access: Private

// Parameters:
//   $code_t : Text : The method code

// Returns:
//   $signature_t : Text : The canonical signature, or "" if nothing is declared

// Created by Wayne Stewart (Claude) on 2026-10-18
// ----------------------------------------------------

#DECLARE($code_t : Text)->$signature_t : Text

var $source_t; $cr_t; $line_t; $rest_t; $type_t; $carry_t; $command_t; $names_t; $arg_t; $digits_t; $key_t : Text
var $declared_b; $isDeclare_b : Boolean
var $open_i; $close_i; $at_i; $i; $max_i : Integer
var $params_o; $typeNames_o; $commandTypes_o : Object
var $pieces_c; $types_c; $raw_c : Collection

$cr_t:=Char(Carriage return)
$params_o:=New object

// A replaced generated method keeps its old code, declarations and all, in a block comment.
$source_t:=$code_t
$open_i:=Position("/*"; $source_t)

While ($open_i>0)
	$close_i:=Position("*/"; $source_t; $open_i+2)
	
	If ($close_i=0)
		$source_t:=Substring($source_t; 1; $open_i-1)  // Unterminated: the rest is comment
	Else
		$source_t:=Substring($source_t; 1; $open_i-1)+Substring($source_t; $close_i+2)
	End if
	
	$open_i:=Position("/*"; $source_t)
End while

$typeNames_o:=New object("integer"; "Integer"; "longint"; "Integer"; "text"; "Text"; "real"; "Real"; "boolean"; "Boolean"; "date"; "Date"; "time"; "Time"; "object"; "Object"; "collection"; "Collection"; "pointer"; "Pointer"; "picture"; "Picture"; "blob"; "Blob"; "variant"; "Variant")
$commandTypes_o:=New object("C_TEXT"; "Text"; "C_LONGINT"; "Integer"; "C_INTEGER"; "Integer"; "C_REAL"; "Real"; "C_BOOLEAN"; "Boolean"; "C_DATE"; "Date"; "C_TIME"; "Time"; "C_OBJECT"; "Object"; "C_COLLECTION"; "Collection"; "C_POINTER"; "Pointer"; "C_PICTURE"; "Picture"; "C_BLOB"; "Blob"; "C_VARIANT"; "Variant")

For each ($line_t; Split string(Replace string($source_t; Char(Line feed); $cr_t; *); $cr_t; sk ignore empty strings))
	// Spaces carry no meaning in any of the forms read here, so work on the line without them.
	$line_t:=Replace string(Replace string($line_t; " "; ""; *); Char(Tab); ""; *)

	If (Position("//"; $line_t)=1)
		// A comment line.

	Else
		$at_i:=Position("//"; $line_t)  // A trailing comment.

		If ($at_i>0)
			$line_t:=Substring($line_t; 1; $at_i-1)
		End if

		$open_i:=Position("("; $line_t)
		$close_i:=Position(")"; $line_t)

		Case of
			: (Position("#DECLARE"; $line_t)=1)
				$isDeclare_b:=True
				$declared_b:=True
				$params_o:=New object

				If (($open_i>0) && ($close_i>$open_i))
					$pieces_c:=Split string(Substring($line_t; $open_i+1; $close_i-$open_i-1); ";"; sk ignore empty strings)
					$types_c:=New collection
					$carry_t:=""

					// Backwards, so that "$a; $b : Text" gives $a the type of the next typed name.
					For ($i; $pieces_c.length-1; 0; -1)
						$arg_t:=$pieces_c[$i]

						If (Substring($arg_t; 1; 1)="$")
							$at_i:=Position(":"; $arg_t)

							If ($at_i>0)
								$carry_t:=Substring($arg_t; $at_i+1)
							End if

							If (Length($carry_t)>0)
								$types_c.insert(0; $carry_t)
							Else
								$types_c.insert(0; "Variant")
							End if
						End if
					End for

					For ($i; 0; $types_c.length-1)
						$params_o[String($i+1)]:=$types_c[$i]
					End for

					$rest_t:=Substring($line_t; $close_i+1)

					If (Position("->"; $rest_t)=1)
						$rest_t:=Substring($rest_t; 3)
					End if

					If (Length($rest_t)>0)
						$at_i:=Position(":"; $rest_t)

						Case of
							: ($at_i>0)
								$params_o["0"]:=Substring($rest_t; $at_i+1)
							: (Substring($rest_t; 1; 1)="$")
								$params_o["0"]:="Variant"
							Else
								$params_o["0"]:=$rest_t
						End case
					End if
				End if

			: ($isDeclare_b)
				// #DECLARE is the whole story; ignore any classic lines below it.

			: ((Position("C_"; $line_t)=1) && ($open_i>0) && ($close_i>$open_i))
				$command_t:=Uppercase(Substring($line_t; 1; $open_i-1))
				$type_t:=""

				If ($commandTypes_o[$command_t]#Null)  // Not every C_ line is a typing command we know.
					$type_t:=$commandTypes_o[$command_t]
				End if

				$pieces_c:=Split string(Substring($line_t; $open_i+1; $close_i-$open_i-1); ";"; sk ignore empty strings)

				// A first argument that is a method name is a Compiler_ typing entry, not a declaration.
				If ((Length($type_t)>0) && ($pieces_c.length>0) && (Substring(String($pieces_c[0]); 1; 1)="$"))
					For each ($arg_t; $pieces_c)
						$digits_t:=Substring($arg_t; 2)

						If ((Substring($arg_t; 1; 1)="$") && (Length($digits_t)>0) && (String(Num($digits_t))=$digits_t))
							$params_o[$digits_t]:=$type_t
							$declared_b:=True
						End if
					End for each
				End if

			: (Position("var$"; $line_t)=1)
				$at_i:=Position(":="; $line_t)  // Drop an initialiser.

				If ($at_i>0)
					$line_t:=Substring($line_t; 1; $at_i-1)
				End if

				$at_i:=Position(":"; $line_t)

				If ($at_i>0)
					$type_t:=Substring($line_t; $at_i+1)

					For each ($arg_t; Split string(Substring($line_t; 4; $at_i-4); ";"; sk ignore empty strings))
						$digits_t:=Substring($arg_t; 2)

						If ((Substring($arg_t; 1; 1)="$") && (Length($digits_t)>0) && (String(Num($digits_t))=$digits_t))
							$params_o[$digits_t]:=$type_t
							$declared_b:=True
						End if
					End for each
				End if
		End case
	End if
End for each

If ($declared_b)
	For each ($key_t; $params_o)
		If (Num($key_t)>$max_i)
			$max_i:=Num($key_t)
		End if
	End for each

	$raw_c:=New collection

	For ($i; 1; $max_i)
		If ($params_o[String($i)]=Null)
			$raw_c.push("Variant")  // A gap in the numbering.
		Else
			$raw_c.push($params_o[String($i)])
		End if
	End for

	If ($params_o["0"]=Null)  // The return type, last.
		$raw_c.push("")
	Else
		$raw_c.push($params_o["0"])
	End if

	For ($i; 0; $raw_c.length-1)
		$type_t:=$raw_c[$i]

		If ($typeNames_o[Lowercase($type_t)]#Null)
			$raw_c[$i]:=$typeNames_o[Lowercase($type_t)]
		End if
	End for

	$signature_t:="("+$raw_c.slice(0; $max_i).join(";")+")"

	If (Length($raw_c[$max_i])>0)
		$signature_t:=$signature_t+"->"+$raw_c[$max_i]
	End if
End if
