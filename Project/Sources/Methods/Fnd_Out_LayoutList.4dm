//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_LayoutList () --> $layouts_c : Collection

// Builds the palette's Layout popup order for the current table
//   (Fnd.out.currentTable): Standard, then built-in layouts (from the
//   developer configuration), then the machine's own user layouts (the View
//   Options pref), then shared layouts (read-only, Fnd_Pref_Shared) -
//   Standard first, everything else in the order each source stores it.

// Standard's own visibleColumns/fontName/textSize/rowHeight come from
//   Fnd.out.standardVisible/standardFontName/standardTextSize/standardRowHeight, captured once
//   by Fnd_Out_OpenDialog before any saved state is restored - unless the
//   table's developer file holds a Standard layout of its own (its standard
//   property, see Fnd_Out_DevConfigLoad), which then is what Standard means.
//   This entry is the one place that decides, so applying, resetting and
//   opening Standard all follow it.

// Access: Private

// Parameters: None

// Returns:
//   $layouts_c : Collection : Objects with name, kind ("standard", "builtin",
//               "user" or "shared"), visibleColumns, columns, fontName, textSize,
//               rowHeight, rowPixels, vAlign, spareWidth, fillColor, altFillColor, default

// Created by Wayne Stewart (Claude) on 2026-09-15
// Wayne Stewart, 2026-12-10 - layouts carry spareWidth
// ----------------------------------------------------

#DECLARE()->$layouts_c : Collection

var $devConfig_o; $state_o; $sharedLayouts_o; $entry_o; $standardEntry_o; $override_o : Object
var $prefName_t; $key_t : Text

$layouts_c:=New collection

$standardEntry_o:=New object
$standardEntry_o.name:="Standard"
$standardEntry_o.kind:="standard"
$standardEntry_o.visibleColumns:=Fnd.out.standardVisible
$standardEntry_o.columns:=Null
$standardEntry_o.fontName:=Fnd.out.standardFontName
$standardEntry_o.textSize:=Fnd.out.standardTextSize
$standardEntry_o.rowHeight:=Fnd.out.standardRowHeight
$standardEntry_o.rowPixels:=Fnd.out.standardRowPixels
$standardEntry_o.vAlign:=Fnd.out.standardVAlign
$standardEntry_o.spareWidth:=Fnd.out.standardSpareWidth
$standardEntry_o.fillColor:=Fnd.out.standardFill
$standardEntry_o.altFillColor:=Fnd.out.standardAltFill
$standardEntry_o.default:=False

$devConfig_o:=Fnd_Out_DevConfigForTable(Fnd.out.currentTable)

If ($devConfig_o.standard#Null)
	$override_o:=OB Copy($devConfig_o.standard)
	For each ($key_t; $override_o)
		$standardEntry_o[$key_t]:=$override_o[$key_t]
	End for each
	If ($standardEntry_o.visibleColumns=Null)
		$standardEntry_o.visibleColumns:=Fnd.out.standardVisible
	End if
	$standardEntry_o.name:="Standard"
	$standardEntry_o.kind:="standard"
	$standardEntry_o.default:=False
End if

$layouts_c.push($standardEntry_o)

For each ($entry_o; $devConfig_o.builtInLayouts)
	$entry_o:=OB Copy($entry_o)
	$entry_o.kind:="builtin"
	$layouts_c.push($entry_o)
End for each

$state_o:=Fnd_Out_ViewOptionsLoad()
For each ($entry_o; $state_o.layouts)
	$entry_o:=OB Copy($entry_o)
	$entry_o.kind:="user"
	If ($entry_o.default=Null)
		$entry_o.default:=False
	End if
	$layouts_c.push($entry_o)
End for each

$prefName_t:=Fnd_Out_SharedPrefName()
// Read only: Fnd_Pref_GetObject writes its default when the item is missing,
//   which for the shared scope inserts an [Fnd_Pref] row on every open.
$sharedLayouts_o:=Null
If (Fnd_Pref_GetSharedValue($prefName_t; ->$sharedLayouts_o))
End if

If ($sharedLayouts_o#Null) && ($sharedLayouts_o.layouts#Null)
	For each ($entry_o; $sharedLayouts_o.layouts)
		$entry_o:=OB Copy($entry_o)
		$entry_o.kind:="shared"
		If ($entry_o.default=Null)
			$entry_o.default:=False
		End if
		$layouts_c.push($entry_o)
	End for each
End if
