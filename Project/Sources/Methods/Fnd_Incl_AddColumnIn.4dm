//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_AddColumnIn ($list_t : Text; $field_v : Variant; $given_o : Object)

// The part of Fnd_Incl_AddColumn that runs in the list's subform: resolves the column,
//   places and sizes it from the user's saved layout, and inserts it. A column already in
//   the list is left as it is. Shared only because EXECUTE METHOD IN SUBFORM requires it.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name
//   $field_v : Variant : A field pointer, an attribute path or an fo_* object
//   $given_o : Object : width, header, alignment, format and enterable, those given

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($list_t : Text; $field_v : Variant; $given_o : Object)

var $position_i : Integer
var $state_o; $column_o : Object
var $saved_c : Collection

Fnd_Incl_Init

$state_o:=Fnd_Incl_List($list_t)

If ($state_o=Null)
	Fnd_Gen_BugAlert("Fnd_Incl_AddColumn"; "Call Fnd_Incl_Attach for "+$list_t+" before adding its columns.")

Else
	$column_o:=Fnd_Incl_ColumnDef($state_o.tableNum; $field_v; $given_o)

	Case of
		: ($column_o=Null)
			Fnd_Gen_BugAlert("Fnd_Incl_AddColumn"; "The list "+$list_t+" cannot show that column: it is not a field of ["+$state_o.dataClass+"] of a type a list can show.")

		: ($state_o.columns.query("fo_field = :1"; $column_o.fo_field).length>0)
			// Already there

		Else
			Case of
				: ($state_o.selfJoin)
					$column_o.fo_enterable:=False  // A list of the form's own table is read-only
				: (($column_o.fo_field="Formula:@") | (Position("."; $column_o.fo_field)>0))
					$column_o.fo_enterable:=False  // Only the children's own attributes are typed into: a related one would save another table's record
			End case

			// The user's saved layout, when there is one, places the column and sizes it
			$position_i:=$state_o.columns.length+1
			If ($state_o.layout#Null)
				$saved_c:=$state_o.layout.columns.query("field = :1"; $column_o.fo_field)
				If ($saved_c.length>0)
					If (Num($saved_c[0].width)>0)
						$column_o.fo_width:=Num($saved_c[0].width)
					End if
				End if
				$position_i:=Fnd_Incl_LayoutPosition($state_o.columns; $state_o.layout.columns; $column_o.fo_field)
			End if

			$state_o.columns.insert($position_i-1; $column_o)
			Fnd_Incl_InsertColumn($list_t; $column_o; $position_i)
			Fnd_Incl_FillLastColumn($list_t)
	End case
End if
