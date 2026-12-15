//%attributes = {"invisible":true,"folder":"Fnd_Grid","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Grid_ColumnDef ($tableNum_i : Integer; $field_v : Variant; $given_o : Object) --> $column_o : Object

// Builds an included list's column definition, in Fnd_Out's fo_* form, from a field
//   pointer, an attribute path or an fo_* object. Whatever is not given defaults by
//   type, as Fnd_Out_AddField does. Returns Null for a field pointer from another
//   table, or a field of a type Fnd_Out cannot show.

// Access: Private

// Parameters:
//   $tableNum_i : Integer : The children's table
//   $field_v : Variant : A field pointer, an attribute path (Text) or an fo_* object
//   $given_o : Object : The settings passed to Fnd_Incl_AddColumn, only those given:
//      width, header, alignment, format, enterable

// Returns:
//   $column_o : Object : The column definition, or Null

// Created by Wayne Stewart (Claude) on 2026-11-29
// Wayne Stewart (Claude), 2026-12-15 - Moved from Fnd_Incl_ColumnDef
// ----------------------------------------------------

#DECLARE($tableNum_i : Integer; $field_v : Variant; $given_o : Object)->$column_o : Object

var $field_ptr : Pointer
var $formula_t; $title_t; $format_t; $key_t : Text
var $type_i : Integer
var $defaults_o : Object
var $valid_b : Boolean

$valid_b:=True

Case of
	: (Value type($field_v)=Is pointer)
		$field_ptr:=$field_v
		$valid_b:=(Table($field_ptr)=$tableNum_i)
		If ($valid_b)
			$formula_t:=Field name($field_ptr)
			$type_i:=Type($field_ptr->)
			$title_t:=Fnd_VS_FieldName($field_ptr)
		End if

	: (Value type($field_v)=Is text)
		$formula_t:=$field_v
		$type_i:=Fnd_Grid_FieldType($formula_t; $tableNum_i)
		$title_t:=Fnd_Grid_FieldName($formula_t; $tableNum_i)

	: (Value type($field_v)=Is object)
		$formula_t:=String($field_v.fo_field)
		If ($field_v.fo_type#Null)
			$type_i:=$field_v.fo_type
		Else
			$type_i:=Fnd_Grid_FieldType($formula_t; $tableNum_i)
		End if
		$title_t:=Fnd_Grid_FieldName($formula_t; $tableNum_i)

	Else
		$valid_b:=False
End case

If ($valid_b)
	$valid_b:=(($type_i=Is alpha field) | ($type_i=Is text) | ($type_i=Is integer) | ($type_i=Is longint) | ($type_i=Is real) | ($type_i=Is boolean) | ($type_i=Is date) | ($type_i=Is time) | ($type_i=Is picture))
End if

If ($valid_b)
	If ($given_o.format#Null)
		$format_t:=String($given_o.format)
	End if
	$defaults_o:=Fnd_Grid_ColumnDefaults($type_i; $format_t)

	$column_o:=New object
	$column_o.fo_field:=$formula_t
	$column_o.fo_type:=$type_i
	$column_o.fo_title:=Choose($given_o.header#Null; String($given_o.header); $title_t)
	$column_o.fo_width:=Choose(Num($given_o.width)#0; Num($given_o.width); $defaults_o.width)
	$column_o.fo_maxWidth:=32000
	$column_o.fo_style:=Plain
	$column_o.fo_visible:=True
	$column_o.fo_enterable:=Bool($given_o.enterable)

	Case of
		: ($given_o.alignment#Null)
			$column_o.fo_hAlign:=Num($given_o.alignment)
		: ($defaults_o.alignment#Null)
			$column_o.fo_hAlign:=$defaults_o.alignment
		Else
			$column_o.fo_hAlign:=Align left
	End case

	// As in Fnd_Out_AddField: a date, time or picture format is a format constant
	If (($type_i=Is date) | ($type_i=Is time) | ($type_i=Is picture))
		$column_o.fo_format:=Num($defaults_o.format)
	Else
		$column_o.fo_format:=$defaults_o.format
	End if

	// An fo_* object's own settings win over the defaults
	If (Value type($field_v)=Is object)
		For each ($key_t; $field_v)
			$column_o[$key_t]:=$field_v[$key_t]
		End for each
		$column_o.fo_field:=$formula_t
		$column_o.fo_type:=$type_i
	End if
End if
