//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_LayoutSaveBuiltIn ($inName_t : Text) --> $status_o : Object

// Developer-mode only: captures the current table's live column choices
//   (widths, text size, row height) as a built-in layout, writing
//   Resources/Foundation/Fnd_Out/<Table>.json through Fnd_Out_DevConfigSave. Replaces
//   an existing built-in layout of the same name, which keeps its default flag
//   (a new one is not the default). The name "Standard" saves the table's own
//   Standard layout instead - the standard property of the same file, shaped
//   like a built-in layout without a default flag. The layout in force becomes
//   the one saved and is no longer edited. Refused when the host is
//   compiled (Is compiled mode(*)) - built-in layouts are development-time
//   configuration, not something an end-user session writes.

// Access: Private

// Parameters:
//   $inName_t : Text : The name to save the built-in layout under, or "Standard"

// Returns:
//   $status_o : Object : success:Boolean, error:Text

// Created by Wayne Stewart (Claude) on 2026-09-15
// Wayne Stewart, 2026-12-10 - saves spareWidth
// ----------------------------------------------------

#DECLARE($inName_t : Text)->$status_o : Object

var $devConfig_o; $state_o; $newLayout_o; $existing_o : Object

$status_o:=New object("success"; False; "error"; "")

If (Is compiled mode(*))

	$status_o.error:="Built-in layouts can only be saved from the interpreted host."

Else

	$devConfig_o:=Fnd_Out_DevConfigForTable(Fnd.out.currentTable)
	$state_o:=Fnd_Out_ViewOptionsLoad()

	$newLayout_o:=New object
	$newLayout_o.name:=$inName_t
	$newLayout_o.visibleColumns:=$state_o.visibleColumns
	$newLayout_o.columns:=$state_o.columns
	$newLayout_o.fontName:=$state_o.fontName
	$newLayout_o.textSize:=$state_o.textSize
	$newLayout_o.rowHeight:=$state_o.rowHeight
	$newLayout_o.rowPixels:=$state_o.rowPixels
	$newLayout_o.vAlign:=$state_o.vAlign
	$newLayout_o.spareWidth:=$state_o.spareWidth
	$newLayout_o.fillColor:=$state_o.fillColor
	$newLayout_o.altFillColor:=$state_o.altFillColor
	$newLayout_o.columnOverrides:=OB Copy($state_o.columnOverrides)
	$newLayout_o.rowStyle:=$state_o.rowStyle.copy()

	If ($inName_t="Standard")
		$devConfig_o.standard:=$newLayout_o

	Else
		$existing_o:=$devConfig_o.builtInLayouts.query("name = :1"; $inName_t).first()
		$newLayout_o.default:=Bool($existing_o.default)  // Replacing keeps the flag
		$devConfig_o.builtInLayouts:=$devConfig_o.builtInLayouts.filter(Formula($1.value.name#$inName_t))
		$devConfig_o.builtInLayouts.push($newLayout_o)
	End if

	Fnd_Out_DevConfigSave(Fnd.out.currentTable; $devConfig_o)

	$state_o.layout:=$inName_t
	$state_o.edited:=False
	Fnd_Out_ViewOptionsSave($state_o)

	$status_o.success:=True

End if
