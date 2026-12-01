// ----------------------------------------------------
// Form Method: Fnd_Rec_Modify

// Created by Dave Batton on Dec 4, 2005
// Mod by Wayne Stewart, 2023-07-26 - Call Fnd_Loc_FixLabelWidths directly without checking if available
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $field_ptr; $table_ptr; $nil_ptr : Pointer
var $index_i; $valueIndex_i; $width_i; $height_i; $left_i; $top_i; $right_i; $bottom_i; $newRight_i; $newLeft_i; $difference_i; $longest_i : Integer
var $name_t : Text
var $labels_c; $fields_c : Collection

Case of 
	: (Form event code=On Load)
		$table_ptr:=Fnd.Rec.Table_ptr
		Form.Label_t:=Fnd_Gen_GetString("Fnd_Rec"; "ModDialogTitle"; String(Records in selection($table_ptr->)); Fnd.Rec.TableName_t)
		
		Form.FieldNameLabel_t:=Fnd_Gen_GetString("Fnd_Rec"; "ModFieldNameLabel")
		Form.NewValueLabel_t:=Fnd_Gen_GetString("Fnd_Rec"; "ModNewValueLabel")
		
		// Size the labels to their text and move the objects beside them along
		//   (what Fnd_Loc_FixLabelWidths does for variables).
		$labels_c:=New collection("Fnd_Rec_FieldNameLabel_t"; "Fnd_Rec_NewValueLabel_t")
		$fields_c:=New collection("Fnd_Rec_FieldNames_at"; "Fnd_Rec_Values_at"; "Fnd_Rec_Value_t")
		
		$longest_i:=0
		For each ($name_t; $labels_c)
			OBJECT GET BEST SIZE(*; $name_t; $width_i; $height_i)
			If ($width_i>$longest_i)
				$longest_i:=$width_i
			End if 
		End for each 
		
		OBJECT GET COORDINATES(*; $labels_c[0]; $left_i; $top_i; $right_i; $bottom_i)
		$newRight_i:=$left_i+$longest_i
		$difference_i:=$newRight_i-$right_i
		
		For each ($name_t; $labels_c)
			OBJECT GET COORDINATES(*; $name_t; $left_i; $top_i; $right_i; $bottom_i)
			OBJECT MOVE(*; $name_t; $left_i; $top_i; $newRight_i; $bottom_i; *)  // Apply the new right.
		End for each 
		
		OBJECT GET COORDINATES(*; $fields_c[0]; $left_i; $top_i; $right_i; $bottom_i)
		$newLeft_i:=$left_i+$difference_i
		
		For each ($name_t; $fields_c)
			OBJECT GET COORDINATES(*; $name_t; $left_i; $top_i; $right_i; $bottom_i)
			OBJECT MOVE(*; $name_t; $newLeft_i; $top_i; $right_i; $bottom_i; *)  // Apply the new left.
		End for each 
		OBJECT MOVE(*; "Fnd_Rec_Value_t"; 4; 0)  // A minor visual adjustment.
		
		Fnd_Rec_SizeArrayObject($nil_ptr; Align left; "Fnd_Rec_FieldNames_at")
		Fnd_Rec_SizeArrayObject($nil_ptr; Align left; "Fnd_Rec_Values_at")
		
		$index_i:=Form.Fields.index
		If (($index_i<0) | ($index_i>=Fnd.Rec.FieldNames_c.length))
			$index_i:=0
		End if 
		Form.Fields.index:=$index_i
		If (Fnd.Rec.FieldNames_c.length>0)
			Form.Fields.currentValue:=Fnd.Rec.FieldNames_c[$index_i]
		End if 
		
		$valueIndex_i:=Form.Values.index
		If (($valueIndex_i<0) | ($valueIndex_i>=Fnd.Rec.Values_c.length))
			$valueIndex_i:=0
		End if 
		Form.Values.index:=$valueIndex_i
		Form.Values.currentValue:=Fnd.Rec.Values_c[$valueIndex_i]
		
		$field_ptr:=Fnd.Rec.Fields_c[$index_i]
		Case of 
			: (Type($field_ptr->)=Is boolean)
				OBJECT SET VISIBLE(*; "Fnd_Rec_Value_t"; False)
				
			Else 
				OBJECT SET VISIBLE(*; "Fnd_Rec_Values_at"; False)
		End case 
		
		
		// Set or hide the Formula Editor button.
		If (Fnd.Rec.EditorButtonLabel_t="")
			OBJECT SET VISIBLE(*; "Fnd_Rec_EditorButton_i"; False)
		Else 
			Fnd_Gen_ButtonText("Fnd_Rec_EditorButton_i"; Fnd.Rec.EditorButtonLabel_t; Align left)
		End if 
		
		// Localize the OK and Cancel buttons.
		Fnd_Gen_ButtonText("Fnd_Rec_OKButton_i"; Fnd_Gen_GetString("Fnd_Rec"; "ModOKButton"); Align right; "Fnd_Rec_CancelButton_i")
		Fnd_Gen_ButtonText("Fnd_Rec_CancelButton_i"; Fnd_Gen_GetString("Fnd_Rec"; "ModCancelButton"); Align right)
End case 

If ((Form event code=On Load) | (Form event code=On Clicked) | (Form event code=On Data Change))
	$field_ptr:=Fnd.Rec.Fields_c[Form.Fields.index]
	Form.Formula_t:="["+Table name($field_ptr)+"]"+Field name($field_ptr)+":="
	Case of 
		: ((Type($field_ptr->)=Is text) | (Type($field_ptr->)=Is alpha field))
			Form.Formula_t:=Form.Formula_t+Char(Double quote)+Form.Value_t+Char(Double quote)
		: (Type($field_ptr->)=Is date)
			Form.Formula_t:=Form.Formula_t+"!"+Form.Value_t+"!"
		: (Type($field_ptr->)=Is time)
			Form.Formula_t:=Form.Formula_t+"?"+Form.Value_t+"?"
		: ((Type($field_ptr->)=Is integer) | (Type($field_ptr->)=Is longint) | (Type($field_ptr->)=Is real))
			Form.Formula_t:=Form.Formula_t+Form.Value_t
		: (Type($field_ptr->)=Is boolean)
			If (Form.Values.index=0)
				Form.Formula_t:=Form.Formula_t+Command name(214)  //214=TRUE
			Else 
				Form.Formula_t:=Form.Formula_t+Command name(215)  //215=FALSE
			End if 
		Else 
			Fnd_Gen_BugAlert(Current method name; "Unable to handle a field of type "+String(Type($field_ptr->))+".")
	End case 
	
End if 
