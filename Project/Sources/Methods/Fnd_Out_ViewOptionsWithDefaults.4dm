//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsWithDefaults ($inState_o : Object) --> $state_o : Object

// Fills a View Options pref state object with defaults for every property
//   the palette and Fnd_Out_ViewOptionsSave/Load rely on: columns, layout,
//   edited, visibleColumns, fontName, textSize, rowHeight, collapsed and layouts. A
//   Null input, or one missing some properties (an old saved pref, or a
//   freshly-built state) comes back complete. Never mutates its input - the
//   result is always a copy.

// Access: Private

// Parameters:
//   $inState_o : Object : A state object, possibly partial, possibly Null

// Returns:
//   $state_o : Object : The same state with every default property filled in

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inState_o : Object)->$state_o : Object

$state_o:=Choose($inState_o#Null; OB Copy($inState_o); New object)

If ($state_o.columns=Null)
	$state_o.columns:=New collection
End if

If ($state_o.layout=Null)
	$state_o.layout:="Standard"
End if

If ($state_o.edited=Null)
	$state_o.edited:=False
End if

If ($state_o.visibleColumns=Null)
	$state_o.visibleColumns:=New collection
End if

If ($state_o.fontName=Null)
	$state_o.fontName:=""  // The standard font: a font name is kept only when the user chose one, so it never travels to a machine without it
End if

If ($state_o.textSize=Null)
	$state_o.textSize:=Fnd.out.columnFontSize
End if

If ($state_o.rowHeight=Null)
	$state_o.rowHeight:=Fnd.out.columnRowHeight
End if

If ($state_o.collapsed=Null)
	$state_o.collapsed:=New object
End if

If ($state_o.layouts=Null)
	$state_o.layouts:=New collection
End if

If ($state_o.columnOverrides=Null)
	$state_o.columnOverrides:=New object  // Keyed by fo_field - see Fnd_Out_ApplyColumnOverrides
End if

If ($state_o.rowStyle=Null)
	$state_o.rowStyle:=New collection  // Row-style rules: {condition; conditionSource; style} - see Fnd_Out_ApplyRowStyle
End if

If ($state_o.formulas=Null)
	$state_o.formulas:=New collection  // The user's own formulas: {formula, title, type}, as the developer's are
End if
