//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ContextMenuEnable (enable?)

// Pass False to show no contextual menu for this right-click; Fnd_Out_ContextMenuExecute
//   then does nothing. Call it from Fnd_Hook_Out_ContextMenu, for example for one table.
//   The menu is enabled again at the next right-click.

// ```
//   If ($table_ptr=(->[MyTable]))
//   	Fnd_Out_ContextMenuEnable(False)
//   End if
// ```

// Access: Shared

// Parameters:
//   $enable_b : Boolean : False for no contextual menu, True to allow it again

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-28
// ----------------------------------------------------

#DECLARE($enable_b : Boolean)

Fnd_Out_Init

Fnd.out.contextMenu.enabled:=$enable_b
