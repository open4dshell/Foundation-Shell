//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Sort","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Sort_SelectedField ({->field}) --> Pointer

// Allows the developer to set or get the currently selected sort field.
// If a field pointer is specified, this routine will make it the default selection
//   if it's available in the list. If not, nothing changes.

// Access: Shared

// Parameters: 
//   $desiredField_ptr : Pointer : The field to default to (optional)

// Returns: 
//   $selectedField_ptr : Pointer : The selected sort field

// Created by Dave Batton on May 21, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($desiredField_ptr : Pointer)->$selectedField_ptr : Pointer

var $element_i; $i : Integer
var $item_ptr : Pointer

Fnd_Sort_Init

If (Count parameters>=1)
	If (Not(Is nil pointer($desiredField_ptr)))
		$element_i:=-1
		For ($i; 0; (Fnd.Sort.Fields_c.length-1))
			$item_ptr:=Fnd.Sort.Fields_c[$i]
			If (($element_i<0) && ($item_ptr=$desiredField_ptr))
				$element_i:=$i
			End if 
		End for 
		If ($element_i>=0)
			Fnd.Sort.SelectedField_ptr:=Fnd.Sort.Fields_c[$element_i]
		End if 
	End if 
End if 

// Make sure the SelectedField_ptr is available in the
//   currently initialized collection (only if it's been set up).
If (Fnd.Sort.Fields_c.length>0)
	$element_i:=-1
	For ($i; 0; (Fnd.Sort.Fields_c.length-1))
		$item_ptr:=Fnd.Sort.Fields_c[$i]
		If (($element_i<0) && ($item_ptr=Fnd.Sort.SelectedField_ptr))
			$element_i:=$i
		End if 
	End for 
	If ($element_i<0)
		$element_i:=0  // Not found: the first field, as it always was.
	End if 
	Fnd.Sort.SelectedField_ptr:=Fnd.Sort.Fields_c[$element_i]
End if 

$selectedField_ptr:=Fnd.Sort.SelectedField_ptr
