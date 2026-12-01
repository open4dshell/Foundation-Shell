//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_LayoutPopupValues ($layouts_c : Collection; $current_t : Text; $edited_b : Boolean; $developer_b : Boolean {; $publishAllowed_b : Boolean}) --> Collection

// Builds the items of the Layout menu: layouts, "-", Save/Save As.../Rename.../Delete/Manage Layouts..., when publishing is allowed "-" and Publish Layout.../the default toggle for a shared layout, and in developer mode "-" and the application layout actions.

// Access: Private

// Parameters:
//   $layouts_c : Collection : Layout objects {name; kind}
//   $current_t : Text : The layout in force
//   $edited_b : Boolean : True when the current layout has unsaved edits
//   $developer_b : Boolean : True in developer mode
//   $publishAllowed_b : Boolean : True when the user may publish shared layouts (optional)

// Returns:
//   $0 : Collection : One object per item: {text; kind ("layout", "separator" or "action"); name; layoutKind; enabled; current}; separators carry text "-" only, and Manage Layouts is always present and enabled, and Delete is always present but not enabled where the layout in force cannot be removed

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE($layouts_c : Collection; $current_t : Text; $edited_b : Boolean; $developer_b : Boolean; $publishAllowed_b : Boolean)->$items_c : Collection

var $layout_o; $action_o; $current_o : Object
var $suffix_t : Text
var $deletable_b : Boolean

$items_c:=New collection

For each ($layout_o; $layouts_c)

	$suffix_t:=""
	Case of
		: (($layout_o.name=$current_t) && $edited_b)
			$suffix_t:=" (edited)"
		: ($layout_o.kind="shared")
			$suffix_t:=" (Shared)"
		: ($layout_o.kind="builtin")
			$suffix_t:=" (Built-in)"
	End case

	$items_c.push(New object("text"; $layout_o.name+$suffix_t; "kind"; "layout"; "name"; $layout_o.name; "layoutKind"; $layout_o.kind; "enabled"; True; "current"; ($layout_o.name=$current_t)))

End for each

$items_c.push(New object("text"; "-"; "kind"; "separator"; "enabled"; False; "current"; False))
$items_c.push(New object("text"; "Save"; "kind"; "action"; "name"; "save"; "enabled"; True; "current"; False))
$items_c.push(New object("text"; "Save As…"; "kind"; "action"; "name"; "saveAs"; "enabled"; True; "current"; False))
$items_c.push(New object("text"; "Rename…"; "kind"; "action"; "name"; "rename"; "enabled"; True; "current"; False))
// Delete is always listed, enabled unless the layout in force is one this user cannot remove: a built-in one, or a shared one without publish rights.
$current_o:=$layouts_c.query("name = :1"; $current_t).first()
$deletable_b:=True
If ($current_o#Null)
	$deletable_b:=Not(($current_o.kind="builtin") || (($current_o.kind="shared") && Not($publishAllowed_b)))
End if
$items_c.push(New object("text"; "Delete"; "kind"; "action"; "name"; "delete"; "enabled"; $deletable_b; "current"; False))
$items_c.push(New object("text"; "Manage Layouts…"; "kind"; "action"; "name"; "manageLayouts"; "enabled"; True; "current"; False))

If ($publishAllowed_b)
	$items_c.push(New object("text"; "-"; "kind"; "separator"; "enabled"; False; "current"; False))
	$items_c.push(New object("text"; "Publish Layout…"; "kind"; "action"; "name"; "publishShared"; "enabled"; True; "current"; False))

	$current_o:=$layouts_c.query("name = :1 and kind = :2"; $current_t; "shared").first()
	If ($current_o#Null)
		$items_c.push(New object("text"; Choose(Bool($current_o.default); "Stop Using as Default for New Machines"; "Use as Default for New Machines"); "kind"; "action"; "name"; "sharedDefault"; "enabled"; True; "current"; False))
	End if
End if

If ($developer_b)
	$items_c.push(New object("text"; "-"; "kind"; "separator"; "enabled"; False; "current"; False))
	$items_c.push(New object("text"; "Save as Application Layout…"; "kind"; "action"; "name"; "saveBuiltIn"; "enabled"; True; "current"; False))
	$items_c.push(New object("text"; "Delete Application Layout"; "kind"; "action"; "name"; "deleteBuiltIn"; "enabled"; True; "current"; False))
End if
