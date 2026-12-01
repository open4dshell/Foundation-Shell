//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_fieldType (Formula or field pointer {; table number}) --> Long

// Pass either the field pointer or a formula to determine
// the field type to include in the display listbox
// Fnd_Out_fieldType(->[Client]ID) --> 9 (Is longint)
// Fnd_Out_fieldType("invoice.client.FirstName") --> 0 (Is alpha field)
// A "Formula: " path gives Is text, or Is picture when the formula returns one
// A formula is read from the table given, or from the output list's table when none is.

// Access: Shared

// Parameters:
//   $theFormula_t : Variant : A field pointer or a valid formula
//   $tableNum_i : Integer : The table the formula starts from (optional)

// Returns:
//   $fieldType_i : Long : Field Type (-1 indicates error)

// Created by Wayne Stewart (2022-04-20)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($theFormula_t : Variant; $tableNum_i : Integer)->$fieldType_i : Integer

var $tableGiven_b : Boolean

$tableGiven_b:=(Count parameters>=2)

If (Not($tableGiven_b))  // A table given means the caller is not the output list, which may never have run
	Fnd_Out_Init
End if


var $currItem_i; $numberOfItems_i; $originalItemCount_i : Integer
var $theAttribute_t; $theDataClass_t : Text
var $relationChain_c : Collection
var $attribute_o : Object

$fieldType_i:=-1  // Assume an error

Case of 
	: (Value type($theFormula_t)=Is pointer)  // This is easiest, although probably not very useful
		$fieldType_i:=Type($theFormula_t->)
		
	: (Value type($theFormula_t)=Is text)  //
		
		If ($theFormula_t="Formula:@") | (Position("("; $theFormula_t)>0)
			// A "Formula: " path or a method()-shaped path isn't a datastore field
			//   path at all, so don't try to resolve it as one.
			$fieldType_i:=Is text
			
			// ...except that a "Formula: " path returning a picture is one (other
			//   types are not promoted, so existing hosts' columns don't change).
			If ($theFormula_t="Formula:@")
				If (Not($tableGiven_b))
					If (Fnd.out.currentTable=0)
						Fnd.out.currentTable:=Table(Fnd_Gen_CurrentTable)
					End if
					$tableNum_i:=Fnd.out.currentTable
				End if
				If (Fnd_Out_FormulaType(Fnd_Text_Trim(Substring($theFormula_t; 9)); ds[Table name($tableNum_i)].all().first())=Is picture)
					$fieldType_i:=Is picture
				End if
			End if

		Else
			// This should have been set outside the method
			If (Not($tableGiven_b))
				If (Fnd.out.currentTable=0)
					Fnd.out.currentTable:=Table(Fnd_Gen_CurrentTable)
				End if
				$tableNum_i:=Fnd.out.currentTable
			End if
			$theDataClass_t:=Table name($tableNum_i)
			
			// Break down the formula
			$relationChain_c:=Split string($theFormula_t; "."; sk ignore empty strings)
			
			$numberOfItems_i:=$relationChain_c.length
			$originalItemCount_i:=$numberOfItems_i
			
			Case of 
				: ($numberOfItems_i=0)  // They must have passed an empty string
					Fnd_Gen_BugAlert("Fnd_Out_fieldType"; "A listbox formula was not passed.")
					
				: ($numberOfItems_i=1)  // They passed a field from this table
					$attribute_o:=ds[$theDataClass_t][$relationChain_c[0]]
					
				: ($numberOfItems_i>1)  // There is a chain of at least one relation specified
					$numberOfItems_i:=$numberOfItems_i-2
					$theDataClass_t:=ds[$theDataClass_t][$relationChain_c[0]].relatedDataClass
					For ($currItem_i; 1; $numberOfItems_i)
						$theDataClass_t:=ds[$theDataClass_t][$relationChain_c[$currItem_i]].relatedDataClass
					End for 
					$theAttribute_t:=$relationChain_c[$numberOfItems_i+1]
					$attribute_o:=ds[$theDataClass_t][$theAttribute_t]
					
			End case 
			
			// A path that doesn't resolve to a real attribute (ds[...][...] gives
			//   Null rather than raising) falls back to Is text instead of reading
			//   Null.fieldType, which is 0 - the same value as Is alpha field.
			If ($originalItemCount_i>=1)
				If ($attribute_o=Null)
					$fieldType_i:=Is text
				Else 
					$fieldType_i:=$attribute_o.fieldType
				End if 
			End if 
			
		End if 
		
End case 
