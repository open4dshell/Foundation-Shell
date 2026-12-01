//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ColumnFont ($inColumnDefinition_o : Object) --> $fontName_t : Text

// The font a column's cells take: the column's own fo_fontName when it
//   holds a name, otherwise the list's (Fnd.out.columnFontName). Headless.

// Access: Private

// Parameters:
//   $inColumnDefinition_o : Object : The column, from Fnd.out.lbox.columns

// Returns:
//   $fontName_t : Text : A font name

// Created by Wayne Stewart (Claude) on 2026-11-06
// ----------------------------------------------------

#DECLARE($inColumnDefinition_o : Object)->$fontName_t : Text

$fontName_t:=Fnd.out.columnFontName

If ((Value type($inColumnDefinition_o.fo_fontName)=Is text) && ($inColumnDefinition_o.fo_fontName#""))  // The column's own is checked by type: a Null fo_fontName is the "no override" marker
	$fontName_t:=$inColumnDefinition_o.fo_fontName
End if
