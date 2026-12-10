//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsState () --> $state_o : Object

// Builds the state object the View Options palette is driven by and applies
//   changes back through: table name, current layout, whether it's edited,
//   font, text size, row height and the currently visible columns. Factored out of
//   Fnd_Out_ViewOptionsPublish so it can be exercised headlessly - it touches
//   only Fnd.out and Fnd_Gen_CurrentTable, never Form or a live listbox.

// Phase B1: layout, edited, and collapsed now come from the saved
//   Fnd_Out_<Table>Default pref (Fnd_Out_ViewOptionsLoad) rather than being
//   hard-coded to Standard/False/{} - see the settled design's Prefs
//   section. layouts is the palette's Layout popup order
//   (Fnd_Out_LayoutList); developerMode gates the palette's "offer"
//   checkboxes and its Save/Delete Built-in actions.

// Access: Private

// Parameters: None

// Returns:
//   $state_o : Object : tableName, layout, edited, fontName, standardFontName, textSize, rowHeight,
//               rowPixels, vAlign, spareWidth, fillColor, altFillColor, visibleColumns, layouts,
//               developerMode, collapsed, columnOverrides, rowStyle, allowCustom, publishAllowed;
//               ruleSelect (the position of a row-style rule just added, once only)

// Created by Wayne Stewart (Claude) on 2026-09-15
// Wayne Stewart, 2026-12-10 - state carries spareWidth
// ----------------------------------------------------

#DECLARE()->$state_o : Object

var $saved_o : Object

$saved_o:=Fnd_Out_ViewOptionsLoad()

$state_o:=New object
$state_o.tableName:=Fnd_VS_TableName(Fnd_Gen_CurrentTable)
$state_o.tableNumber:=Fnd.out.currentTable  // For the palette's formula editor
$state_o.layout:=$saved_o.layout
$state_o.edited:=$saved_o.edited
$state_o.fontName:=Fnd.out.columnFontName
$state_o.standardFontName:=Fnd.out.standardFontName
$state_o.textSize:=Fnd.out.columnFontSize
$state_o.rowHeight:=Fnd.out.columnRowHeight
$state_o.rowPixels:=Fnd.out.columnRowPixels
$state_o.vAlign:=Fnd.out.columnVAlign
$state_o.spareWidth:=Fnd.out.columnSpareWidth
$state_o.fillColor:=Fnd.out.fillColor
$state_o.altFillColor:=Fnd.out.altFillColor
$state_o.defaultFill:=Fnd.out.defaultFill  // The form's own colors, for the palette's swatches when nothing overrides them
$state_o.defaultAltFill:=Fnd.out.defaultAltFill
$state_o.visibleColumns:=Fnd.out.lbox.columns.query("fo_visible = :1"; True).extract("fo_field")
$state_o.layouts:=Fnd_Out_LayoutList()
If ($state_o.layouts.query("name = :1"; $state_o.layout).length=0)  // Deleted since it was chosen - here or, for a shared one, on another machine
	$state_o.layout:="Standard"
	$state_o.edited:=True  // The list still shows that layout's choices, which are not Standard's
End if
$state_o.developerMode:=Not(Is compiled mode(*))
$state_o.collapsed:=$saved_o.collapsed
$state_o.columnOverrides:=$saved_o.columnOverrides
$state_o.rowStyle:=$saved_o.rowStyle
If (Fnd.out.rowRuleSelect#Null)
	$state_o.ruleSelect:=Fnd.out.rowRuleSelect  // Offered to the palette once
	OB REMOVE(Fnd.out; "rowRuleSelect")
End if
$state_o.allowCustom:=Fnd_Out_CustomAllowed()
$state_o.publishAllowed:=Fnd_Out_PublishAllowed()
