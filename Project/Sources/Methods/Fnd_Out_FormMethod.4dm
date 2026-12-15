//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_FormMethod

// The controlling from method for the Fnd_Out form

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 21, 2005
// Wayne Stewart 2022-04-21: Rewrite for ORDA
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart, 2026-12-10 - a saved width that overflows the list goes back to the declared width
// ----------------------------------------------------

#DECLARE($inFormEvent_i : Integer)

var $headerName_t; $ColumnName_t; $columnLabel_t; $columnObjectName_t; $headerObjectName_t; $listBoxName_t; $baseLabel_t : Text
var $column_i; $formEvent_i; $maxColumns_i; $NumberofColumns_i; $CurrentColumn_i; $remaining_i : Integer
var $headerVariable_ptr : Pointer
var $columnDefinition_o; $Config_o; $thisColumn_o; $declaredWidths_o : Object
var $Columns_c; $replay_c : Collection

If (Count parameters=1)
	$formEvent_i:=$inFormEvent_i
Else 
	$formEvent_i:=Form event code
End if 

$listBoxName_t:="Fnd_Out_ListBox"
$maxColumns_i:=Fnd.out.lbox.columns.length+1

Case of 
	: ($formEvent_i=On Load)
		
		OBJECT SET VISIBLE(*; $listBoxName_t; False)
		OBJECT SET VISIBLE(*; "Fnd_Out_Search"; False)  // FND-81: shown by Fnd_Out_SearchPlace once it is in place, so it neither flashes nor jumps
		
		// 4D's own auto-resizing squeezes every column to its minimum as the
		//   window narrows and gives all of the space back to the last one as
		//   it widens. Fnd_Out_FillLastColumn lays the columns out instead.
		LISTBOX SET PROPERTY(*; $listBoxName_t; lk resizing mode; lk manual)
		
		For each ($columnDefinition_o; Fnd.out.lbox.columns)
			Fnd_Grid_InsertColumn($columnDefinition_o; $maxColumns_i)
		End for each 
		
	: ($formEvent_i=(0-On Load))  // Set the widths after the form has loaded
		
		// On Resize fires at open when the window is not the form's design size, before this
		//   pass runs, so Fnd_Out_FillLastColumn may already have recorded the insert-default
		//   widths. Start again: the widths this pass sets are the ones to record.
		Form.columnWidths:=New object
		
		// First of all the default settings
		For each ($columnDefinition_o; Fnd.out.lbox.columns)
			$baseLabel_t:=Fnd_Grid_ColumnObjectName($columnDefinition_o.fo_field)
			$columnLabel_t:=$baseLabel_t+"_Col"
			LISTBOX SET COLUMN WIDTH(*; $columnLabel_t; \
				Num($columnDefinition_o.fo_width); \
				Num($columnDefinition_o.fo_minWidth); \
				Num($columnDefinition_o.fo_maxWidth))
		End for each 
		
		
		// Move the listbox to fit under the toolbar
		OBJECT GET COORDINATES(*; $listBoxName_t; $listBoxLeft_i; $listBoxTop_i; $listBoxRight_i; $listBoxBottom_i)
		
		If (Fnd_Tlbr_Style="small@")
			$listBoxTop_i:=32+20  // Toolbar height + status bar
		Else 
			$listBoxTop_i:=57+20  // Toolbar height + status bar
		End if 
		
		OBJECT SET COORDINATES(*; $listBoxName_t; $listBoxLeft_i; $listBoxTop_i; $listBoxRight_i; $listBoxBottom_i)
		
		
		If (Macintosh option down) & (Shift down)  // Reset to default by holding option/shift down
		Else 
			If (Form.listBoxConfiguration#Null)  // It shouldn't be possible to be null
				$Config_o:=Form.listBoxConfiguration
				// A pref saved by the View Options palette carries visibleColumns/textSize/
				//   rowHeight but no columns; For each over Null is fatal on 20.8.
				If ($Config_o.columns#Null)
					$Columns_c:=New collection
					For each ($thisColumn_o; $Config_o.columns)
						If (OBJECT Get type(*; $thisColumn_o.columnName)#Object type unknown)
							$Columns_c.push($thisColumn_o.columnName)
						End if 
					End for each 
					// Positions count only the columns that are really here. A saved width that would
					//   push the columns past the list, wider than declared, is the stretch
					//   Fnd_Out_FillLastColumn gave a former last column: it goes back to the declared width.
					$declaredWidths_o:=New object
					ARRAY BOOLEAN($visibleColumns_ab; 0)
					ARRAY POINTER($columnVars_aptr; 0)
					ARRAY POINTER($headerVars_aptr; 0)
					ARRAY POINTER($styles_aptr; 0)
					ARRAY TEXT($columnNames_at; 0)
					ARRAY TEXT($headerNames_at; 0)
					LISTBOX GET ARRAYS(*; $listBoxName_t; $columnNames_at; $headerNames_at; \
						$columnVars_aptr; $headerVars_aptr; $visibleColumns_ab; $styles_aptr)
					For ($column_i; 1; Size of array($columnNames_at))
						If ($visibleColumns_ab{$column_i})
							$declaredWidths_o[$columnNames_at{$column_i}]:=LISTBOX Get column width(*; $columnNames_at{$column_i})
						End if 
					End for 
					OBJECT GET COORDINATES(*; $listBoxName_t; $listBoxLeft_i; $listBoxTop_i; $listBoxRight_i; $listBoxBottom_i)
					$replay_c:=Fnd_Out_ColumnReplayPlan($Config_o.columns; $Columns_c)
					$replay_c:=Fnd_Out_ColumnReplayFit($replay_c; $declaredWidths_o; ($listBoxRight_i-$listBoxLeft_i)-15)  // 15: the vertical scroll bar
					For each ($thisColumn_o; $replay_c)
						LISTBOX MOVE COLUMN(*; $thisColumn_o.columnName; $thisColumn_o.position)
						LISTBOX SET COLUMN WIDTH(*; $thisColumn_o.columnName; $thisColumn_o.width)
					End for each 
				End if 
			End if 
		End if 
		
		Fnd_Out_ApplyAppearance  // Row height (lines or pixels), text size and background colors
		Fnd_Out_ApplyRowStyle  // The layout's row-style rules, or the host's Fnd_Hook_Out_RowStyle
		Form.columnsReady:=True  // From here On Resize and On Column Resize may lay the columns out
		Fnd_Out_FillLastColumn
		
		// FND-81: the host's search box shows only for a table with declared search fields
		If (OBJECT Get type(*; "Fnd_Out_Search")#Object type unknown)
			If (Fnd.out.searchFields.length=0)
				OBJECT SET VISIBLE(*; "Fnd_Out_Search"; False)
			Else 
				OBJECT SET HELP TIP(*; "Fnd_Out_Search"; Fnd_Out_SearchHelp)
				Fnd_Out_SearchPlace  // Right of the toolbar buttons, centred in the band
			End if 
		End if 
		
		OBJECT SET VISIBLE(*; $listBoxName_t; True)
		
		Fnd_Gen_SelectionChanged
		
	: ($formEvent_i=On Unload)  // Save the column sizes
		Fnd_Gen_Trace
		
		ARRAY BOOLEAN($visibleColumns_ab; 0)
		ARRAY POINTER($columnVars_aptr; 0)
		ARRAY POINTER($headerVars_aptr; 0)
		ARRAY POINTER($styles_aptr; 0)
		ARRAY TEXT($columnNames_at; 0)
		ARRAY TEXT($headerNames_at; 0)
		
		LISTBOX GET ARRAYS(*; $listBoxName_t; $columnNames_at; $headerNames_at; \
			$columnVars_aptr; $headerVars_aptr; \
			$visibleColumns_ab; $styles_aptr; \
			$FooterNames_at; $FooterVars_aptr)
		
		$numberOfColumns_i:=Size of array($columnNames_at)
		
		$Columns_c:=New collection
		
		For ($CurrentColumn_i; 1; $NumberofColumns_i)
			$thisColumn_o:=New object
			$thisColumn_o.columnNumber:=$CurrentColumn_i
			$thisColumn_o.columnName:=$columnNames_at{$CurrentColumn_i}
			$thisColumn_o.columnWidth:=LISTBOX Get column width(*; $thisColumn_o.columnName)
			If (Form.columnWidths#Null) && (Form.columnWidths[$thisColumn_o.columnName]#Null)
				$thisColumn_o.columnWidth:=Form.columnWidths[$thisColumn_o.columnName]  // Its own width, not the stretch Fnd_Out_FillLastColumn gave the last one
			End if 
			$headerName_t:=$headerNames_at{$CurrentColumn_i}
			$thisColumn_o.headerTitle:=OBJECT Get title(*; $headerName_t)
			
			$Columns_c.push($thisColumn_o)
			
		End for 
		
		Form.listBoxConfiguration.columns:=$Columns_c
		
		// FND-72: deregister this window from the View Options palette's list,
		//   and close the palette once the last list window is gone.
		$remaining_i:=Fnd_Out_ListWindowRegister(Fnd.out.windowReference; False)
		
		If ($remaining_i=0) && (Storage.Fnd.Out.paletteWindow#0)
			CALL FORM(Storage.Fnd.Out.paletteWindow; "Fnd_Wnd_Cancel")
		End if 
		
		
	: ($formEvent_i=On Outside Call)
		Case of 
			: ((Fnd_Wnd_CloseNow) | (Fnd_Gen_QuitNow))
				CANCEL
				
			Else 
				// If we add a new record, another process may want us to add the
				//   new record to the end of the current selection.
				Fnd_Rec_AddToSelection(Fnd_IO_RecordEdited)
		End case 
		
		
	: ($formEvent_i=On Double Clicked)
		
		
	: ($formEvent_i=On Activate)
		Fnd_Gen_MenuBar  // DB040522 - Not necessary.
		Fnd_Out_Update
		
	: ($formEvent_i=On Resize)
		If (Bool(Form.columnsReady))  // Not before (0-On Load) has set the widths
			Fnd_Out_FillLastColumn
			Fnd_Out_SearchPlace  // Hidden when the window is too narrow, shown again when it widens
		End if 
		
		
	: ($formEvent_i=On Deactivate)
		// FND-72: hide the View Options palette unless another list window took over.
		//   Frontmost window without * skips floating windows, so a click on the
		//   palette itself still reports this list and leaves it showing. Coming
		//   back is On Activate's job (Fnd_Out_ViewOptionsFront).
		If (Fnd_Out_PaletteShouldHide(Frontmost window; Fnd.out.windowReference))  // A closing list is already deregistered but is not a reason to hide
			HIDE PROCESS(Storage.Fnd.Out.paletteProcess)
		End if 
		
		
	: ($formEvent_i=On Close Box)
		CANCEL
		If (Macintosh option down)
			Fnd_Wnd_CloseAllWindows
		End if 
End case 

If (Fnd_Shell_DoesMethodExist("Fnd_Hook_IO_OutputFormMethod")=1)
	EXECUTE METHOD("Fnd_Hook_IO_OutputFormMethod"; *)
End if 
