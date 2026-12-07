//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Ext","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Ext_TextWidth
// $elementWidth_i:=Fnd_Ext_TextWidth ($text_t;$fontName_t;$fontSize_i;$fontStyle_i)
// $width_i:=Fnd_Ext_TextWidth ($buttonText_t;Fnd_Bttn_FontName_t;Fnd_Bttn_FontSize_i;Fnd_Bttn_FontStyle_i)

// Replaces functionality of plugin Extras

// Access: Shared

// Parameters: $buttonText_t;Fnd_Bttn_FontName_t;Fnd_Bttn_FontSize_i;Fnd_Bttn_FontStyle_i

// Returns:
//   $lengthOfText_i : Long Integer : Length of Text in pixels

// Created by Walt Nelson on 10/26/10
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($buttonText_t : Text; $Fnd_Bttn_FontName_t : Text; $Fnd_Bttn_FontSize_i : Integer; $Fnd_Bttn_FontStyle_i : Integer)->$lengthOfText_i : Integer

$lengthOfText_i:=Fnd_SVG_GetStringWidth($buttonText_t; $Fnd_Bttn_FontName_t; $Fnd_Bttn_FontSize_i; $Fnd_Bttn_FontStyle_i)
