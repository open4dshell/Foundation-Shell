//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_AppearanceMerge ($formOwn_o : Object; $programmed_o : Object; $table_o : Object; $user_o : Object; $saved_o : Object) --> $merged_o : Object

// Layers the appearance settings of a list, lowest precedence first: the
//   form's own, the programmed default (Fnd_Out_Default), the table's
//   developer file, the user's saved default, the list's saved definition.
//   For each of fontName, textSize, rowHeight, rowPixels, vAlign, spareWidth, fill and altFill the
//   last layer holding a non-Null value wins. A layer may be Null. A layer may
//   spell the colours fill/altFill or fillColor/altFillColor.

// Access: Private

// Parameters:
//   $formOwn_o : Object : What the form itself draws
//   $programmed_o : Object : Storage.Fnd.Out.defaults, as a copy
//   $table_o : Object : The "appearance" of the table's developer file
//   $user_o : Object : The user's saved default for every list
//   $saved_o : Object : The list's own saved definition

// Returns:
//   $merged_o : Object : fontName, textSize, rowHeight, rowPixels, vAlign, spareWidth, fill, altFill (Null where no layer set one)

// Created by Wayne Stewart (Claude) on 2026-10-14
// Wayne Stewart, 2026-12-10 - merges spareWidth
// ----------------------------------------------------

#DECLARE($formOwn_o : Object; $programmed_o : Object; $table_o : Object; $user_o : Object; $saved_o : Object)->$merged_o : Object

var $layers_c : Collection
var $layer_o : Object
var $key_t; $source_t : Text

$merged_o:=New object
$layers_c:=New collection($formOwn_o; $programmed_o; $table_o; $user_o; $saved_o)

For each ($key_t; New collection("fontName"; "textSize"; "rowHeight"; "rowPixels"; "vAlign"; "spareWidth"; "fill"; "altFill"))

	$merged_o[$key_t]:=Null

	For each ($layer_o; $layers_c)

		If ($layer_o#Null)
			$source_t:=$key_t

			If ($layer_o[$key_t]=Null)
				$source_t:=Choose($key_t="fill"; "fillColor"; Choose($key_t="altFill"; "altFillColor"; $key_t))
			End if

			If ($layer_o[$source_t]#Null)
				$merged_o[$key_t]:=$layer_o[$source_t]
			End if
		End if

	End for each

End for each
