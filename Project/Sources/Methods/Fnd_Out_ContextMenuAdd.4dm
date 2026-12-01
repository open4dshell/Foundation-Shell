//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ContextMenuAdd (title {; method {; enabled}})

// Adds one item to the end of an output list's contextual menu. Call it from
//   Fnd_Hook_Out_ContextMenu, before Fnd_Out_ContextMenuExecute.
// Pass "-" as the title for a separator line.
// When the user chooses the item, the method is called with the highlighted records,
//   an entity selection, as its one parameter. The method must be shared ("Shared by
//   components and host database"): Foundation runs it from the component.

// ```
//   Fnd_Out_ContextMenuAdd("-")
//   Fnd_Out_ContextMenuAdd("Archive"; "MyArchiveMethod"; $selected_es.length>0)
// ```

// Access: Shared

// Parameters:
//   $title_t : Text : The item's title, or "-" for a separator line
//   $method_t : Text : The method to call when the item is chosen (optional; none for a separator)
//   $enabled_b : Boolean : False shows the item disabled (optional; default True)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-28
// ----------------------------------------------------

#DECLARE($title_t : Text; $method_t : Text; $enabled_b : Boolean)

var $numberOfParameters_i : Integer

$numberOfParameters_i:=Count parameters

Fnd_Out_Init

If ($numberOfParameters_i<3)
	$enabled_b:=True
End if 

If (Length($title_t)>0)
	Fnd.out.contextMenu.items.push(New object("title"; $title_t; "method"; $method_t; "enabled"; $enabled_b))
End if 
