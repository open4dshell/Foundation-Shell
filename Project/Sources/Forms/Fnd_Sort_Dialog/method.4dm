// ----------------------------------------------------
// Form Method: [Fnd_Sort].Fnd_Sort_Dialog

// Created by Dave Batton on Dec 23, 2003
// Modified by Dave Batton on May 21, 2004
//   Now sets the default field based on the value of Fnd_Sort_SelectedField_ptr
//   and sets the sort direction based on the Fnd_Sort_SelectedDirection_i value.
//   Localized the form objects.
// Modified by Dave Batton on Aug 2, 2004
//   Now lets the Fnd_Gen_ButtonText handle moving the Cancel button.
// Modified by Dave Batton on Nov 8, 2004
//   Uses the sort field stored to the user's preferences file if another field wasn't specified.
//   The Fnd_VS component is now optional.
// Modified by Dave Batton on Nov 22, 2004
//   The Fnd_Loc component is no longer required.
// Modified by Dave Batton on Feb 18, 2006
//   Removed an extra unused parameter.
// Mod by Wayne Stewart, (2021-04-13) - Removed call to Fnd_Gen_ComponentAvailable("Fnd_Loc")
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $sortFieldName_t : Text
var $i; $index_i; $left_i; $top_i; $right_i; $bottom_i; $width_i; $height_i; $newRight_i; $difference_i : Integer
var $item_ptr : Pointer

Case of 
	: (Form event code=On Load)
		Form.Label_t:=Fnd_Gen_GetString("Fnd_Sort"; "SortDialogLabel"; Fnd.Sort.TableName_t)
		
		// Widen the label to fit its text and move the drop-down along (what Fnd_Loc_FixLabelWidths does for variables).
		OBJECT GET BEST SIZE(*; "Fnd_Sort_Label_t"; $width_i; $height_i)
		OBJECT GET COORDINATES(*; "Fnd_Sort_Label_t"; $left_i; $top_i; $right_i; $bottom_i)
		$newRight_i:=$left_i+$width_i
		$difference_i:=$newRight_i-$right_i
		OBJECT MOVE(*; "Fnd_Sort_Label_t"; $left_i; $top_i; $newRight_i; $bottom_i; *)
		OBJECT GET COORDINATES(*; "Fnd_Sort_FieldNames_at"; $left_i; $top_i; $right_i; $bottom_i)
		OBJECT MOVE(*; "Fnd_Sort_FieldNames_at"; $left_i+$difference_i; $top_i; $right_i; $bottom_i; *)
		
		Fnd_Gen_ButtonText("Fnd_Sort_AscendingButton_i"; Fnd_Gen_GetString("Fnd_Sort"; "AscendingButton"); Align center)
		Fnd_Gen_ButtonText("Fnd_Sort_DescendingButton_i"; Fnd_Gen_GetString("Fnd_Sort"; "DescendingButton"); Align center)
		
		Fnd_Gen_ButtonText("Fnd_Sort_OKButton_i"; Fnd_Gen_GetString("Fnd_Sort"; "SortButton"); Align right; "Fnd_Sort_CancelButton_i")  // DB040802
		Fnd_Gen_ButtonText("Fnd_Sort_CancelButton_i"; Fnd_Gen_GetString("Fnd_Sort"; "CancelButton"); Align right)
		
		//DB041108 -  If no sort field has been specified, try getting it from the user preferences file.
		$index_i:=-1
		If (Fnd.Sort.SelectedField_ptr=Null)  // A nil pointer is held as Null on an object
			$sortFieldName_t:=Fnd_Sort_PrefsGet("Fnd_Sort: "+Fnd.Sort.TableName_t+" Sort Field")
			$index_i:=Fnd.Sort.FieldNames_c.indexOf($sortFieldName_t)  // DB041108
		Else 
			For ($i; 0; (Fnd.Sort.Fields_c.length-1))  // DB040521
				$item_ptr:=Fnd.Sort.Fields_c[$i]
				If (($index_i<0) && ($item_ptr=Fnd.Sort.SelectedField_ptr))
					$index_i:=$i
				End if 
			End for 
		End if 
		If ($index_i<0)
			$index_i:=0  // Not found: the first field, as it always was.
		End if 
		Form.Fields.index:=$index_i
		If (Fnd.Sort.FieldNames_c.length>0)
			Form.Fields.currentValue:=Fnd.Sort.FieldNames_c[$index_i]
		End if 
		
		// DB041108 - If no direction has been specified, try getting it from the user prefernces file.
		If (Fnd.Sort.Direction_i=0)
			If (Fnd_Sort_PrefsGet("Fnd_Sort: "+Fnd.Sort.TableName_t+" Sort Order")="Descending")  // DB060218
				Fnd.Sort.Direction_i:=-1
			Else 
				Fnd.Sort.Direction_i:=1
			End if 
		End if 
		
		Form.ascending:=Num(Fnd.Sort.Direction_i=1)  // DB040521
		Form.descending:=Num(Fnd.Sort.Direction_i=-1)  // DB040521
End case 
