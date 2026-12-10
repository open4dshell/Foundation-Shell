//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_Init

// Initializes both the process and interprocess variables used
//   by the Fnd_Out routines.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Apr 25, 2005
// Wayne Stewart 2022-04-21: Rewrite for ORDA
// Wayne Stewart 2026-05-04: Set maxColumns to 5, this was removed by mistake and prevented the "best guess" column choice, when no config is provided by Fnd_Hook_IO_DisplayTable.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart, 2026-12-10 - list setting spareWidth: where the width left over goes
// ----------------------------------------------------

Fnd_Gen_Trace

Fnd_Init

If (Fnd.out=Null)
	Compiler_Fnd_Out
	
	Fnd.out:=New object
	Fnd.out.active:=False  // Assume inactive for each method
	Fnd.out.currentTable:=0
	Fnd.out.recordIDField:=0
	
	Fnd.out.columnFontName:=Storage.font.largeName
	Fnd.out.standardFontName:=Storage.font.largeName  // FND-82: Standard's font, so headless callers have it before Fnd_Out_OpenDialog captures it
	Fnd.out.columnFontSize:=Storage.font.listItem
	Fnd.out.columnRowHeight:=0
	Fnd.out.columnRowPixels:=0  // FND-72: row height in pixels; above zero it outranks columnRowHeight (lines)
	Fnd.out.columnVAlign:=Align center  // Vertical alignment of the cells; a column's own fo_vAlign outranks it
	Fnd.out.columnSpareWidth:="none"  // Where the width left over in the window goes: "none", "last" or "text" (Fnd_Out_FillLastColumn)
	Fnd.out.fillColor:=Null  // FND-72: background / alternate background overrides, Null for the form's own
	Fnd.out.altFillColor:=Null
	Fnd.out.defaultFill:=Null  // What the form itself draws, captured by Fnd_Out_ApplyAppearance's first call
	Fnd.out.defaultAltFill:=Null
	
	Fnd.out.maxColumns:=5  // Wayne Stewart 2026-05-04
	
	Fnd.out.allowCustom:=True  // FND-72: Fnd_Out_AllowCustomColumns's value for this list, counted only once allowCustomSet
	Fnd.out.allowCustomSet:=False
	
	Fnd.out.windowReference:=0  // FND-72: the list window's own ref, for CALL FORM from the palette
	
	Fnd.out.standardVisible:=Null  // FND-72 Phase B1: the Standard layout, captured once by Fnd_Out_OpenDialog
	Fnd.out.standardFields:=Null  // FND-72: every host-defined column, visible or not, captured alongside it
	Fnd.out.standardTextSize:=Null
	Fnd.out.standardRowHeight:=Null
	Fnd.out.devConfig:=New object  // FND-72 Phase B1: developer configuration cache, keyed by table name
	Fnd.out.searchFields:=New collection  // FND-81: the fields the search box looks in, from Fnd_Out_AddSearchField
	Fnd.out.searchHint:=""  // FND-81: Fnd_Out_SearchHint's text for the box, "" for the generated one
	Fnd.out.searchTooltip:=""
	Fnd.out.contextMenu:=New object("items"; New collection; "enabled"; True; "selected"; Null; "row"; 0)  // The right-click menu being built: Fnd_Out_ContextMenuAdd fills it, Fnd_Out_ListBoxMethod renews it at each click
	
End if 

If (Storage.Fnd.Out=Null)
	// The collection is added in a second step: a New shared collection nested
	//   inside the New shared object literal fails with -10724 on 20.8 when the
	//   assignment runs under Use (Storage.Fnd). Verified 2026-09-15.
	Use (Storage.Fnd)
		Storage.Fnd.Out:=New shared object(\
			"paletteWindow"; 0; \
			"paletteProcess"; 0; \
			"frontWindow"; 0; \
			"frontTable"; "")
	End use 
	Use (Storage.Fnd.Out)
		Storage.Fnd.Out.listWindows:=New shared collection
	End use 
	
	Fnd_Gen_RequiredHookMethod("Fnd_Hook_Out_RowStyle")  // Created here, not by Fnd_Gen_Init: only hosts using Fnd_Out need it
	Fnd_Gen_RequiredHookMethod("Fnd_Hook_Out_ContextMenu")  // Likewise: the list's right-click menu, which the host builds and handles
	Fnd_Gen_RequiredHookMethod("Fnd_Hook_Out_SearchFields")  // Likewise: the fields the list's search box looks in
	Fnd_Gen_RequiredHookMethod("Fnd_Hook_Out_Search")  // Likewise: the optional query of the host's own
	Fnd_Gen_GeneratedReport
End if 

If (Storage.Fnd.Out.defaults=Null)  // Fnd_Out_Default's store, added in a second step like listWindows
	Use (Storage.Fnd.Out)
		Storage.Fnd.Out.defaults:=New shared object
	End use 
End if 

If (Storage.Fnd.Out.promptOpen=Null)  // True while a dialog is up over the list with the palette hidden, set by Fnd_Out_PalettePrompt
	Use (Storage.Fnd.Out)
		Storage.Fnd.Out.promptOpen:=False
	End use 
End if 

