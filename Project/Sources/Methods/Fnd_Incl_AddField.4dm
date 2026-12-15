//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_AddField ($field_v : Variant {; $width_i : Integer {; $header_t : Text {; $alignment_i : Integer {; $format_t : Text {; $enterable_b : Boolean}}}}})

// Adds a column to the included list chosen with Fnd_Incl_Table. It is
//   Fnd_Incl_AddColumn without the list's name, and takes the same field forms and
//   options, the same as Fnd_Out_AddField and Fnd_Slct_AddField. A column already in the
//   list is left as it is, so the same calls can run at On Load for every record.

// The field is one of:

// 1. A pointer to a field of the list's table: ->[Assignment]role
// 2. A pointer to a field of another table: ->[Project]name. It is reached through the
//    one direct to-one relation from the list's table to that one, so the column is
//    "project.name". With no such relation, or more than one, a bug alert says so;
//    pass a path instead.
// 3. An attribute path as text, from the list's table: "project.name"
// 4. An fo_* column object, as Fnd_Out_AddField takes, plus fo_enterable.

// With no list chosen, a bug alert asks for Fnd_Incl_Table first.

// ```
//   Fnd_Incl_Table(->[Assignment])
//   Fnd_Incl_AddField(->[Assignment]role; 120)
//   Fnd_Incl_AddField(->[Project]name; 170; "Project")
//   Fnd_Incl_AddField(->[Assignment]hours; 70; ""; Align right; ""; True)
// ```

// Access: Shared

// Parameters:
//   $field_v : Variant : A field pointer, an attribute path or an fo_* object
//   $width_i : Integer : The column width (optional; 0 for the default)
//   $header_t : Text : The column header (optional)
//   $alignment_i : Integer : The alignment: Align left, Align center or Align right (optional)
//   $format_t : Text : The display format; String(<constant>) for a date, time or picture (optional)
//   $enterable_b : Boolean : Can the column be typed into? (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($field_v : Variant; $width_i : Integer; $header_t : Text; $alignment_i : Integer; $format_t : Text; $enterable_b : Boolean)

var $numberOfParameters_i : Integer
var $list_t : Text
var $field_ptr : Pointer
var $state_o; $related_o : Object
var $passed_v : Variant
var $ready_b : Boolean

Fnd_Incl_Init

$numberOfParameters_i:=Count parameters
$list_t:=String(Fnd.Incl.currentList)

If (Length($list_t)>0)
	$state_o:=Fnd_Incl_List($list_t)
End if

If ($state_o=Null)
	Fnd_Gen_BugAlert("Fnd_Incl_AddField"; "Call Fnd_Incl_Table first, to say which list the columns are for.")

Else
	$passed_v:=$field_v
	$ready_b:=True

	If (Value type($field_v)=Is pointer)
		$field_ptr:=$field_v
		If (Not(Is nil pointer($field_ptr)))
			If (Table($field_ptr)#Num($state_o.tableNum))
				// A field of another table: through the one to-one relation that leads to its table
				$related_o:=Fnd_Grid_RelatedPath(String($state_o.dataClass); $field_ptr)
				If (Length($related_o.path)>0)
					$passed_v:=$related_o.path
				Else
					$ready_b:=False
					Fnd_Gen_BugAlert("Fnd_Incl_AddField"; $related_o.reason)
				End if
			End if
		End if
	End if

	If ($ready_b)
		Case of
			: ($numberOfParameters_i<=1)
				Fnd_Incl_AddColumn($list_t; $passed_v)
			: ($numberOfParameters_i=2)
				Fnd_Incl_AddColumn($list_t; $passed_v; $width_i)
			: ($numberOfParameters_i=3)
				Fnd_Incl_AddColumn($list_t; $passed_v; $width_i; $header_t)
			: ($numberOfParameters_i=4)
				Fnd_Incl_AddColumn($list_t; $passed_v; $width_i; $header_t; $alignment_i)
			: ($numberOfParameters_i=5)
				Fnd_Incl_AddColumn($list_t; $passed_v; $width_i; $header_t; $alignment_i; $format_t)
			Else
				Fnd_Incl_AddColumn($list_t; $passed_v; $width_i; $header_t; $alignment_i; $format_t; $enterable_b)
		End case
	End if
End if
