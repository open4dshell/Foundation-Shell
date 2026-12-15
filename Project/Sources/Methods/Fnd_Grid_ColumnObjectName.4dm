//%attributes = {"invisible":true,"folder":"Fnd_Grid","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Grid_ColumnObjectName ($inField_t : Text) --> $objectName_t : Text

// Derives the form-object base name for a listbox column from its stored
//   fo_field text (a dotted relation path, a formula, or a plain field
//   name), so the "On Load" column build and the "(0-On Load)" width pass
//   compute the same name. Append "_Col" or "_Hdr" to the result for the
//   column or header object itself.

// Fnd_Grid_ColumnObjectName("contact.reversedFullName()") --> "contact_reversedFullName()"

// Access: Private

// Parameters:
//   $inField_t : Text : The column's stored fo_field text

// Returns:
//   $objectName_t : Text : $inField_t with every "." replaced by "_"

// Created by Wayne Stewart (Claude) on 2026-09-15
//     FND-69: factored out of Fnd_Out_FormMethod, whose "(0-On Load)" width
//     pass rebuilt the column name without this replace, so a dotted
//     fo_field (a relation path) got the wrong object name there
// Wayne Stewart (Claude), 2026-12-15 - Moved from Fnd_Out_ColumnObjectName
// ----------------------------------------------------

#DECLARE($inField_t : Text)->$objectName_t : Text

$objectName_t:=Replace string($inField_t; "."; "_")
