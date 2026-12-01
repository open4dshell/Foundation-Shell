//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ApplyColumnOverrides ($inOverrides_o : Object)

// Lays the user's per-column choices over the column definitions in
//   Fnd.out.lbox.columns. $inOverrides_o is keyed by fo_field; each entry
//   holds any of fo_title, fo_format, fo_hAlign, fo_vAlign, fo_fontName and fo_style, and a property
//   left out keeps the definition's own value. The definition's own values
//   are kept in its fo_std the first time through, so calling this again
//   with an entry removed - or with Null - puts the column back as the host
//   or the candidate walk defined it.

// Runs headless: it touches only Fnd.out, never a live listbox. Call
//   Fnd_Out_StyleColumn afterwards for a column that is already showing.

// Access: Private

// Parameters:
//   $inOverrides_o : Object : The overrides, keyed by fo_field (may be Null)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-20
// ----------------------------------------------------

#DECLARE($inOverrides_o : Object)

var $column_o; $override_o : Object
var $property_t : Text

If (Fnd.out.lbox#Null)

	For each ($column_o; Fnd.out.lbox.columns)

		If ($column_o.fo_std=Null)
			$column_o.fo_std:=New object(\
				"fo_title"; $column_o.fo_title; \
				"fo_format"; $column_o.fo_format; \
				"fo_hAlign"; $column_o.fo_hAlign; \
				"fo_style"; $column_o.fo_style)
			// Optional, and a missing property would be Undefined, which New object drops - so the key is made with Null
			$column_o.fo_std.fo_vAlign:=Null
			If ($column_o.fo_vAlign#Null)
				$column_o.fo_std.fo_vAlign:=$column_o.fo_vAlign
			End if
			$column_o.fo_std.fo_fontName:=Null  // Likewise optional
			If ($column_o.fo_fontName#Null)
				$column_o.fo_std.fo_fontName:=$column_o.fo_fontName
			End if
		End if

		$override_o:=Null
		If ($inOverrides_o#Null)
			$override_o:=$inOverrides_o[$column_o.fo_field]
		End if

		For each ($property_t; $column_o.fo_std)
			If ($override_o#Null) && ($override_o[$property_t]#Null)
				$column_o[$property_t]:=$override_o[$property_t]
			Else
				$column_o[$property_t]:=$column_o.fo_std[$property_t]
			End if
		End for each

	End for each

End if
