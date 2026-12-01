// ----------------------------------------------------
// Object Method: Fnd_Find_FieldNames_at

// Created by Dave Batton on Jul 14, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $index_i : Integer

$index_i:=Form.Fields.index

If ($index_i>=0)
	If (String(Form.Fields.values[$index_i])="-")  // A separator can't be chosen: go back to the field that was showing.
		Form.Fields.index:=Form.FieldIndex_i
		Form.Fields.currentValue:=Form.Fields.values[Form.FieldIndex_i]

	Else 
		If ($index_i#Form.FieldIndex_i)
			Form.FieldIndex_i:=$index_i
			Fnd_Find_UpdateOperators($index_i; Form)
			HIGHLIGHT TEXT(*; "Fnd_Find_SearchString_t"; 1; 1000)
		End if 
	End if 
End if 
