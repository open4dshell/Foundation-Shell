//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_AddField ($field_v : Variant {; $width_i : Integer {; $header_t : Text {; $alignment_i : Integer {; $format_t : Text}}}})

// Adds a column to the next Select dialog, after Fnd_Slct_Table. Call it once for each
//   column, in the order they are to appear. The parameters after the first are the
//   same as Fnd_Out_AddField's: the width, the header, the alignment and the format. A
//   width of 0, an empty header and an empty format take the defaults for the field's
//   type.

// The field is one of:

// 1. A pointer to a field of the declared table: ->[Invoice]Number
// 2. A pointer to a field of another table: ->[Customer]Name. It is reached through
//    the one direct to-one relation from the declared table to that one, so
//    the column is "Customer.Name". With no such relation, or more than one, a bug
//    alert says so; pass a path instead.
// 3. An attribute path as text, for a field reached through relations: "Owner.Full_Name"
// 4. An fo_* column object, as Fnd_Out_AddField takes. Its own settings win.

// A field a list cannot show raises a bug alert and adds no column. The format of a
//   date, time or picture column is the format constant as text, as number text or as
//   Char(constant); a number format is its text.

// ```
//   Fnd_Slct_Table(->[Invoice])
//   Fnd_Slct_AddField(->[Invoice]Number; 80; "Invoice no.")
//   Fnd_Slct_AddField(->[Customer]Name)
//   Fnd_Slct_AddField("Customer.Region.Name"; 120)
//   Fnd_Slct_AddField(->[Invoice]Date; 90; ""; Align center; String(Internal date short))
// ```

// Access: Shared

// Parameters:
//   $field_v : Variant : A field pointer, an attribute path or an fo_* object
//   $width_i : Integer : The column width (optional; 0 for the default)
//   $header_t : Text : The column header (optional; default the field's virtual-structure name)
//   $alignment_i : Integer : The column alignment (optional)
//   $format_t : Text : The display format (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($field_v : Variant; $width_i : Integer; $header_t : Text; $alignment_i : Integer; $format_t : Text)

var $numberOfParameters_i : Integer
var $resolved_o; $given_o; $column_o : Object

Fnd_Slct_Init

$numberOfParameters_i:=Count parameters

$resolved_o:=Fnd_Slct_ResolveField($field_v; "Fnd_Slct_AddField")

If ($resolved_o#Null)
	$given_o:=New object

	If (($numberOfParameters_i>=2) && ($width_i#0))
		$given_o.width:=$width_i
	End if
	If (($numberOfParameters_i>=3) && (Length($header_t)>0))
		$given_o.header:=$header_t
	End if
	If ($numberOfParameters_i>=4)
		$given_o.alignment:=$alignment_i
	End if
	If (($numberOfParameters_i>=5) && (Length($format_t)>0))  // Not #"": Char(constant) is a control character
		$given_o.format:=$format_t
	End if

	$column_o:=Fnd_Grid_ColumnDef(Fnd.Slct.tableNum; $resolved_o.field; $given_o)

	If ($column_o=Null)
		Fnd_Gen_BugAlert("Fnd_Slct_AddField"; "The Select window cannot show "+$resolved_o.label+": it is not a field of ["+Table name(Fnd.Slct.tableNum)+"] of a type a list can show.")
	Else
		Fnd.Slct.columns.push(New object("field"; $resolved_o.field; "given"; $given_o))
	End if
End if
