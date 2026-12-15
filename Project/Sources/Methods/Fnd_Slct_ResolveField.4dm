//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_ResolveField ($field_v : Variant; $caller_t : Text) --> $resolved_o : Object

// Turns what the host passed for a column or a search field into something
//   Fnd_Grid_ColumnDef understands, relative to the table declared with Fnd_Slct_Table.
//   A pointer to a field of that table stays a pointer. A pointer to a field of another
//   table becomes an attribute path through the one direct to-one relation from the
//   declared table to that table, for example "Owner.Full_Name". A path (Text) or an fo_*
//   object is kept as given. Anything else, a field of a table with no such relation or
//   more than one, or no declared table, raises a bug alert naming the caller and gives
//   Null.

// Access: Private

// Parameters:
//   $field_v : Variant : A field pointer, an attribute path or an fo_* object
//   $caller_t : Text : The calling method, for the bug alert

// Returns:
//   $resolved_o : Object : field (pointer, path or object) and label (text for messages); Null if not resolved

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($field_v : Variant; $caller_t : Text)->$resolved_o : Object

var $field_ptr : Pointer
var $declared_t; $target_t; $name_t; $attributeName_t; $relation_t; $label_t : Text
var $fieldNumber_i; $relations_i; $i : Integer
var $dataClass_o; $attribute_o : Object
var $chain_c : Collection
var $broken_b : Boolean

Fnd_Slct_Init

If (Fnd.Slct.tableNum=0)
	Fnd_Gen_BugAlert($caller_t; "Call Fnd_Slct_Table first, to say which table the columns are for.")

Else
	Case of
		: (Value type($field_v)=Is pointer)
			$field_ptr:=$field_v
			If (Is nil pointer($field_ptr))
				Fnd_Gen_BugAlert($caller_t; "A nil pointer is not a field.")

			Else
				$label_t:=Field name($field_ptr)

				If (Table($field_ptr)=Fnd.Slct.tableNum)
					$resolved_o:=New object("field"; $field_ptr; "label"; $label_t)

				Else
					// A field of another table: through the one to-one relation that leads to its table
					$declared_t:=Table name(Fnd.Slct.tableNum)
					$target_t:=Table name(Table($field_ptr))
					$fieldNumber_i:=Field($field_ptr)
					$label_t:="["+$target_t+"]"+$label_t

					$dataClass_o:=ds[$declared_t]
					If ($dataClass_o#Null)
						For each ($name_t; $dataClass_o)
							$attribute_o:=$dataClass_o[$name_t]
							If (($attribute_o.kind="relatedEntity") && ($attribute_o.relatedDataClass=$target_t))
								$relations_i:=$relations_i+1
								$relation_t:=$name_t
							End if
						End for each

						// The attribute is named as ORDA names it, which need not be the field's own name
						For each ($name_t; ds[$target_t])
							$attribute_o:=ds[$target_t][$name_t]
							If (($attribute_o.kind="storage") && (Num($attribute_o.fieldNumber)=$fieldNumber_i))
								$attributeName_t:=$name_t
							End if
						End for each
					End if

					Case of
						: ($relations_i=0)
							Fnd_Gen_BugAlert($caller_t; "["+$declared_t+"] has no to-one relation to ["+$target_t+"], so "+$label_t+" cannot be reached. Pass a path as text.")
						: ($relations_i>1)
							Fnd_Gen_BugAlert($caller_t; "["+$declared_t+"] has more than one relation to ["+$target_t+"], so "+$label_t+" is ambiguous. Pass a path as text.")
						: ($attributeName_t="")
							Fnd_Gen_BugAlert($caller_t; $label_t+" is not a stored attribute.")
						Else
							$resolved_o:=New object("field"; ($relation_t+"."+$attributeName_t); "label"; $label_t)
					End case
				End if
			End if

		: (Value type($field_v)=Is text)
			$label_t:=String($field_v)
			If (Length($label_t)=0)
				Fnd_Gen_BugAlert($caller_t; "An empty path is not a field.")

			Else
				// Fnd_Grid_ColumnDef types an unknown path as text, so the path is followed here
				$broken_b:=False
				If (($label_t#"Formula:@") && (Position("("; $label_t)=0))
					$chain_c:=Split string($label_t; "."; sk ignore empty strings)
					$dataClass_o:=ds[Table name(Fnd.Slct.tableNum)]
					For ($i; 0; $chain_c.length-1)
						If (Not($broken_b))
							$attribute_o:=$dataClass_o[$chain_c[$i]]
							If ($attribute_o=Null)
								$broken_b:=True
							Else
								If ($i<($chain_c.length-1))
									If (Value type($attribute_o.relatedDataClass)=Is text)
										$dataClass_o:=ds[$attribute_o.relatedDataClass]
									Else
										$broken_b:=True
									End if
								End if
							End if
						End if
					End for
				End if

				If ($broken_b)
					Fnd_Gen_BugAlert($caller_t; "\""+$label_t+"\" is not an attribute of ["+Table name(Fnd.Slct.tableNum)+"].")
				Else
					$resolved_o:=New object("field"; $label_t; "label"; $label_t)
				End if
			End if

		: (Value type($field_v)=Is object)
			$resolved_o:=New object("field"; $field_v; "label"; String($field_v.fo_field))

		Else
			Fnd_Gen_BugAlert($caller_t; "Pass a pointer to a field, an attribute path or an fo_* object.")
	End case
End if
