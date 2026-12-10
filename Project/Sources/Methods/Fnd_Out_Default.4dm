//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_Default ($tag_t : Text {; $value_v : Variant}) --> $result_v : Variant

// Developer configuration: the programmed default appearance of every list.
//   One parameter reads the stored value (Null when none was set); two store
//   it, last call wins, and return it. Call from the host's startup or from
//   Fnd_Hook_IO_DisplayTable. A list opens from the form's own values, then
//   these, then the table's Resources/Foundation/Fnd_Out/<Table>.json "appearance", then
//   the user's saved default and the list's own saved definition. The View
//   Options Reset button returns to the first three.

// Use the constants rather than the strings:
//   Fnd_Out_FontName ("fontName") : Text : font of the columns
//   Fnd_Out_TextSize ("textSize") : Integer : text size of the columns
//   Fnd_Out_RowHeight ("rowHeight") : Integer : row height in lines
//   Fnd_Out_RowPixels ("rowPixels") : Integer : row height in pixels, outranks lines
//   Fnd_Out_VAlign ("vAlign") : Integer : vertical alignment of the cells: Align top,
//               Align center (the default) or Align bottom. A column's own fo_vAlign outranks it
//   Fnd_Out_SpareWidth ("spareWidth") : Text : where the width left over in the window goes:
//               Fnd_Out_SpareNone ("none", the default; the space stays empty),
//               Fnd_Out_SpareLast ("last", the last visible column takes it) or
//               Fnd_Out_SpareText ("text", the widest visible text column takes it)
//   Fnd_Out_Fill ("fill") : Integer : background colour, as OBJECT SET RGB COLORS takes it
//   Fnd_Out_AltFill ("altFill") : Integer : alternate background colour
//   Fnd_Out_RelationDepth ("maxRelationDepth") : Integer : relations deep the palette offers
//   Fnd_Out_MaxColumns ("maxColumns") : Integer : columns of the best-guess layout
//   Fnd_Out_AllowCustomColumns ("allowCustom") : Boolean : may users add custom columns
//               (formulas); Null, meaning True, until set
//   Fnd_Out_AllowPublish ("allowPublish") : Boolean : may users publish and delete shared
//               layouts; Null, meaning the Designer, the Administrator and the
//               Administration group, until set

// An unknown tag, or a value of the wrong type, raises a bug alert, stores
//   nothing and returns Null.

// Access: Shared

// Parameters:
//   $tag_t : Text : One of the tags above
//   $value_v : Variant : The value to store (optional)

// Returns:
//   $result_v : Variant : The stored value, Null when unset or refused

// Created by Wayne Stewart (Claude) on 2026-10-14
// Wayne Stewart, 2026-12-10 - new tag spareWidth
// ----------------------------------------------------

#DECLARE($tag_t : Text; $value_v : Variant)->$result_v : Variant

var $tags_c : Collection
var $tagIndex_i; $numberOfParameters_i : Integer
var $canonical_t : Text
var $valid_b : Boolean

Fnd_Out_Init

$numberOfParameters_i:=Count parameters
$result_v:=Null

$tags_c:=New collection("fontName"; "textSize"; "rowHeight"; "rowPixels"; "vAlign"; "spareWidth"; "fill"; "altFill"; "maxRelationDepth"; "maxColumns"; "allowCustom"; "allowPublish")
$tagIndex_i:=$tags_c.indexOf($tag_t)

If ($tagIndex_i<0)
	Fnd_Gen_BugAlert("Fnd_Out_Default"; "Unknown tag \""+$tag_t+"\"."; New object("seconds"; 10))

Else
	$canonical_t:=$tags_c[$tagIndex_i]

	If ($numberOfParameters_i<2)
		$result_v:=Storage.Fnd.Out.defaults[$canonical_t]

	Else
		Case of
			: ($canonical_t="fontName")
				$valid_b:=(Value type($value_v)=Is text)
			: (($canonical_t="allowCustom") || ($canonical_t="allowPublish"))
				$valid_b:=(Value type($value_v)=Is boolean)
			: ($canonical_t="spareWidth")
				$valid_b:=(Value type($value_v)=Is text) && (New collection("none"; "last"; "text").indexOf($value_v)>=0)
			: ($canonical_t="vAlign")
				$valid_b:=((Value type($value_v)=Is real) || (Value type($value_v)=Is longint)) && (($value_v=Align top) || ($value_v=Align center) || ($value_v=Align bottom))
			Else
				// 4D holds an integer property as a real; only a whole number is accepted
				$valid_b:=((Value type($value_v)=Is real) || (Value type($value_v)=Is longint)) && ($value_v=Int($value_v))
		End case

		If ($valid_b)
			Use (Storage.Fnd.Out.defaults)
				Storage.Fnd.Out.defaults[$canonical_t]:=$value_v
			End use
			$result_v:=$value_v

		Else
			Fnd_Gen_BugAlert("Fnd_Out_Default"; "Wrong type for \""+$canonical_t+"\"."; New object("seconds"; 10))

		End if
	End if
End if
