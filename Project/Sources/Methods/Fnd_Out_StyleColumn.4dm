//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_StyleColumn ($inColumnDefinition_o : Object {; $listName_t : Text})

// Puts a column definition's header title, alignment (horizontal, and the
//   cells' vertical, Fnd_Out_ColumnVAlign), font (Fnd_Out_ColumnFont, cells
//   only), font style and
//   display format onto its live listbox column. The column must already be
//   on "Fnd_Out_ListBox" (Fnd_Grid_InsertColumn); runs in the list's own form
//   context.
// Given a list name, the column is that Fnd_Incl list's: the output list's
//   settings are not used, so the cells are centred vertically unless the
//   column has fo_vAlign, and keep their font unless it has fo_fontName.

// Access: Private

// Parameters:
//   $inColumnDefinition_o : Object : The column, from Fnd.out.lbox.columns
//   $listName_t : Text : The Fnd_Incl list the column belongs to (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-20
//     FND-72: factored out of Fnd_Out_InsertColumn so a column option
//     changed from the palette can be re-applied without rebuilding it
// ----------------------------------------------------

#DECLARE($inColumnDefinition_o : Object; $listName_t : Text)

var $baseLabel_t; $columnLabel_t : Text
var $included_b : Boolean

$included_b:=(Count parameters>=2)

$baseLabel_t:=Fnd_Grid_ColumnObjectName($inColumnDefinition_o.fo_field)
If ($included_b)
	$baseLabel_t:=$listName_t+"_"+$baseLabel_t  // As Fnd_Grid_InsertColumn names it
End if
$columnLabel_t:=$baseLabel_t+"_Col"

OBJECT SET TITLE(*; $baseLabel_t+"_Hdr"; $inColumnDefinition_o.fo_title)

OBJECT SET HORIZONTAL ALIGNMENT(*; $columnLabel_t; Choose($inColumnDefinition_o.fo_hAlign#Null; $inColumnDefinition_o.fo_hAlign; Align left))

If ($included_b)
	If ((Value type($inColumnDefinition_o.fo_vAlign)=Is real) && (($inColumnDefinition_o.fo_vAlign=Align top) || ($inColumnDefinition_o.fo_vAlign=Align bottom)))
		OBJECT SET VERTICAL ALIGNMENT(*; $columnLabel_t; $inColumnDefinition_o.fo_vAlign)
	Else
		OBJECT SET VERTICAL ALIGNMENT(*; $columnLabel_t; Align center)
	End if
	If ((Value type($inColumnDefinition_o.fo_fontName)=Is text) && ($inColumnDefinition_o.fo_fontName#""))
		OBJECT SET FONT(*; $columnLabel_t; $inColumnDefinition_o.fo_fontName)
	End if

Else
	OBJECT SET VERTICAL ALIGNMENT(*; $columnLabel_t; Fnd_Out_ColumnVAlign($inColumnDefinition_o))  // The cells; the header stays as it is
	OBJECT SET FONT(*; $columnLabel_t; Fnd_Out_ColumnFont($inColumnDefinition_o))  // The cells; the header keeps the list's font
End if

OBJECT SET FONT STYLE(*; $columnLabel_t; Choose($inColumnDefinition_o.fo_style#Null; $inColumnDefinition_o.fo_style; Plain))

// A date, time or picture format is a format constant, which OBJECT SET FORMAT takes
//   as a character; anything else is format text. "" clears the format.
Case of
	: ($inColumnDefinition_o.fo_format=Null)
		OBJECT SET FORMAT(*; $columnLabel_t; "")
	: (($inColumnDefinition_o.fo_type=Is date) || ($inColumnDefinition_o.fo_type=Is time) || ($inColumnDefinition_o.fo_type=Is picture)) && (Value type($inColumnDefinition_o.fo_format)=Is real)
		OBJECT SET FORMAT(*; $columnLabel_t; Char($inColumnDefinition_o.fo_format))
	Else
		OBJECT SET FORMAT(*; $columnLabel_t; String($inColumnDefinition_o.fo_format))
End case
