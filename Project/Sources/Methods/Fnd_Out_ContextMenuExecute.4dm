//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ContextMenuExecute

// Shows the contextual menu built by Fnd_Out_ContextMenuPrepare and
//   Fnd_Out_ContextMenuAdd, and runs the item the user chooses. Call it last in
//   Fnd_Hook_Out_ContextMenu.
// Nothing is shown when the menu has no items, or after Fnd_Out_ContextMenuEnable(False).

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-28
// ----------------------------------------------------

var $menu_t; $line_t; $method_t : Text
var $choice_i : Integer
var $item_o : Object
var $items_c : Collection
var $selected_es : Object

Fnd_Out_Init

$items_c:=Fnd.out.contextMenu.items
$selected_es:=Fnd.out.contextMenu.selected

If (Bool(Fnd.out.contextMenu.enabled) && ($items_c.length>0))
	
	// One line of the pop-up menu for each item. A leading "(" disables a line, and "-" is a
	//   separator line. An item with no method to call is shown disabled.
	For each ($item_o; $items_c)
		Case of 
			: ($item_o.title="-")
				$line_t:="(-"
				
			: (Bool($item_o.enabled) && (Length(String($item_o.method))>0))
				$line_t:=$item_o.title
				
			Else 
				$line_t:="("+$item_o.title
		End case 
		
		If (Length($menu_t)>0)
			$menu_t:=$menu_t+";"
		End if 
		$menu_t:=$menu_t+$line_t
	End for each 
	
	$choice_i:=Pop up menu($menu_t)
	
	If ($choice_i>0)
		$method_t:=String($items_c[$choice_i-1].method)
		
		Case of 
				// Foundation's own items, from Fnd_Out_ContextMenuPrepare
			: ($method_t="Fnd_Rec_NewRecord")
				Fnd_Rec_NewRecord(Fnd_Gen_CurrentTable)
				
			: ($method_t="Fnd_Out_EditRecord")
				If ($selected_es.length=1)
					Fnd_Out_EditRecord(Fnd.out.contextMenu.row)
				Else 
					Fnd_Out_EditSelection($selected_es)
				End if 
				
			: ($method_t="Fnd_Rec_DeleteUserSet")
				Fnd_Rec_DeleteUserSet
				
			: ($method_t="Fnd_Rec_ShowSubset")
				Fnd_Rec_ShowSubset
				
			: ($method_t="Fnd_Rec_OmitSubset")
				Fnd_Rec_OmitSubset
				
			Else   // The host's item: its method is handed the highlighted records
				EXECUTE METHOD($method_t; *; $selected_es)
		End case 
	End if 
End if 

Fnd.out.contextMenu.items:=New collection  // Shown once: a second call does nothing
