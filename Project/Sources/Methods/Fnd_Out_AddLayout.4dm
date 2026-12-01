//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_AddLayout ($inName_t : Text; $inVisible_c : Collection {; $inTextSize_i : Integer {; $inRowHeight_i : Integer}})

// Developer configuration hook: declares a built-in layout for the current
//   table, offered in the palette's Layout popup ahead of any user or shared
//   layout. Calling this again with the same name replaces the earlier
//   declaration rather than adding a second one.

// This only declares the layout in memory (Fnd.out.devConfig) - it is not
//   written to Resources/Foundation/Fnd_Out/<Table>.json. A developer running
//   interpreted can also capture the palette's current widths/order into a
//   built-in layout with Fnd_Out_LayoutSaveBuiltIn, which does write the file.

// Access: Shared

// Parameters:
//   $inName_t : Text : The layout's name
//   $inVisible_c : Collection : fo_field values that should be visible
//   $inTextSize_i : Integer : Text size the layout sets (optional)
//   $inRowHeight_i : Integer : Row height (in lines) the layout sets (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inName_t : Text; $inVisible_c : Collection; $inTextSize_i : Integer; $inRowHeight_i : Integer)

var $config_o; $layout_o : Object
var $numberOfParameters_i : Integer

Fnd_Out_Init

If (Fnd.out.currentTable=0)
	Fnd.out.currentTable:=Table(Fnd_Gen_CurrentTable)
End if

$numberOfParameters_i:=Count parameters

$config_o:=Fnd_Out_DevConfigForTable(Fnd.out.currentTable)

$layout_o:=New object
$layout_o.name:=$inName_t
$layout_o.visibleColumns:=$inVisible_c
$layout_o.columns:=Null
$layout_o.default:=False

If ($numberOfParameters_i>=3)
	$layout_o.textSize:=$inTextSize_i
End if

If ($numberOfParameters_i>=4)
	$layout_o.rowHeight:=$inRowHeight_i
End if

$config_o.builtInLayouts:=$config_o.builtInLayouts.filter(Formula($1.value.name#$inName_t))
$config_o.builtInLayouts.push($layout_o)
