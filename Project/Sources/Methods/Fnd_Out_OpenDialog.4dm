//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_OpenDialog

// Called by Fnd_IO_DisplayTable2. Not intended to be called from anywhere else.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 20, 2005
// Wayne Stewart 2022-04-21: Rewrite for ORDA
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart, 2026-12-10 - drops column order and widths saved against other Standard columns; restores spareWidth
// ----------------------------------------------------


var $formName_t; $windowPrefName_t; $processName_t; $sharedLayoutsPrefName_t; $layoutChoice_t : Text
var $processState_i; $processTime_i; $windowReference_i : Integer
var $listBoxConfiguration_o; $currentSelection_es; $formData_o; $devConfig_o; $sharedLayouts_o; $visualDefault_o : Object
var $field_ptr; $nil_ptr : Pointer
var $openStandardOverride_b : Boolean

If (Fnd.out.currentTable=0)
	Fnd.out.currentTable:=Table(Fnd_Gen_CurrentTable)
End if 

If (Fnd.out.recordIDField=0)
	Fnd.out.recordIDField:=Fnd_Out_getPrimaryKey(Fnd.out.currentTable)
End if 

Fnd_Out_ApplyDefaults(Fnd.out.currentTable)  // The programmed defaults and the table's developer-file appearance, over the form's own

$field_ptr:=Field(Fnd.out.currentTable; Fnd.out.recordIDField)
$formName_t:="Fnd_Out"

If (Fnd.out.lbox=Null)  // No definition supplied in Fnd_Hook_IO_DisplayTable
	Fnd.out.lbox:=New object("columns"; New collection)
	Fnd_Out_PickOutputColumns
End if 

// FND-72: the user's default appearance for every list (saved from the View
//   Options palette) goes on before Standard is captured, so it is part of
//   Standard and Reset to Standard returns to it.
$visualDefault_o:=Fnd_Pref_GetObject("Fnd_Out_VisualDefault"; Null; Fnd_Pref_Local)
If ($visualDefault_o#Null)
	If ($visualDefault_o.fontName#Null)
		Fnd.out.columnFontName:=$visualDefault_o.fontName
	End if 
	If ($visualDefault_o.textSize#Null)
		Fnd.out.columnFontSize:=$visualDefault_o.textSize
	End if 
	If ($visualDefault_o.rowHeight#Null)
		Fnd.out.columnRowHeight:=$visualDefault_o.rowHeight
	End if 
	If ($visualDefault_o.rowPixels#Null)
		Fnd.out.columnRowPixels:=$visualDefault_o.rowPixels
	End if 
	If ($visualDefault_o.vAlign#Null)
		Fnd.out.columnVAlign:=$visualDefault_o.vAlign
	End if 
	If ($visualDefault_o.spareWidth#Null)
		Fnd.out.columnSpareWidth:=$visualDefault_o.spareWidth
	End if 
	If ($visualDefault_o.fillColor#Null)
		Fnd.out.fillColor:=$visualDefault_o.fillColor
	End if 
	If ($visualDefault_o.altFillColor#Null)
		Fnd.out.altFillColor:=$visualDefault_o.altFillColor
	End if 
End if 

// FND-72 Phase B1: the hook's own choice is the Standard layout - captured
//   once, before any restore below can change fo_visible/font size/row height.
Fnd.out.standardVisible:=Fnd.out.lbox.columns.query("fo_visible = :1"; True).extract("fo_field")
Fnd.out.standardFields:=Fnd.out.lbox.columns.extract("fo_field")  // Every column the host defined, visible or not - the set the offer rules never touch
Fnd.out.standardFontName:=Fnd.out.columnFontName
Fnd.out.standardTextSize:=Fnd.out.columnFontSize
Fnd.out.standardRowHeight:=Fnd.out.columnRowHeight
Fnd.out.standardRowPixels:=Fnd.out.columnRowPixels
Fnd.out.standardVAlign:=Fnd.out.columnVAlign
Fnd.out.standardSpareWidth:=Fnd.out.columnSpareWidth
Fnd.out.standardFill:=Fnd.out.fillColor
Fnd.out.standardAltFill:=Fnd.out.altFillColor

// This first part overrides the Fnd_Wnd_UseSavedPosition call made by Fnd_IO_DisplayTable2.
$processName_t:=Current process name  // DB041109 - Added.
$windowPrefName_t:="Fnd_IO: "+$processName_t  // DB041109 - Added.

Fnd_Gen_Trace
$listBoxConfiguration_o:=Fnd_Out_PrefRead(Fnd.out.currentTable)

// Column order, widths and visible columns saved against other Standard columns describe
//   a list that no longer exists: replayed, the columns still there jump to the front at
//   their old widths, a former last column at the width it was stretched to. Start again
//   from the new Standard; layouts, appearance and column overrides are kept.
//   Compare strings: = and # would read an @ in a formula column as a wildcard.
If (Compare strings(String($listBoxConfiguration_o.standardFields); Fnd.out.standardFields.join("|"); sk char codes)#0)
	OB REMOVE($listBoxConfiguration_o; "columns")
	OB REMOVE($listBoxConfiguration_o; "visibleColumns")
	Fnd_Out_PrefWrite(Fnd.out.currentTable; $listBoxConfiguration_o)  // Stamps the new Standard
End if 

// FND-72 Phase B1: decide what to open with - a saved pref, a built-in
//   default layout, a shared default layout, or Standard (the hook's own
//   choice, just captured above).
$devConfig_o:=Fnd_Out_DevConfigForTable(Fnd.out.currentTable)
$sharedLayoutsPrefName_t:=Fnd_Out_SharedPrefName()
// Read only: Fnd_Pref_GetObject writes its default when the item is missing,
//   which for the shared scope inserts an [Fnd_Pref] row on every open.
$sharedLayouts_o:=Null
If (Fnd_Pref_GetSharedValue($sharedLayoutsPrefName_t; ->$sharedLayouts_o))
End if 
$layoutChoice_t:=Fnd_Out_OpenLayoutChoice($listBoxConfiguration_o; $devConfig_o; $sharedLayouts_o)

// A table with its own saved Standard layout opens on it, unless the user left the list edited:
//   an edited state is restored as it was. Fnd_Out_LayoutApply("Standard") resolves it.
$openStandardOverride_b:=(($layoutChoice_t="Standard") && ($devConfig_o.standard#Null) && Not(Bool($listBoxConfiguration_o.edited)))

If (($layoutChoice_t="Standard") && Not($openStandardOverride_b))
	
	// FND-68: reproduce a saved View Options choice, whether Fnd.out.lbox came
	//   from the host's own AddField calls or from Fnd_Out_PickOutputColumns's
	//   guess - both happened above, before this point.
	If ($listBoxConfiguration_o.visibleColumns#Null) && ($listBoxConfiguration_o.visibleColumns.length>0)
		Fnd_Out_RestoreVisibleColumns($listBoxConfiguration_o.visibleColumns)
	End if 
	
	// FND-72: reapply a saved text size / row height the same way - both are set
	//   into Fnd.out before the listbox is built, so Fnd_Out_FormMethod's On Load
	//   and (0-On Load) passes pick them up along with everything else.
	If (($listBoxConfiguration_o.fontName#Null) && ($listBoxConfiguration_o.fontName#""))  // "" is the standard font
		Fnd.out.columnFontName:=$listBoxConfiguration_o.fontName
	End if 
	If ($listBoxConfiguration_o.textSize#Null)
		Fnd.out.columnFontSize:=$listBoxConfiguration_o.textSize
	End if 
	If ($listBoxConfiguration_o.rowHeight#Null)
		Fnd.out.columnRowHeight:=$listBoxConfiguration_o.rowHeight
	End if 
	If ($listBoxConfiguration_o.rowPixels#Null)
		Fnd.out.columnRowPixels:=$listBoxConfiguration_o.rowPixels
	End if 
	If ($listBoxConfiguration_o.vAlign#Null)
		Fnd.out.columnVAlign:=$listBoxConfiguration_o.vAlign
	End if 
	If ($listBoxConfiguration_o.spareWidth#Null)
		Fnd.out.columnSpareWidth:=$listBoxConfiguration_o.spareWidth
	End if 
	If ($listBoxConfiguration_o.fillColor#Null)
		Fnd.out.fillColor:=$listBoxConfiguration_o.fillColor
	End if 
	If ($listBoxConfiguration_o.altFillColor#Null)
		Fnd.out.altFillColor:=$listBoxConfiguration_o.altFillColor
	End if 
	
Else 
	
	Fnd_Out_LayoutApply($layoutChoice_t)
	$listBoxConfiguration_o:=Fnd_Out_PrefRead(Fnd.out.currentTable)  // re-read: LayoutApply just re-saved it
	
End if 

Fnd_Out_ApplyColumnOverrides($listBoxConfiguration_o.columnOverrides)  // Titles, formats, alignment and style the user chose

Fnd.out.searchFields:=New collection  // FND-81: this list's search fields only, declared afresh on every open
Fnd.out.searchHint:=""  // FND-81: likewise the hint and tooltip, so each list opens with only its own
Fnd.out.searchTooltip:=""
If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Out_SearchFields")=1)
	EXECUTE METHOD("Fnd_Hook_Out_SearchFields"; *; Table(Fnd.out.currentTable))
End if 

Fnd_Wnd_UseSavedPosition($windowPrefName_t)  // DB041109 - Added the preference name.
$windowReference_i:=Fnd_Wnd_OpenFormWindow($nil_ptr; $formName_t)
Fnd.out.windowReference:=$windowReference_i  // FND-72: so the View Options palette can CALL FORM back into this window

Fnd_Out_ListWindowRegister($windowReference_i; True)

CALL FORM($windowReference_i; "Fnd_Out_FormMethod"; (0-On Load))  // Finalise setting up after the form has loaded

// Start from the classic current selection (whatever Fnd_IO_DisplayTable2 or the
//   Fnd_Hook_IO_DisplayTable hook left it as - ALL RECORDS, a related USE SET, or
//   reduced further) rather than the whole table. Mirrors Fnd_Gen_SelectionChanged,
//   which does the same conversion after Show All. An empty current selection is
//   shown as empty here - Show All remains the route back to the whole table.
// The context label, one per table, names the ORDA optimization context: in
//   client-server the server learns which attributes this table's list reads
//   and sends only those on later pages. It does nothing standalone.
$currentSelection_es:=Create entity selection(Fnd_Gen_CurrentTable->; New object("context"; "Fnd_Out:"+Table name(Fnd_Gen_CurrentTable)))

$formData_o:=New object(\
"listData"; $currentSelection_es.copy(ck shared); \
"tableNum"; Fnd.out.currentTable; \
"sortBy"; ""; \
"tablePtr"; Fnd_Gen_CurrentTable; \
"tableName"; Fnd_VS_TableName(Fnd_Gen_CurrentTable); \
"winRef"; $windowReference_i; \
"lbox"; OB Copy(Fnd.out.lbox); \
"listBoxConfiguration"; $listBoxConfiguration_o)  // Copy the information across (not certain if this is required)

Fnd_Menu_Window_Add  // Add this process to the Windows menu.

EXECUTE METHOD("FND_Host_IO_DisplayDialog"; *; $formName_t; $formData_o; False)

Fnd_Menu_Window_Remove
Fnd_Gen_Trace

Fnd_Pref_SetWindow($windowPrefName_t)
// Only the column widths and order are the list's to save; everything else may have changed while it
//   was open (Manage Layouts, the palette), so read the pref afresh rather than write back the copy from open
$listBoxConfiguration_o:=Fnd_Out_PrefRead(Fnd.out.currentTable)
$listBoxConfiguration_o.columns:=$formData_o.listBoxConfiguration.columns
Fnd_Out_PrefWrite(Fnd.out.currentTable; $listBoxConfiguration_o)

Fnd_Gen_CurrentFormType(Fnd_Gen_NoForm)
Fnd_Gen_MenuBar
CLOSE WINDOW
