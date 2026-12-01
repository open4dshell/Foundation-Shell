//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ListBoxMethod

// Controller for listbox 

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 3, 2005
// Wayne Stewart 2022-04-21: Rewrite for ORDA
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


var $listData_es; $selected_es; $clicked_e : Object
var $formEvent_i; $recordCount_i; $row_i : Integer
var $selectionChanged_b : Boolean
var $columnName_t : Text

$formEvent_i:=Form event code

Case of 
		
		
	: ($formEvent_i=On Selection Change)
		Fnd_Out_SynchroniseSelection  // "UserSet" follows the highlight, for host code that reads it
		UNLOAD RECORD(Fnd_Gen_CurrentTable->)  // A loaded current record would be locked against ORDA saves (FDT-202)
		Fnd_Out_UpdateToolbar
		Fnd_Menu_MenuBar
		
	: ($formEvent_i=On Column Resize)
		// The dragged width becomes the column's own width; the last column
		//   then takes up or gives back the difference.
		If (Bool(Form.columnsReady))  // Not before Fnd_Out_FormMethod's (0-On Load) has set the widths
			$columnName_t:=FORM Event.columnName
			If (Form.columnWidths=Null)
				Form.columnWidths:=New object
			End if 
			Form.columnWidths[$columnName_t]:=LISTBOX Get column width(*; $columnName_t)
			Fnd_Out_FillLastColumn
		End if 
		
	: ($formEvent_i=On Double Clicked)
		// FND-67: the FPS Fnd_Out form also subscribes to onDataChange and
		//   onHeaderClick, neither of which this method handles - that gap is separate
		//   from the selection-honouring fix and still open. onClick is handled
		//   for the contextual click only (below).
		Fnd_Out_EditRecord(Form.currentItemPosition)
		
	: ($formEvent_i=On Clicked)
		// FND-83: only a contextual click (right-click, or Ctrl-click on the Mac) is
		//   handled; an ordinary click is left to 4D. The menu belongs to the host:
		//   without Fnd_Hook_Out_ContextMenu there is none.
		If (Contextual click)
			// Whether 4D has already moved the selection to the clicked row by now is not
			//   relied on: the selection is worked out here, then the highlight is made to match.
			$row_i:=Num(FORM Event.row)
			$listData_es:=Form.listData
			$clicked_e:=Null
			
			If (($row_i>=1) && ($row_i<=$listData_es.length))
				$clicked_e:=$listData_es[$row_i-1]
				If ((Form.selectedItems#Null) && Form.selectedItems.contains($clicked_e))
					$selected_es:=Form.selectedItems  // Already part of the selection: it is kept for multi-row actions
				Else 
					$selected_es:=$listData_es.slice($row_i-1; $row_i)
					LISTBOX SELECT ROW(*; "Fnd_Out_ListBox"; $row_i; lk replace selection)
					$selectionChanged_b:=True
				End if 
				
			Else 
				$row_i:=0  // Empty space below the last row
				$selected_es:=$listData_es.getDataClass().newSelection()
				LISTBOX SELECT ROW(*; "Fnd_Out_ListBox"; 0; lk remove from selection)  // Row 0 with this action deselects every row
				$selectionChanged_b:=True
			End if 
			
			If ($selectionChanged_b)
				Form.selectedItems:=$selected_es
				Fnd_Out_SynchroniseSelection
				UNLOAD RECORD(Fnd_Gen_CurrentTable->)
				Fnd_Out_UpdateToolbar
				Fnd_Menu_MenuBar
			End if 
			
			If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Out_ContextMenu")=1)
				// A classic current record left loaded here would be locked against the
				//   hook's own ORDA saves (FDT-202).
				UNLOAD RECORD(Fnd_Gen_CurrentTable->)
				// A fresh menu for this click, with what Fnd_Out_ContextMenuPrepare and Fnd_Out_ContextMenuExecute need
				Fnd.out.contextMenu:=New object("items"; New collection; "enabled"; True; "selected"; $selected_es; "row"; $row_i)
				EXECUTE METHOD("Fnd_Hook_Out_ContextMenu"; *; Fnd_Gen_CurrentTable; $selected_es; $clicked_e; $row_i)
				Fnd_Out_Update  // The hook may have changed records or the list
			End if 
		End if 
		
End case 
