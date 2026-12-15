//%attributes = {"invisible":true,"folder":"Fnd_Grid","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Grid_InsertColumn ($inColumnDefinition_o : Object; $inColumnNumber_i : Integer {; $listName_t : Text})

// Inserts one listbox column into Fnd_Out_ListBox and configures it: fonts,
//   best-size-driven width defaults, alignment, visibility, style, format.
//   Factored out of Fnd_Out_FormMethod's On Load loop (one iteration's worth
//   of work) so Fnd_Out_ViewOptionsToListBox can insert a single newly-checked
//   column live, without duplicating the configuration steps. Sets
//   $inColumnDefinition_o.fo_inserted to True once the column is on the
//   listbox, so callers can tell an already-inserted column from one still
//   to be inserted without tracking a column count of their own.
// Given a list name, the column goes into that listbox instead (Fnd_Incl): its
//   object names start with the list name, and it takes the listbox's own font.

// Access: Private

// Parameters:
//   $inColumnDefinition_o : Object : One entry from Fnd.out.lbox.columns (fo_field,
//               fo_type, fo_title, fo_width, fo_minWidth, fo_maxWidth, fo_hAlign,
//               fo_vAlign (optional), fo_style, fo_visible, fo_format); fo_inserted is set to True
//               by this method
//   $inColumnNumber_i : Integer : The listbox column position to insert at
//   $listName_t : Text : The listbox to insert into, for Fnd_Incl (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
//     FND-68: factored out of Fnd_Out_FormMethod's On Load column build so
//     Fnd_Out_ViewOptionsToListBox can reuse the identical per-column setup
// Wayne Stewart (Claude), 2026-12-15 - Moved from Fnd_Out_InsertColumn
// ----------------------------------------------------

#DECLARE($inColumnDefinition_o : Object; $inColumnNumber_i : Integer; $listName_t : Text)

var $baseLabel_t; $formula_t; $columnLabel_t; $headerLabel_t; $listBoxName_t; $fontName_t : Text
var $bestWidth_i; $bestHeight_i; $fontSize_i : Integer
var $Nil_ptr : Pointer
var $included_b : Boolean

$included_b:=(Count parameters>=3)

If ($included_b)
	$listBoxName_t:=$listName_t
Else
	$listBoxName_t:="Fnd_Out_ListBox"
End if

$baseLabel_t:=$inColumnDefinition_o.fo_field
If ($inColumnDefinition_o.fo_field="Formula:@")
	$formula_t:=Replace string($inColumnDefinition_o.fo_field; "Formula: "; "")
Else
	If (Uppercase(Substring($baseLabel_t; 1; 5))="THIS.")
		$formula_t:=$baseLabel_t
	Else
		$formula_t:="This."+$baseLabel_t
	End if
End if

$baseLabel_t:=Fnd_Grid_ColumnObjectName($baseLabel_t)
If ($included_b)
	$baseLabel_t:=$listName_t+"_"+$baseLabel_t  // Two lists on one form may show a field of the same name
End if
$columnLabel_t:=$baseLabel_t+"_Col"
$headerLabel_t:=$baseLabel_t+"_Hdr"

LISTBOX INSERT COLUMN FORMULA(*; $listBoxName_t; \
	$inColumnNumber_i; $columnLabel_t; $formula_t; $inColumnDefinition_o.fo_type; \
	$headerLabel_t; $Nil_ptr)
OBJECT SET TITLE(*; $headerLabel_t; $inColumnDefinition_o.fo_title)  // Before the best-size measurement below, which is of this title

If ($included_b)
	$fontName_t:=OBJECT Get font(*; $listBoxName_t)
	$fontSize_i:=OBJECT Get font size(*; $listBoxName_t)
	OBJECT SET FONT(*; $headerLabel_t; $fontName_t)
	OBJECT SET FONT SIZE(*; $headerLabel_t; $fontSize_i)
	OBJECT SET FONT(*; $columnLabel_t; $fontName_t)
	OBJECT SET FONT SIZE(*; $columnLabel_t; $fontSize_i)

Else
	OBJECT SET FONT(*; $headerLabel_t; Fnd.out.columnFontName)
	OBJECT SET FONT SIZE(*; $headerLabel_t; (Fnd.out.columnFontSize-1))
	OBJECT SET FONT(*; $columnLabel_t; Fnd_Out_ColumnFont($inColumnDefinition_o))
	OBJECT SET FONT SIZE(*; $columnLabel_t; Fnd.out.columnFontSize)
End if

OBJECT SET FONT STYLE(*; $headerLabel_t; Plain)
OBJECT SET FONT STYLE(*; $columnLabel_t; Plain)

// What is the "best" size for the column header?
OBJECT GET BEST SIZE(*; $headerLabel_t; $bestWidth_i; $bestHeight_i)

// Default the column width to 50 if not specified
If ($inColumnDefinition_o.fo_width=Null)
	$inColumnDefinition_o.fo_width:=50
End if

// Default the min column width to "best" size plus 40 for sort arrow (if not specified)
If ($inColumnDefinition_o.fo_minWidth=Null)
	$inColumnDefinition_o.fo_minWidth:=$bestWidth_i+40
End if

// Ensure the min column width is not greater than the specified width
If ($inColumnDefinition_o.fo_width<$inColumnDefinition_o.fo_minWidth)
	$inColumnDefinition_o.fo_minWidth:=$inColumnDefinition_o.fo_width
End if

// Default the max column width 200 if not specified
If ($inColumnDefinition_o.fo_maxWidth=Null)
	$inColumnDefinition_o.fo_maxWidth:=200
End if

// Ensure the max column width is not less than the specified width
If ($inColumnDefinition_o.fo_width>$inColumnDefinition_o.fo_maxWidth)
	$inColumnDefinition_o.fo_maxWidth:=$inColumnDefinition_o.fo_width
End if

// Set all these if the appropriate value is present
OBJECT SET VISIBLE(*; $columnLabel_t; Choose($inColumnDefinition_o.fo_visible#Null; $inColumnDefinition_o.fo_visible; True))

OBJECT SET ENTERABLE(*; $columnLabel_t; False)

LISTBOX SET PROPERTY(*; $columnLabel_t; lk truncate; lk without ellipsis)  //truncate without using "..."

LISTBOX SET PROPERTY(*; $columnLabel_t; lk row height unit; lk lines)  //measure line
If ($included_b)
	Fnd_Out_StyleColumn($inColumnDefinition_o; $listName_t)  // Title, alignment, font style and format
Else
	Fnd_Out_StyleColumn($inColumnDefinition_o)
End if

$inColumnDefinition_o.fo_inserted:=True
