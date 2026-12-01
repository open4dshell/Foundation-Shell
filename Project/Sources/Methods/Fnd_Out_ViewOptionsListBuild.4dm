//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsListBuild

// Fills the Show Columns hierarchical listbox ("lb_columns" on
//   Fnd_Out_ViewOptionsList) from Form.candidates and Form.state. Runs in
//   the palette's own form context, from Fnd_Out_ViewOptionsRedraw.

// One array row per non-header candidate, in candidate order (already
//   grouped by Fnd_Out_CandidateColumns):
//     col_section          - hierarchy level 1: the section - the table's own
//                            name for its own columns, the relation's name
//                            for a relation's
//     col_name             - hierarchy level 2: the column's label
//     Form.voBlocks        - (collection, not displayed) the block key ("~own~", "~custom~", a relation name, "~other~"); row n is [n-1]
//     col_visible          - fo_visible (the visibility checkbox column)
//     col_offer            - offered (the developer-mode checkbox column)
//     Form.voIndexes       - (collection, not displayed) index back into Form.candidates; row n is [n-1]
//     lb_columns           - the listbox's own variable: the highlighted rows
//     col_style            - row style: Italic for a calculated column
//                            (isFormula, so every Custom Columns row), Plain otherwise
//   These are dynamic (form-object) variables, not process arrays: each is
//   reached with OBJECT Get pointer(Object named; ...). col_style is a hidden
//   Longint column whose array is attached as the row-style array.
//   Header candidates are not rows themselves. The own table's rows carry
//   group "" but their header carries "~own~"; both map to the "~own~" block.

// Every row is the same depth (2) on purpose. 20.8 draws an empty hierarchy
//   level as a blank break row (tried 2026-09-17), so the table's own columns
//   sit in a section of their own, at the same level as the relations.

// Then applies Form.state.collapsed: everything is expanded first, and a
//   section is collapsed when the saved state says so - or, with nothing
//   saved, when it is a relation (relations closed by default, the own
//   fields, Custom Columns and Other Columns open). The offer column is shown only in
//   developer mode.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-17
//     FND-72 hierarchical listbox variant
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()

var $candidate_o; $collapsed_o; $firstRows_o : Object
var $index_i : Integer
var $section_ptr; $name_ptr; $visible_ptr; $offer_ptr; $selected_ptr; $style_ptr : Pointer
var $block_t; $section_t : Text
var $collapsed_b : Boolean

$section_ptr:=OBJECT Get pointer(Object named; "col_section")
$name_ptr:=OBJECT Get pointer(Object named; "col_name")
$visible_ptr:=OBJECT Get pointer(Object named; "col_visible")
$offer_ptr:=OBJECT Get pointer(Object named; "col_offer")
$selected_ptr:=OBJECT Get pointer(Object named; "lb_columns")
$style_ptr:=OBJECT Get pointer(Object named; "col_style")

ARRAY TEXT($section_ptr->; 0)
ARRAY TEXT($name_ptr->; 0)
Form.voBlocks:=New collection
ARRAY BOOLEAN($visible_ptr->; 0)
ARRAY BOOLEAN($offer_ptr->; 0)
Form.voIndexes:=New collection
ARRAY LONGINT($style_ptr->; 0)
LISTBOX SET ARRAY(*; "lb_columns"; lk style array; $style_ptr)

// Set here as well as in the form JSON: the hierarchy is what turns the
//   level columns into break rows with disclosure triangles and indents the
//   names beneath them.
ARRAY POINTER($hierarchy_aptr; 2)
$hierarchy_aptr{1}:=$section_ptr
$hierarchy_aptr{2}:=$name_ptr
// col_name stays hidden in the form: a hierarchy draws every level in the first column
//   (col_section), so a visible col_name would show each name a second time beside it.
LISTBOX SET HIERARCHY(*; "lb_columns"; True; $hierarchy_aptr)

$firstRows_o:=New object

For ($index_i; 0; Form.candidates.length-1)

	$candidate_o:=Form.candidates[$index_i]

	If (Not(Bool($candidate_o.isHeader)))

		$block_t:=Choose($candidate_o.group=""; "~own~"; $candidate_o.group)

		Case of
			: ($block_t="~own~")
				$section_t:=Form.state.tableName
			: ($block_t="~custom~")
				$section_t:="Custom Columns"
			: ($block_t="~other~")
				$section_t:="Other Columns"
			Else
				$section_t:=Replace string(Fnd_Text_Capitalize($block_t); "."; " › ")  // "invoice.contact" reads "Invoice › Contact"
		End case

		APPEND TO ARRAY($section_ptr->; $section_t)
		APPEND TO ARRAY($name_ptr->; $candidate_o.fo_title)
		Form.voBlocks.push($block_t)
		APPEND TO ARRAY($visible_ptr->; Bool($candidate_o.fo_visible))
		APPEND TO ARRAY($offer_ptr->; Choose(Value type($candidate_o.offered)=Is boolean; $candidate_o.offered; True))  // Offered unless a rule hid it
		Form.voIndexes.push($index_i)
		APPEND TO ARRAY($style_ptr->; Choose(Bool($candidate_o.isFormula); Italic; Plain))  // A calculated column reads in italics

		If ($firstRows_o[$block_t]=Null)
			$firstRows_o[$block_t]:=Size of array($name_ptr->)
		End if

	End if

End for

// The highlight is lost with the arrays, and a redraw follows every change
//   made in the Column Options panel - so put it back on the same column.
ARRAY BOOLEAN($selected_ptr->; Size of array($name_ptr->))
For ($index_i; 1; Size of array($name_ptr->))
	$selected_ptr->{$index_i}:=(String(Form.colField)#"") && (Form.candidates[Form.voIndexes[$index_i-1]].fo_field=Form.colField)
End for

OBJECT SET VISIBLE(*; "col_offer"; Bool(Form.state.developerMode))

$collapsed_o:=Choose(Form.state.collapsed#Null; Form.state.collapsed; New object)

LISTBOX EXPAND(*; "lb_columns")

For each ($block_t; $firstRows_o)

	Case of
		: ($block_t="~own~") || ($block_t="~custom~")
			$collapsed_b:=Bool($collapsed_o[$block_t])  // Open unless the user closed it
		: ($collapsed_o[$block_t]=Null)
			$collapsed_b:=($block_t#"~other~")
		Else
			$collapsed_b:=$collapsed_o[$block_t]
	End case

	If ($collapsed_b)
		LISTBOX COLLAPSE(*; "lb_columns"; False; lk break row; $firstRows_o[$block_t]; 1)  // Break column 1: the section
	End if

End for each

