//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_AddColumn ($list_t : Text; $field_v : Variant {; $width_i : Integer {; $header_t : Text {; $alignment_i : Integer {; $format_t : Text {; $enterable_b : Boolean}}}}})

// Adds a column to an included list, after Fnd_Incl_Attach. A column already in the list
//   is left as it is, so the same calls can run at On Load for every record.

// Fnd_Incl_Table followed by Fnd_Incl_AddField does the same without naming the list in
//   every call, and is the form shared with Fnd_Out and Fnd_Slct. This method stays.

// The field is one of:
//   - a field pointer from the children's table;
//   - an attribute path as text, from the children's dataclass, which may cross a
//     relation ("project.name");
//   - an object using Fnd_Out_AddField's fo_* properties, plus fo_enterable.

// Header, width, alignment and format default by type, as Fnd_Out_AddField's do. A width of
//   0 uses the default. The last column widens to fill the listbox; columns wider than
//   the listbox scroll sideways. Where the user has a saved layout for the list, the
//   column takes the saved width and its place in the saved order.

// Only a column of the children's own attribute can be enterable: one across a relation
//   or a formula is always read-only, as is every column of a self-join.

// Access: Shared

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name
//   $field_v : Variant : A field pointer, an attribute path or an fo_* object
//   $width_i : Integer : The column width (optional)
//   $header_t : Text : The column header (optional)
//   $alignment_i : Integer : The alignment: Align left, Align center or Align right (optional)
//   $format_t : Text : The display format; String(<constant>) for a date, time or picture (optional)
//   $enterable_b : Boolean : Can the column be typed into? (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($list_t : Text; $field_v : Variant; $width_i : Integer; $header_t : Text; $alignment_i : Integer; $format_t : Text; $enterable_b : Boolean)

var $numberOfParameters_i : Integer
var $given_o : Object

Fnd_Incl_Init

$numberOfParameters_i:=Count parameters

If (Fnd_Incl_List($list_t)=Null)
	Fnd_Gen_BugAlert("Fnd_Incl_AddColumn"; "Call Fnd_Incl_Attach for "+$list_t+" before adding its columns.")

Else
	$given_o:=New object
	If ($numberOfParameters_i>=3)
		$given_o.width:=$width_i
	End if
	If (($numberOfParameters_i>=4) && ($header_t#""))
		$given_o.header:=$header_t
	End if
	If ($numberOfParameters_i>=5)
		$given_o.alignment:=$alignment_i
	End if
	If (($numberOfParameters_i>=6) && ($format_t#""))
		$given_o.format:=$format_t
	End if
	If ($numberOfParameters_i>=7)
		$given_o.enterable:=$enterable_b
	End if

	Case of
		: (Fnd_Incl_InSubform($list_t))
			Fnd_Incl_AddColumnIn($list_t; $field_v; $given_o)

		: (Fnd_Incl_List($list_t).pending#Null)  // Its subform is on a page not shown yet
			Fnd_Incl_List($list_t).pending.added.push(New object("field"; $field_v; "given"; $given_o))

		Else
			EXECUTE METHOD IN SUBFORM($list_t; "Fnd_Incl_AddColumnIn"; *; $list_t; $field_v; $given_o)
	End case
End if
