//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_FormulaToOrda ($inFormula_t : Text; $inTableNumber_i : Integer) --> $status_o : Object

// Turns a formula written the classic way - what EDIT FORMULA hands back,
//   "[LineItems]Quantity*[Products]ListPrice" - into one a list column can
//   use, where every row is an entity: "This.Quantity*This.product.ListPrice".
//   A field of the list's own table becomes This.<field>; a field of another
//   table becomes the shortest relation path to that table that
//   Fnd_Out_CandidateColumns offers. The result is then checked with
//   Parse formula.

// Fails, with a message fit to show the user, when the formula names a
//   table or field that doesn't exist, a table the list can't reach through
//   its relations, or when Parse formula rejects the result.

// Access: Private

// Parameters:
//   $inFormula_t : Text : The formula, with [Table]Field references
//   $inTableNumber_i : Integer : The list's own table

// Returns:
//   $status_o : Object : success (Boolean), formula (Text - the translated
//               formula), error (Text - empty on success)

// Created by Wayne Stewart (Claude) on 2026-09-20
// ----------------------------------------------------

#DECLARE($inFormula_t : Text; $inTableNumber_i : Integer)->$status_o : Object

var $paths_o : Object
var $group_t; $hop_t; $dataClass_t; $result_t; $tableName_t; $fieldName_t; $candidateName_t; $parseError_t; $oldHandler_t : Text
var $position_i; $close_i; $length_i; $tableNumber_i; $table_i; $field_i; $lastTable_i; $lastField_i : Integer

$status_o:=New object("success"; False; "formula"; ""; "error"; "")

//MARK:- Which path reaches each table

$paths_o:=New object
$paths_o[Table name($inTableNumber_i)]:="This"

For each ($group_t; Fnd_Out_CandidateColumns($inTableNumber_i).distinct("group"))

	If ($group_t#"") && ($group_t#"~@")

		$dataClass_t:=Table name($inTableNumber_i)
		For each ($hop_t; Split string($group_t; "."))
			$dataClass_t:=ds[$dataClass_t][$hop_t].relatedDataClass
		End for each

		// Fewest hops wins when two paths reach the same table
		If ($paths_o[$dataClass_t]=Null) || (Split string($group_t; ".").length<(Split string($paths_o[$dataClass_t]; ".").length-1))
			$paths_o[$dataClass_t]:="This."+$group_t
		End if

	End if

End for each

//MARK:- Replace each [Table]Field

$result_t:=""
$position_i:=1
$length_i:=Length($inFormula_t)

While ($position_i<=$length_i) & ($status_o.error="")

	Case of
		: ($inFormula_t[[$position_i]]#"[")
			$result_t:=$result_t+$inFormula_t[[$position_i]]
			$position_i:=$position_i+1

		: ($position_i<$length_i) && ($inFormula_t[[$position_i+1]]="[")  // "[[" is a character reference, not a table
			$result_t:=$result_t+"[["
			$position_i:=$position_i+2

		Else

			$close_i:=Position("]"; $inFormula_t; $position_i)
			$tableName_t:=Substring($inFormula_t; $position_i+1; $close_i-$position_i-1)

			$tableNumber_i:=0
			$lastTable_i:=Fnd_Shell_CommandWrapper("Get last table number")  // renamed in 20 R10 / 21
			For ($table_i; 1; $lastTable_i)
				If (Is table number valid($table_i)) && (Table name($table_i)=$tableName_t)
					$tableNumber_i:=$table_i
				End if
			End for

			// The longest field name that fits, since a field name may contain
			//   spaces and one may begin with another ("Product", "Product_ID").
			$fieldName_t:=""
			If ($tableNumber_i#0)
				$lastField_i:=Fnd_Shell_CommandWrapper("Get last field number"; Table($tableNumber_i))
				For ($field_i; 1; $lastField_i)
					If (Is field number valid($tableNumber_i; $field_i))
						$candidateName_t:=Field name($tableNumber_i; $field_i)
						If (Substring($inFormula_t; $close_i+1; Length($candidateName_t))=$candidateName_t) && (Length($candidateName_t)>Length($fieldName_t))
							$fieldName_t:=$candidateName_t
						End if
					End if
				End for
			End if

			Case of
				: ($close_i=0) | ($tableNumber_i=0)
					$status_o.error:="The formula refers to a table that doesn't exist: "+Substring($inFormula_t; $position_i; 40)

				: ($fieldName_t="")
					$status_o.error:="The formula refers to ["+$tableName_t+"] without one of its fields."

				: ($paths_o[Table name($tableNumber_i)]=Null)
					$status_o.error:="["+$tableName_t+"] can't be reached from this list, so its fields can't be used here."

				Else
					If (Match regex("[A-Za-z_][A-Za-z0-9_]*"; $fieldName_t))
						$result_t:=$result_t+$paths_o[Table name($tableNumber_i)]+"."+$fieldName_t
					Else
						$result_t:=$result_t+$paths_o[Table name($tableNumber_i)]+"[\""+$fieldName_t+"\"]"  // A name with a space in it
					End if
					$position_i:=$close_i+1+Length($fieldName_t)

			End case

	End case

End while

//MARK:- Check the result

If ($status_o.error="")

	$parseError_t:=""
	$oldHandler_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	$result_t:=Parse formula($result_t; 0; $parseError_t)
	ON ERR CALL($oldHandler_t)

	If ($parseError_t="")
		$status_o.success:=True
		$status_o.formula:=$result_t
	Else
		$status_o.error:="The formula isn't valid: "+$parseError_t
	End if

End if
