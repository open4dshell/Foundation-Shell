//%attributes = {"invisible":true}
// ----------------------------------------------------
// Project Method: aaaMods

// Modification log, by year then date and developer. Never executes.
// Existing methods are bare identifiers; removed or renamed methods stay commented.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by the Foundation authors; earliest entry 2014-02-07
// ----------------------------------------------------

var $Developer_t; $agent_t : Text
var $ModDate_d : Date



/* Developer Key

ARN : Arnaud
CS  : Cannon Smith
DB  : Dave Batton
DN  : Dave Nasralla
DR  : David Robbins
EF  : Ed Fraser
EH  : Ed Heckman
GA  : Guy Algot
GB  : Gary Boudreaux
GBA : Gerald Balzer
JC  : John Craig
JDH : Doug Hall
JPR : Jean Pierre Ribreau
ME  : Mike Erickson
MM  : Mark Mitchenall
RL  : Rob Laveaux
TD  : Tom Dillon
VT  : Vincent Tournier
WBS : Wayne Stewart
WN  : Walt Nelson

Entries from 2013 back to 2000, and the undated block at the end, were
recovered on 2026-09-08 from the "Created by" / "Modified by" lines of
every method header. Header dates were normalised to ISO. Where a header
gave month/day/year with both parts 12 or under, US order was assumed
for everyone except Wayne Stewart, who writes day/month/year.

*/

Case of 
	: (True)  // So no code ever runs
		
	: (Year of($ModDate_d)=2026)
		//MARK:- 2026
		Case of

				//MARK: 24 December

			: ($ModDate_d=!2026-12-24!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.6")
				Fnd_Gen_Load  // notes whether the host is new to Foundation
				Fnd_Gen_RequiredHookMethod  // a new host's startup hook turns DIALOG on
				Fnd_VS_CreateNameLists  // offers the languages, skips Foundation's tables, no copies in the data file

				//MARK: 23 December

			: ($ModDate_d=!2026-12-23!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.6")
				Fnd_Dev_ConvertInputForm  // new: saves a modern copy of an input form beside the original
				Fnd_FCS_ConvertFormLayout  // new: makes room for taller fields in a converted form
				Fnd_FCS_ConvertInputForm  // new: does the conversion, or only reports on the form
				Fnd_IO_InputFormName  // names the form object, so Current form name answers for it
				Fnd_IO_InputFormDialog  // new: DIALOG for the input form; a form object is shown from the host, as 4D crashes otherwise
				Fnd_IO_RecordDialog  // uses it
				Fnd_IO_DisplayRecord2  // the same
				Fnd_IO_DisplayRecord3  // the same
				Fnd_Incl_OpenModal  // the same; the parent's form object no longer reaches the child
				Fnd_IO_UseDialog  // a form set as a form object always opens with DIALOG
				Fnd_IO_InputFormResize  // a form object places its buttons against the window from the start

				//MARK: 22 December

			: ($ModDate_d=!2026-12-22!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_IO_InputFormName  // optional form object, shown in place of the named form
				Fnd_IO_InputFormShown  // new: the form object if set, else the name
				Fnd_IO_DisplayRecord2  // shows the form object; skips the name check when one is set
				Fnd_IO_DisplayRecord3  // shows the form object
				Fnd_IO_RecordDialog  // the same
				Fnd_Incl_OpenModal  // the same; saves and restores it with the name
				Fnd_IO_Init  // the form object starts Null
				Fnd_Wnd_OpenFormWindow  // accepts a form object and sizes the window from it

				//MARK: 21 December

			: ($ModDate_d=!2026-12-21!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_FCS_BuildAddGuide  // new: copies Guide/ and Toolkit/ into Documentation/ for the build, removes them after
				Fnd_FCS_BuildComponent  // calls it around BUILD APPLICATION
				Fnd_Incl_FillLastColumn  // marks the list as laying out and records the widths it sets
				Fnd_Incl_ListBoxMethod  // ignores column events fired by that layout (they recursed until 4D's stack gave out)
				Fnd_Incl_ReadLayout  // ignores a resize that leaves Foundation's width; does nothing when nothing changed

				//MARK: 16 December

			: ($ModDate_d=!2026-12-16!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// Form: Fnd_Dev_Configurator  // The selected item is recognised by its id; comparing objects raised error 15 on 20 LTS
				Fnd_Gen_CfgHookCount  // The same
				Fnd_IO_DisplayRecord2  // The form check takes its table from a local pointer; through a method's result it found no forms when compiled
				Test_Fnd_Incl  // The same

				//MARK: 15 December

			: ($ModDate_d=!2026-12-15!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// Form: Fnd_Slct  // The list opens hidden; the off-form type-ahead buttons, which held the window at 688 or wider, now fit in 440; buttons 80 wide; search box lifted to the heading's baseline and 24 narrower; On Resize notes a user's resizing
				Fnd_Slct_WidthToKeep  // New: the width to remember for a Select dialog: the user's, or what its columns needed; fitting the columns hands it back to automatic
				Fnd_Slct_Reveal  // New: shows the Select list once its columns have their opening widths
				Fnd_Slct_ReadLayout  // A column width the user sets is remembered for that chooser
				Fnd_Slct_ResizeAndShow  // New: restores or fits the Select columns before the list is revealed
				Fnd_Slct_FitColumnsStep  // Reveals the list after the first fit; a column stops at 250 pixels
				Fnd_Slct_WindowSize  // New: the Select window's size from its columns' width and its record count, clamped to the screen
				Fnd_Slct_Dialog  // Sized from its columns and records, not from the last window; the closing rectangle goes to lastGeometry; remembers the window and column widths for each chooser; rows 64 high for a picture column
				Fnd_Slct_WindowGeometry  // A rectangle set is the size of every Select window; with no parameter returns the last closing rectangle
				Fnd_Out_Table  // New: declares the table a list's columns are for, as Fnd_Slct_Table does; raises a bug alert if it is not the list's table; adds and clears no column
				Fnd_Incl_Table  // New: chooses the included list the following Fnd_Incl_AddField calls go to, and checks the table is the list's
				Fnd_Incl_AddField  // New: Fnd_Incl_AddColumn for the list chosen with Fnd_Incl_Table; a field of another table is reached through its one to-one relation
				Fnd_Grid_RelatedPath  // New: the path through the one to-one relation to a field of another table, moved from Fnd_Slct_ResolveField
				Fnd_Slct_ResolveField  // The relation finding moved to Fnd_Grid_RelatedPath; messages unchanged
				Fnd_Incl_UpdateButtons  // Renamed from Fnd_Incl_SetButtons
				//Fnd_Incl_SetButtons  // Retired, emptied, _DeleteMe:=True: now Fnd_Incl_UpdateButtons
				Fnd_Grid_ColumnDef  // New module Fnd_Grid: moved from Fnd_Incl_ColumnDef; a date, time or picture format may be Char(constant)
				Fnd_Grid_ColumnName  // Moved from Fnd_Incl_ColumnName
				Fnd_Grid_ColumnDefaults  // Moved from Fnd_Out_ColumnDefaults; a real keeps the format given, and Char(constant) becomes number text
				Fnd_Grid_InsertColumn  // Moved from Fnd_Out_InsertColumn
				Fnd_Grid_ColumnObjectName  // Moved from Fnd_Out_ColumnObjectName
				Fnd_Grid_FieldPointer  // Moved from Fnd_Out_SearchFieldPointer
				Fnd_Grid_FormulaType  // Moved from Fnd_Out_FormulaType
				Fnd_Grid_FitColumnsWidth  // Moved from Fnd_Out_FitColumnsWidth
				Fnd_Grid_FieldType  // Moved from Fnd_Out_fieldType; the table is required
				Fnd_Grid_FieldName  // Moved from Fnd_Out_fieldName; table 0 gives the plain name
				Fnd_Grid_PrimaryKey  // Moved from Fnd_Out_getPrimaryKey
				Fnd_Gen_TablePointer  // New: a table pointer from a pointer, a table name or a table number
				Fnd_Slct_Table  // New: starts a column definition for the next Select dialog and declares its table
				Fnd_Slct_AddField  // New: adds a Select column from a pointer, a field of a related table, a path or an fo_* object; Fnd_Out_AddField's options
				Fnd_Slct_Sort  // New: the Select dialog's opening sort, by column number, negative for descending; variadic
				Fnd_Slct_FormText  // New: sets and returns the Select dialog's heading and explanation
				Fnd_Slct_AddSearchField  // New: narrows the Select search box to the fields given
				Fnd_Slct_SearchHint  // New: the Select search box's hint and help tip
				Fnd_Slct_ResolveField  // New: a column or search field as a pointer, or a path through the one to-one relation
				Fnd_Slct_SortBy  // New: the orderBy text for the opening sort, from the column numbers
				Fnd_Slct_Reset  // New: forgets the declared columns, sort, search and text after each Select dialog
				Fnd_Slct_FitColumnsStep  // New: one measuring step, moved from Fnd_Slct_FitColumns
				Fnd_Slct_Update  // Renamed from Fnd_Slct_Refresh; the sort arrow follows the first of several sort columns
				//Fnd_Slct_Refresh  // Retired, emptied, _DeleteMe:=True: now Fnd_Slct_Update
				Fnd_Slct_SetFields  // Now shorthand for Fnd_Slct_Table and Fnd_Slct_AddField; fields may be paths or fields of related tables
				Fnd_Slct_SetFormText  // Now a wrapper for Fnd_Slct_FormText
				Fnd_Slct_Record  // The declared columns, sort, search and text are forgotten when the dialog closes
				Fnd_Slct_Fields  // Returns {field; given} column definitions from the pending Fnd_Slct_Table definition
				Fnd_Slct_OnLoad  // Search fields, hint, help tip and opening sort from the pending definition; Find takes the place of a hidden New; taller rows for pictures
				//Fnd_Incl_ColumnDef  // Retired, emptied, _DeleteMe:=True: now Fnd_Grid_ColumnDef
				//Fnd_Incl_ColumnName  // Retired, emptied, _DeleteMe:=True: now Fnd_Grid_ColumnName
				//Fnd_Out_ColumnDefaults  // Retired, emptied, _DeleteMe:=True: now Fnd_Grid_ColumnDefaults
				//Fnd_Out_InsertColumn  // Retired, emptied, _DeleteMe:=True: now Fnd_Grid_InsertColumn
				//Fnd_Out_ColumnObjectName  // Retired, emptied, _DeleteMe:=True: now Fnd_Grid_ColumnObjectName
				//Fnd_Out_SearchFieldPointer  // Retired, emptied, _DeleteMe:=True: now Fnd_Grid_FieldPointer
				//Fnd_Out_FormulaType  // Retired, emptied, _DeleteMe:=True: now Fnd_Grid_FormulaType
				//Fnd_Out_FitColumnsWidth  // Retired, emptied, _DeleteMe:=True: now Fnd_Grid_FitColumnsWidth
				Fnd_Out_fieldType  // Now a wrapper: supplies the output list's table, then calls Fnd_Grid_FieldType
				Fnd_Out_fieldName  // Now a wrapper for Fnd_Grid_FieldName
				Fnd_Out_getPrimaryKey  // Now a wrapper for Fnd_Grid_PrimaryKey
				Fnd_Out_AddField  // The format is chosen before the column defaults, so a Char(constant) format and an object's real format are kept
				Fnd_Slct_TypeAhead  // Extracts with ck keep null, so a missing related record no longer shifts the rows
				Fnd_IO_InputFormMethod  // The inherited buttons are placed before the first draw, so they no longer flash at the top left
				Fnd_IO_InputFormResize  // Optional $inFormSize_b: place against the form's own size
				//Form Fnd_IO_InputForm  // The cog picture is hidden in the form itself
				Fnd_Slct_FitColumns  // New: Cmd-Option-R fits the columns to their contents, as in a list window; shared, with Fnd_Out_FitColumns' signature, the steps in Fnd_Slct_FitColumnsStep
				Fnd_IO_DisplayRecord  // Form-name check removed: it ran before the hook could set the name
				Fnd_IO_DisplayRecord2  // Checks the input form exists after Fnd_Hook_IO_DisplayRecord

				//MARK: 14 December

			: ($ModDate_d=!2026-12-14!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				Fnd_Incl_ColumnName  // Optional listbox name, for Fnd_Slct
				Fnd_Slct_WindowGeometry  // New: gets and sets the Select window's rectangle, saved when it closes
				Fnd_Slct_UpdateButtons  // New: Choose and the Return trap follow the highlighted row
				Fnd_Slct_SearchInput  // New: the Select search box, drawn as Fnd_Out's, at the top right
				Fnd_Slct_SearchRun  // New: the search box narrows the rows to those with the text in any text column
				Fnd_Slct_Find  // New: the Find button opens Foundation's Find dialog for the listed table
				Fnd_Slct_SearchClear  // New: the search box's clear button
				Fnd_Slct_TypeAhead  // New: type-ahead in the Select list on the sorted column, from off-form key buttons
				Fnd_Slct_Source  // New: the dialog's starting entity selection from Empty, Current, All or a set, leaving the table's selection alone
				Fnd_Slct_SetFormText  // New: sets the Select dialog's two lines of text
				Fnd_Slct_SetFields  // New: chooses the Select dialog's columns; variadic, with both declaration forms
				//Fnd_Slct_Refresh  // New: rebuilds the Select listbox's rows, search and sort
				Fnd_Slct_RecordNumber  // New: an entity's record number, made the current record as GOTO RECORD does
				Fnd_Slct_Record  // New: the Select dialog, now an entity-selection listbox; returns a record number, New record or No current record
				Fnd_Slct_ReadLayout  // New: reads the Select listbox's column order and widths
				Fnd_Slct_OnLoad  // New: the Select form's On Load
				Fnd_Slct_LoadIcon  // New: the Select dialog's icon picture
				Fnd_Slct_ListBoxMethod  // New: the Select listbox's events: double-click, header sort, column layout
				Fnd_Slct_Init  // New: Fnd.Slct, the module's process state
				Fnd_Slct_Info  // New: version and name
				Fnd_Slct_Icon  // New: sets the Select dialog's icon
				Fnd_Slct_HideControls  // New: kept from the old Select component; there are no developer controls now
				Fnd_Slct_FillLastColumn  // New: the last Select column widens to fill the listbox
				Fnd_Slct_Fields  // New: the fields shown, chosen or the first two after the primary key
				Fnd_Slct_Dialog  // New: opens the Select window as a sheet, or a movable dialog on Windows

			: ($ModDate_d=!2026-12-14!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_List_ChoiceList  // OK saved before the host lookup, so Cancel returns OK=0
				Fnd_List_CommandDialog  // Ignores an out-of-range choice

				//MARK: 13 December

			: ($ModDate_d=!2026-12-13!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				Fnd_Out_fieldName  // Optional table: returns the Fnd_VS virtual field name

				//MARK: 12 December

			: ($ModDate_d=!2026-12-12!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_Gen_CfgIconWarnings  // New: the icon converter's Warnings column, an enlarged source flagged
				Fnd_Tlbr_IconSource  // Optional dark flag: hand-made _dark_a/_dark_b pictures chosen for the dark strips
				Fnd_Tlbr_IconConvert  // Uses _dark_a/_dark_b pictures for the dark strips
				Fnd_Gen_CfgIconHostSet  // New: the host's own toolbar pictures, counted; Fnd_Gen_CfgIconHostLoad pre-loads them into the converter (rows marked Already converted), Fnd_Gen_CfgPageHtml reports them; loads dark pictures, a _dark name is never an icon
				Fnd_Gen_CfgIconConverter  // New: the toolbar icon converter, a dialog that turns dropped pictures into the modern toolbar's files; a tool of Fnd_Dev_Configurator
				Fnd_Gen_CfgIconName  // New: Pascal case name for an icon
				Fnd_Gen_CfgIconFiles  // New: the files in what was dropped, folders searched
				Fnd_Gen_CfgIconGroup  // New: groups pictures into icons by name and size; _dark_a/_dark_b/_dark pictures join their icon; fills sizeText and warnText
				Fnd_Gen_CfgIconExists  // New: whether an icon name's twelve files are in the host
				Fnd_Gen_CfgIconCheck  // New: cleans a name and flags a name that exists
				Fnd_Gen_CfgIconPreview  // New: the converter's four previews
				Fnd_Gen_CfgIconRun  // New: writes the ticked icons
				Fnd_Gen_CfgIconCanDrop  // New: On Drag Over answer
				Fnd_Gen_CfgIconUpdate  // New: the converter's buttons
				Fnd_Gen_CfgIconDrop  // New: On Drop into the converter's list
				Fnd_Gen_CfgIconRemove  // New: Remove and Clear
				Fnd_Gen_CfgIconDoConvert  // New: the Convert button
				Fnd_Tlbr_IconSource  // New: the smallest source picture at least as large as a strip needs
				Fnd_Tlbr_IconBase64  // New: a picture file as base64 text
				Fnd_Dev_Configurator  // New: a dialog to configure or reinstall Foundation options in the host: host forms, database methods, toolbar mode and icon sets, hook review, preference reset
				Fnd_Gen_CfgItems  // New: the Configurator's list of items
				Fnd_Gen_CfgInstall  // New: carries out the ticked items
				Fnd_Gen_CfgFormsReinstall  // New: replaces the host's Foundation forms, backed up first
				Fnd_Gen_CfgStartup  // New: the host's On Startup and On Exit methods, from Fnd_Gen_InstallerRun
				Fnd_Gen_CfgToolbarMode  // New: classic or modern toolbar of the host
				Fnd_Gen_CfgPrefCategory  // New: which group of preferences a stored preference belongs to
				Fnd_Gen_CfgPrefsReset  // New: removes this user's window, list layout and toolbar preferences
				Fnd_Gen_CfgPageHtml  // New: the Configurator's pages
				Fnd_Gen_CfgPageShow  // New: shows a page in the Configurator's web area
				Fnd_Gen_CfgFormUpdate  // New: the Configurator form's controls
				Fnd_Gen_CfgHookCount  // New: counts the hooks for review after the hooks page shows
				Fnd_Gen_CfgProgressNew  // New: the Configurator's progress bar, centred over its window
				Fnd_Gen_CfgOptionsSave  // New: the Configurator's choices into the item
				Fnd_Gen_CfgRowAction  // New: Add to Install, Remove from Install and Open
				Fnd_Gen_CfgRunInstall  // New: the Install button
				Fnd_Gen_InstallerRun  // Closing line pointing to Fnd_Dev_Configurator; database methods made by Fnd_Gen_CfgStartup
				Fnd_Gen_HookBackupTidy  // Tidies the "Host forms" backup folders too
				Fnd_Dev_ToolbarIconsConvert  // New: turns the host's own _a/_b toolbar pictures into modern Round, 24 and 16 strips
				Fnd_Tlbr_IconConvert  // New: one icon's twelve modern files; optional pictures by size
				Fnd_Tlbr_IconStrip  // New: draws one strip through SVG
				Fnd_Tlbr_ModernIcon  // A host's own icon in Round and Small versions
				Fnd_Out_ViewOptionsShow  // New: shows or hides the View Options palette (and its menu item) or its Toolbar Appearance section
				Fnd_Out_ViewOptionsSections  // New: the palette's Toolbar Appearance and List Appearance sections, with disclosure triangles
				Fnd_Out_ViewOptionsProcess  // Shows the palette again in the same window after a colour scheme change
				Fnd_Tlbr_UserAppearance  // New: the user's own toolbar appearance and colour scheme, saved in their preferences
				Fnd_Tlbr_RedrawAll  // New: redraws the toolbar in every window
				Fnd_Tlbr_RedrawForm  // New: redraws the current form's toolbar
				Fnd_Tlbr_Appearance  // The user's choice from View Options wins
				Fnd_Menu_BuildMenuBar  // View Options item only when Fnd_Out_ViewOptionsShow allows it
				Fnd_Menu_ViewOptions  // Does nothing when the palette is hidden
				Fnd_Out_ViewOptionsFront  // The View Options item may be absent
				Fnd_FCS_Constants  // Fnd_Out_ViewOptionsPanel and Fnd_Out_ViewOptionsToolbar
				Fnd_Dev_ToolbarMode  // New: switches Fnd_Tlbr_Toolbar between the stored classic and modern toolbars
				Fnd_Gen_HostFoldersMatch  // New: whether two folders hold the same files
				Fnd_Gen_InstallerItems  // Fnd_Tlbr_ToolbarClassic and Fnd_Tlbr_ToolbarModern
				Fnd_Gen_InstallerRun  // The stored classic and modern toolbars
				Fnd_Gen_InstallHostForm  // Pictures in subfolders of the archive's Resources are copied too
				Fnd_Gen_HostFileStates  // A modern Fnd_Tlbr_Toolbar is compared with Fnd_Tlbr_ToolbarModern
				Fnd_Shell_ShutdownLog  // New: a stage of a quit and the processes running, to a log file in the host's Logs folder; only when turned on
				Fnd_Shell_Quitter  // Logs each stage of a quit, and why it was cancelled
				Fnd_Shell_QuitAllProcesses  // Logs the processes it waits for every 3 seconds, and those left at the timeout
				Fnd_Wnd_CloseAllWindows  // During a quit, logs the windows it waits for every 3 seconds
				Fnd_Shell_ShutdownLogEnable  // New: turns the shutdown log on or off; off by default
				Fnd_FCS_BuildComponent  // FND-137: build number and commit in the Get Info string and InfoPlist.strings when the export carries them
				Fnd_Info  // "build": the build number and commit
				//Form Fnd_Art_About  // Foundation tab shows the version and build
				
				//MARK: 11 December
				
			: ($ModDate_d=!2026-12-11!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_Out_SearchRun  // A cleared search box goes to Fnd_Hook_Out_Search too, so a host filter survives it
				Fnd_Gen_HookTemplate  // Fnd_Hook_Out_Search template: empty text now arrives
				Fnd_Tlbr_ModernIcon  // Icon sets, per button too; the alternative picture folder first; Foundation's own copy before the classic picture
				Fnd_Tlbr_Button_Add  // Optional icon set for the button
				Fnd_Tlbr_Button_Insert  // Optional icon set for the button
				Fnd_Tlbr_Button_Icon  // Optional icon set for the button
				Fnd_Gen_InstallerRun  // Toolbar icon sets: a tab of examples each, a box for each, copied when ticked
				Fnd_Gen_InstallerIconHtml  // New: the Toolbar icons section, with its tabs and previews
				Fnd_Tlbr_Appearance  // Icons setting: Lucide, Phosphor or Classic
				Fnd_Tlbr_IconStem  // New: the bare name of a toolbar icon
				Fnd_Dev_ToolbarIcons  // New: copies an icon set, or chosen icons, into the host
				Fnd_FCS_Constants  // Fnd_Tlbr_Icons and its values
				
				//MARK: 10 December

			: ($ModDate_d=!2026-12-10!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_Out_ColumnReplayFit  // New: a replayed width that overflows the list goes back to the declared width
				Fnd_Out_FormMethod  // Fits the saved widths before replaying them
				Fnd_Out_OpenDialog  // Drops column order, widths and visible columns saved against other Standard columns; restores spareWidth
				Fnd_Out_PrefWrite  // Records the Standard columns the state was saved with
				Fnd_Out_FitColumns  // New: fits the list's columns to the first screens of rows
				Fnd_Out_FitColumnsStep  // New: measures one screen, then scrolls on or sets the widths
				Fnd_Out_FitColumnsWidth  // New: the width a fitted column gets
				Fnd_Menu_FitColumns  // New: Select > Fit Column Widths
				Fnd_Menu_BuildMenuBar  // Fit Column Widths item, Cmd-Option-R
				Fnd_Out_ViewOptionsFront  // Enables Fit Column Widths with View Options
				Fnd_Out_ViewOptionsApply  // "fit" action, from the palette's Fit Column Widths button; applies, saves and resets spareWidth
				Fnd_Out_SpareWidthTarget  // New: the column that takes the list's spare width
				Fnd_Out_FillLastColumn  // The spare width goes where spareWidth says: none (the default), last or widest text column
				Fnd_Out_Init  // Fnd.out.columnSpareWidth
				Fnd_Out_Default  // New tag spareWidth
				Fnd_Out_AppearanceMerge  // Merges spareWidth
				Fnd_Out_ApplyDefaults  // Applies spareWidth
				Fnd_Out_ViewOptionsState  // Carries spareWidth
				Fnd_Out_ViewOptionsRedraw  // Spare width popup in the palette
				Fnd_Out_LayoutList  // Standard layout carries spareWidth
				Fnd_Out_LayoutApply  // Applies spareWidth; a layout without one means none
				Fnd_Out_LayoutSaveAs  // Saves spareWidth
				Fnd_Out_LayoutSaveBuiltIn  // Saves spareWidth
				Fnd_Out_LayoutPublish  // Publishes spareWidth
				Fnd_FCS_Constants  // Fnd_Out_SpareWidth and its values; Foundation Toolbar group
				Fnd_Tlbr_Appearance  // The Strip setting is now Background
				Fnd_Tlbr_ModernButtons  // Custom button style, so Windows draws no hover box; minimum width 40
				Test_Fnd_Out  // Tests Fnd_Out_ColumnReplayFit, Fnd_Out_FitColumnsWidth, Fnd_Out_SpareWidthTarget and the spareWidth setting

				//MARK: 9 December

			: ($ModDate_d=!2026-12-09!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_Tlbr_Appearance  // New: how the modern toolbar form looks
				Fnd_Tlbr_ModernButtons  // New: lays out the modern toolbar form's native buttons
				Fnd_Tlbr_ModernIcon  // New: finds a modern button's icon
				Fnd_Tlbr_TintUpdate  // New: shows the modern form's strip tint
				Fnd_Tlbr_Object_Draw  // Optional size, for native buttons
				Fnd_Tlbr_UpdateButtons  // Hands the modern form to Fnd_Tlbr_ModernButtons
				Fnd_Tlbr_UpdateBackground  // Moves and shows the tint
				Fnd_Tlbr_StatusMessage  // Shows and hides the info bar's tint
				Fnd_Tlbr_Init  // Holds the appearance settings
				Test_Fnd_Tlbr  // Tests Fnd_Tlbr_Appearance

				//MARK: 8 December

			: ($ModDate_d=!2026-12-08!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_Prnt_Alert  // Can be called from a preemptive process
				
				Fnd_Sort_Init  // Thread-safe, as is all of Fnd_Sort but Display and OrderByEditor
				
				Fnd_Reg_Alert  // Can be called from a preemptive process, as can CreateTable and SetHostVars
				
				Fnd_VS_ApplyFieldTitles  // Can be called from a preemptive process, as can ApplyTableTitles
				Fnd_VS_SetFieldTitle  // Thread-safe, as are HandleError, ReplaceString, SetFieldTitles, SetTableTitle, SetTableTitles, ShowTable and UseNameLists
				
				Fnd_Pref_SetWindow  // Thread-safe, if it is passed the coordinates
				Fnd_Pref_Alert  // Can be called from a preemptive process, as can CreateTable and GetProcessWindowRef
				
				Fnd_SqNo_Distributor  // Thread-safe, as are CreateTable, IsInDesignGroup and Put2
				
				Fnd_Ext_TextLines  // Can be called from a preemptive process
				Fnd_Test_End  // Thread-safe
				
				Fnd_Msg_QuitBackgroundProcess  // Thread-safe
				
				Fnd_Log_FormEventAsText  // Thread-safe, as is Fnd_Log_CreateTable
				
				Fnd_Gen_AskCooperative  // New: runs a method in a cooperative process and returns its answer
				Fnd_Gen_AnswerCooperative  // New: the method that process runs
				Fnd_Gen_Alert  // Can be called from a preemptive process, as can CanCallHostMethod, ComponentData, LaunchAsNewProcess and PlugInAvailable
				Fnd_Gen_CurrentFormType  // Thread-safe: no longer looks at the frontmost window, which made no difference to the answer
				
				Fnd_Gen_ListToArray  // New: LIST TO ARRAY for Foundation's own lists, from any process
				Fnd_Gen_StoreList  // New: the part of it that is not thread-safe
				//  The 14 Fnd_xxx_Localize methods and Fnd_Gen_SetLocalizationStrings use it, and are thread-safe
				
				// Preemptive: the Info methods of Art, Bttn, Cmpt, Dlg, Find, IO, Incl, Menu, Nav, Prnt, Rec, Sort, Tlbr and Wnd are thread-safe, for Fnd_Gen_ComponentInfo
				Fnd_Reltd_Init  // Thread-safe, as are GetManyKeys, GetOneKeys, Info and SetName
				Fnd_Obj_LoadFromFile  // Thread-safe
				Fnd_Msg_Broadcast  // Thread-safe
				Fnd_Msg_Send  // When preemptive, wakes the background process until it answers: it could be woken just before it paused
				Fnd_Msg_BackgroundProcess  // Says when it is about to pause, in Storage.Fnd.Msg.idle
				Fnd_Tbl_Init  // Thread-safe, as is Fnd_Tbl_UserCanAccess
				Fnd_Reg_Load  // New, private: the once per session part of Fnd_Reg_Init, which is not thread-safe
				Fnd_Reg_Init  // Thread-safe, as are the shared Fnd_Reg methods that have no dialog, and Fnd_RegG_GenerateUnlockCode
				Fnd_Reg_VerifyRecord  // Reports a bad record with Fnd_Gen_BugAlert when preemptive
				Fnd_Pswd_Init  // Thread-safe, as are GeneratePassword, GetValidCharacters, CustomCharacters, ExcludeCharacters, MaxLength, MinLength and the Use methods
				Fnd_Date_LoadMonths  // New, private: 4D's own month names, for Fnd_Date_MonthName
				Fnd_Date_Init  // Thread-safe, as are DateToString, MonthName and StringToDate
				Fnd_VS_Load  // New, private: the part of Fnd_VS_Init that is not thread-safe, giving 4D the titles
				Fnd_VS_Init  // Thread-safe, as are AddTable, FieldName, GetFields, GetTables, Info, NbrValidFields, TableName and WasSubtable
				Fnd_SqNo_TableName  // Thread-safe, as is Fnd_Shell_OpenTableAdd
				Fnd_Gen_FindComponent  // New, private: the search from Fnd_Gen_ComponentAvailable
				Fnd_Gen_ComponentAvailable  // Thread-safe, as are Assert, ComponentCheck, ComponentInfo, CurrentTable, FieldIsVisible and Info
				Fnd_Test_Assert  // Thread-safe
				Fnd_Shell_FindMethod  // New, private: looks for a host method on behalf of a preemptive process
				Fnd_Shell_DoesMethodExist  // Thread-safe, as are Fnd_Shell_CommandWrapper, Fnd_Shell_IsRunning and Fnd_Shell_ProcessName
				Fnd_Shell_Init  // Thread-safe. Initialized is set after the strings are loaded, not before
				Fnd_Data_Load  // New, private: the part of Fnd_Data_Init that is not thread-safe, reading the list of titles
				Fnd_Data_Init  // Thread-safe, and with it every shared Fnd_Data method
				Fnd_SqNo_Load  // New, private: the part of Fnd_SqNo_Init that is not thread-safe, the table and the strings
				Fnd_SqNo_LoadIDField  // New, private: asks Fnd_Hook_SqNo_SetIDField for a table's ID field
				Fnd_SqNo_Get  // Thread-safe, as are Enable, Fix, GetMany, IDFieldPtr, Put, Set and SetRecordID. Wakes the Distributor until it answers: a preemptive caller could wake it just before it paused
				Fnd_Gen_VerifyStructureItem  // Thread-safe
				Fnd_Gen_GetString  // Thread-safe
				Fnd_Pref_LoadLegacyPrefs  // A damaged legacy preferences file sent Fnd_Pref_ErrorHandler into an endless loop at startup
				Fnd_Pref_Load  // New, private: the part of Fnd_Pref_Init that is not thread-safe, the table and the strings
				Fnd_Pref_Init  // Thread-safe. Waits until the preferences have been read: a process arriving during the load could store its default over a real value
				Fnd_Pref_UserName  // Thread-safe. Other processes wait while it reloads
				Fnd_Pref_SavePrefs  // Thread-safe, as are the Get and Set methods (not Fnd_Pref_SetWindow), Fnd_Pref_Remove and the load and save methods they use
				Fnd_Pref_ErrorHandler  // In a preemptive process, reports through Fnd_Gen_BugAlert instead of an alert
				Fnd_Gen_RunCooperative  // New, private: runs a method that is not thread-safe, from any process, and waits for it
				Fnd_Gen_RunLoader  // Uses Fnd_Gen_RunCooperative
				Fnd_Loc_GetString  // Thread-safe: a missing string list is loaded through Fnd_Gen_RunCooperative
				Fnd_Loc_LanguageCode  // Thread-safe, setting the language as well as reading it
				Fnd_Loc_Info  // Thread-safe, as is Fnd_Loc_SetLocalizationStrings

				//MARK: 7 December

			: ($ModDate_d=!2026-12-07!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// Preemptive: Fnd_Log marked capable, so its writer and timer run preemptively in a compiled host
				Fnd_Log_Init  // safe when preemptive processes arrive together; reads the database name before locking Storage.Fnd
				Fnd_Log_This  // two rollovers in the same second no longer share an archive name: the second overwrote the first
				Fnd_Gen_BugAlert  // thread-safe
				Fnd_Gen_BugAlertDialog  // the dialog from Fnd_Gen_BugAlert
				Fnd_Init  // safe when preemptive processes arrive together; starts Fnd_FontDiscovery once per session: headless, every call started a process
				// Preemptive: the non-UI shared methods that are thread-safe are marked capable (Data, Date, Ext, File, Gen, List, Log, Msg, Obj, Pref, Pswd, Reg, RegG, Shell, SqNo, SVG, Tbl, Text)
				Fnd_Gen_RunLoader  // runs a module's once per session setup: here, or in a cooperative process when the caller is preemptive
				Fnd_Gen_Load  // the once per session setup from Fnd_Gen_Init
				Fnd_Gen_Init  // thread-safe; Initialized is now set when the setup has finished, not when it starts
				Fnd_Text_Load  // the list loading from Fnd_Text_Init
				Fnd_Text_Init  // thread-safe
				Fnd_Text_Wrap  // no longer calls Fnd_Text_Init
				Fnd_Incl_ButtonMethod  // optional form event parameter, so a button can be tested from code; header names the buttons as they are now
				Compiler_Fnd_MethodParameters  // typing for Fnd_Incl_ButtonMethod $1
				Fnd_Incl_AddRow  // Option-click on Add no longer creates a blank row in a list with no enterable column: it opens the input form
				Fnd_IO_RouteClassify  // whole-word match: JSON Validate no longer counts as On Validate, so it neither raises the alert nor keeps a form on MODIFY RECORD
				Fnd_FCS_OnValHandling  // as above
				Fnd_FCS_OnValExtract  // as above
				Test_Fnd_IO_Routes  // JSON Validate cases
				Test_Fnd_FCS_OnValConvert  // as above
				Fnd_Incl_FillLastColumn  // places the listbox and buttons on every resize: a list on a second tab fits a window that is not the form's own size
				Fnd_Incl_AttachIn  // no longer places them

				//MARK: 3 December

			: ($ModDate_d=!2026-12-03!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_Gen_HookAliases  // new: finds where old $0/$1 code meets the template's #DECLARE names, notes only
				Fnd_Gen_HookPropose  // aliases property; the params warning also shows for a commented-out proposal that has aliases; the developer's lines go between the template's arrows, arrow lines in them are not carried
				Fnd_Gen_HookMerge  // banner lists the new names of $0, $1 etc. and the simplest edit; the template's own arrows are kept, only the banner is removed
				Compiler_Fnd_MethodParameters  // typing for Fnd_Gen_HookAliases
				Fnd_Gen_HookReviewAct  // merge confirmation is a three-button Fnd_Dlg with OK, Don't Tell Me Again; empty merge asked about on activate
				Fnd_Gen_HookTemplate  // Administration and Print: Fnd_List_Clear to offer only your own commands; every gap carries its arrow lines (//▼▼▼ above, //▲▲▲ below)
				Fnd_Gen_HookUpdate  // the host is normalised the same way as the templates, so arrows do not make a current hook look edited; changeNotes lists the notes of the versions newer than the hook's base
				Fnd_Gen_HookNormalise  // arrow lines are ignored in comparisons (also build-hooktemplates.py)
				Test_Fnd_Gen_Hook  // normalise ignores arrows; proposals keep one pair of arrows
				Fnd_Gen_HookReview  // skipMergeConfirm starts False; menu bar and Window menu item for the review process
				Fnd_Gen_HookReviewPage  // a merged hook has its own verdict line; lists changeNotes under the verdict; the comments verdict adds "Update is safe" when nothing needs checking
				Fnd_Tlbr_FormMethod  // On Resize lays the buttons out again for every style, not only Small: a toolbar wider than the host form's design width no longer stretches or loses buttons

				//MARK: 2 December

			: ($ModDate_d=!2026-12-02!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				Fnd_Gen_HookMerge  // new: Merge by Hand for the hook review; writes the template and a temporary method, opens both side by side, finishes and cleans up
				Fnd_Gen_HookApply  // new mode "code" writes the text passed as a third parameter
				Fnd_Gen_HookReviewAct  // Update and Edit replaced by Merge by Hand; merges finished on activate and OK; Update disabled when old $0/$1 code meets a #DECLARE
				Fnd_Gen_HookReview  // initial status, temporary method cleanup, unfinished-merge alert
				Fnd_Gen_HookReviewPage  // decisions merging and merged
				Fnd_Gen_HookUpdate  // proposal date is ISO
				Compiler_Fnd_MethodParameters  // typing for Fnd_Gen_HookMerge and Fnd_Gen_HookApply $3

			: ($ModDate_d=!2026-12-02!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_List_SetLoadedList  // new, shared (FND-103): the host's formula hands a loaded list reference back; stored in Fnd.List.loadedListRef
				Fnd_List_EditOne2  // gets the list reference through Fnd_List_SetLoadedList, not a pointer to listRef_i
				Fnd_List_UpdateItemsList  // as above
				Fnd_List_ListToRecord  // as above
				Compiler_Fnd_List  // listRef_i removed
				Compiler_Fnd_MethodParameters  // typing for Fnd_List_SetLoadedList
				Fnd_Dev_Macro  // new, shared: inserts a code-editor macro's text, dated YYYY-MM-DD; called from Macros v2/Fnd Macros.xml
				Fnd_Dev_MacroTemplate  // new: the text of each Foundation macro
				Fnd_Dev_MacroTemplate  // AccessStorage and AccessSingleton: getter/setter templates backed by Storage or a shared singleton
				Compiler_Fnd_MethodParameters  // typing for the two macro methods and Fnd_FCS_BuildAddMacros
				// ____________Test_Index, ____________Test_Index2  // Deleted: a hand-kept test register and its listing; Fnd_FCS_TestRunner finds Test_Fnd_@ by name
				Fnd_FCS_BuildAddMacros  // new: copies Macros v2 beside Foundation.4DZ in the built component, re-signing a bundle build (BUILD APPLICATION copies neither)
				Fnd_FCS_BuildComponent  // calls Fnd_FCS_BuildAddMacros once the component is staged

				//MARK: 1 December

			: ($ModDate_d=!2026-12-01!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// Fnd_Incl_FixBindings, Fnd_Incl_FixFormJSON  // Deleted: flagged _DeleteMe
				// Compiler_Constants, Compiler_Fnd_Bttn, _Find, _Gen, _IO, _Loc, _Log, _Menu, _Nav, _Pref, _Rec, _Shell, _Sort, _SqNo, _VS  // Deleted: emptied and flagged _DeleteMe
				// _Testing, aaa_Test_Fnd, Util_StripTokens, MethodExport  // Deleted: scratch and placeholder methods
				// Fnd_Log_CloseLog2, Fnd_FCS_ListToTextFile, Fnd_FCS_TrnsListToJSON  // Deleted: nothing called them
				Compiler_Fnd_MethodParameters  // typing entries for the deleted methods removed
				Fnd_FCS_WriteDocumentation  // the _Testing exceptions removed with the method
				Fnd_Shell_Storage  // header: Shared, as its attributes say; filed in Fnd_Shell
				// ____________Test_Index  // registers Test_Fnd_FCS_OnValConvert, _FCS_Sanity, _Gen_Diff, _Gen_Hook, _IO_Routes and _Incl; the two scratch entries gone
				//Form Fnd_Incl_List  // unused Images/Fnd_Incl_HideThisPicture.png removed: the picture is /RESOURCES/logo.png
				// Fnd_Incl_FixBindings  // emptied (_DeleteMe): included lists are the Fnd_Incl_List subform, so no host form is rewritten
				// Fnd_Incl_FixFormJSON  // emptied (_DeleteMe), as Fnd_Incl_FixBindings
				//Form Fnd_TemplateObjects  // removed: the Fnd_Incl_List subform replaces the listbox and buttons it held
				//Form Fnd_IO_InputForm  // the inherited filter panel objects and their five object methods removed: the panel is in the subform
				Test_Fnd_Incl  // the Fnd_Incl_FixFormJSON section removed
				Fnd_Incl_ParentKey  // Get last field number goes through Fnd_Shell_CommandWrapper: renamed in 20 R10, unknown to 21 R5 by the old name
				//Form Fnd_Incl_List  // a cover for the form editor: a list shape, the cogs and "Foundation Included List", all hidden at runtime
				Fnd_Date_LocalTimestamp  // preemptive capable (Wayne): ___TotalDataExport calls it from a preemptive process
				Fnd_Nav_WindowWidth  // falls back to size 12 while Storage.font is empty (font discovery not yet run, or headless) instead of Null+1
				Fnd_Gen_HookUpdate  // a hook nearest the current template but lacking a line of its code is offered as "compare", not "none": FPS's Find and Query Editor hooks were skipped
				Fnd_Sort_Display  // refreshes a Fnd_Out list to the new order itself; with a Sort hook nothing did
				Fnd_Menu_Sort  // the refresh it did around Fnd_Sort_Display moved into Fnd_Sort_Display
				Fnd_Menu_QueryEditor  // optional $skipHook_b: the Find hook's Option branch reaches 4D's Query Editor, not the Query Editor hook
				Fnd_Gen_HookTemplate  // Shell_Find, _Sort, _QueryEditor and _ModifyRecords gain $doAction_b: set it False to stop Foundation's action
				Fnd_Gen_HookReviewAct  // "open": the review window's Open button and a double-click in its list open the selected hook at any stage (Wayne)
				Fnd_Gen_HookTemplate  // Shell_Find, _Sort, _QueryEditor, _ModifyRecords, _NavPalette: Foundation sets $option_b and $currentTable_ptr (ModifyRecords: $currentTable_ptr; NavPalette: nothing, a setup hook), then your code, then Foundation's action
				Fnd_Gen_RequiredCompilerMethod  // Compiler_Fnd_HookAndHost declares the toolbar's 20 Fnd_Tlbr_ButtonImageN_pic, so a host set up by the installer alone compiles

				//MARK: 30 November

			: ($ModDate_d=!2026-11-30!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_List_ChoiceList  // form: the list box column is This.value, so the choices show again (blank since FND-103); also the Loc editor's three lists and the SqNo reuse list
				Fnd_Dev_HookReview  // new, shared: reopens the hook review window on demand
				Fnd_Gen_HookUncommentKeys  // new: the keys of a hook's lines without leading comment marks, so the review diff lines up code with its commented copy
				Fnd_Gen_HookIsOpen  // new: True when a Method Editor window shows the method, so the review window can ask first
				Fnd_Gen_HookPropose  // a rewrite of Foundation's own code now comes back as the whole body commented out, not filtered pieces; keeps the host's creation date
				Fnd_Gen_HookReviewAct  // actions now show, keep, update, updateedit, ok, activate; OK writes the Update rows and records the Keep rows
				Fnd_Gen_HookReviewPage  // decisions keep and update; the commented warning; matches commented lines by their uncommented keys
				Fnd_Gen_HookReview  // header only: the new buttons
				Fnd_Out_SynchroniseSelection  // also builds "UserSet" from the highlighted rows (FND-126)
				Fnd_Out_ListBoxMethod  // calls it when the highlight changes, so host code reading "UserSet" sees the rows
				//Form Fnd_Incl_List  // new (branch fnd-125-subform): the included list as a subform published to hosts, with its listbox, buttons and filter panel
				Fnd_Incl_AttachIn  // new: the part of Attach that runs in the list's subform
				Fnd_Incl_AddColumnIn  // new: the part of AddColumn that runs in the list's subform
				Fnd_Incl_InSubform  // new: True in the named list's subform
				Fnd_Incl_AttachPending  // new: finishes attaching a list whose subform was on a page not shown yet
				Fnd_Incl_Attach  // keeps the work for Fnd_Incl_AttachPending when the subform is not there yet
				Fnd_Incl_AddColumn  // keeps the column for Fnd_Incl_AttachPending when the subform is not there yet
				Fnd_IO_InputFormMethod  // On Page Change finishes attaching lists on the page shown
				Fnd_Incl_FilterMethod  // Return and Enter matched by character code: Backspace compared equal to them as text
				Fnd_Incl_AddRow  // a row added in place goes at the end of the list until it is next sorted
				Fnd_Incl_Attach  // the list is a subform container: its state becomes the subform's Form, and the rest runs there; no longer DIALOG only
				// Fnd_Incl_FixBindings  // new: points a pasted, renamed included listbox's bindings and buttons at its name, in the host's form file
				// Fnd_Incl_FixFormJSON  // new: the same on a form's JSON in memory
				Fnd_Incl_Attach  // the first Attach of a list in a session runs Fnd_Incl_FixBindings, interpreted only
				//Form Fnd_TemplateObjects  // new: an included list and its Add, Edit and Delete picture buttons, to copy onto input forms
				Fnd_Incl_AddRow  // new (FND-125 stage 6): Add: a child in place on an enterable list, or a new child in its input form, linked to the form's record
				Fnd_Incl_DeleteRow  // new: Delete: one confirmation, onDeleteRow, then the delete
				Fnd_Incl_CellChanged  // new: a changed cell, through onCellChange, saved as it is left
				Fnd_Incl_Callback  // new: calls a list's host callback
				Fnd_Incl_SaveEntity  // new: saves or drops a row, an error the database raises becoming a failed status
				Fnd_Incl_SaveError  // new: SaveEntity's error handler; keeps Last errors, read inside the handler, where it is reliable
				Fnd_Incl_SaveFailed  // new: onSaveError, or an alert, then the row read again
				Fnd_Incl_ParentKey  // new: the children's field linked to the form's record, and its key
				Fnd_Incl_ListBoxMethod  // records a cell's value before entry; saves it on data change; ends entry before a double-click opens a row
				Fnd_Incl_ButtonMethod  // <list>-Add and <list>-Delete
				Fnd_Incl_SetButtons  // enables and greys Add and Delete
				Fnd_Incl_InsertColumn  // makes an fo_enterable column enterable
				Fnd_Incl_AddColumn  // only the children's own attributes can be enterable
				Fnd_Incl_Attach  // turns on every event the listbox method handles
				Fnd_Incl_OpenModal  // index -1 opens a new child with the given field values
				Fnd_IO_RecordDialog  // optional field values for a new record
				Fnd_Incl_LayoutSave  // new (FND-125 stage 5): saves an included list's column order, widths and sort as a local preference
				Fnd_Incl_LayoutPosition  // new: where an added column goes in the saved order
				Fnd_Incl_Attach  // reads the saved layout for the form, list and relation path; its sort wins over orderBy
				Fnd_Incl_AddColumn  // places and sizes the column from the saved layout
				Fnd_Incl_ReadLayout  // saves the layout after a column is resized or moved
				Fnd_Incl_FilterShow  // new (FND-125 stage 4): Option-click on an included list's header shows the filter panel over it
				Fnd_Incl_FilterHide  // new: hides the filter panel and clears its filter
				Fnd_Incl_FilterMethod  // new: object method of the filter panel's objects
				Fnd_Incl_FilterQuery  // new: a filter as an ORDA query string and value
				Fnd_Incl_FilterOperators  // new: the filter operators for a column type
				Fnd_Incl_FilterLabel  // new: an operator's label, from Fnd_Find's strings
				Fnd_Incl_FilterBackdrop  // new: the panel's raised SVG backdrop, light or dark
				Fnd_Incl_Load  // applies the filter; sorts the rows itself, formula columns too; draws the sort arrow
				Fnd_Incl_ListBoxMethod  // Option-click on a header shows the filter; a header click sorts through Fnd_Incl_Load
				Fnd_Incl_Attach  // the listbox no longer sorts itself; clears the filter; turns on the form's On Page Change
				Fnd_IO_InputFormMethod  // On Page Change hides the included-list filter
				Fnd_IO_InputFormMethod  // On Load places the inherited buttons through CALL FORM, after the form is sized, so grow objects grow in a window opened bigger than the form
				Fnd_Log_Timer  // loop condition through Bool: quitting cleared Storage while the timer ran, raising error 55 (a Boolean argument was expected)

				//MARK: 29 November

			: ($ModDate_d=!2026-11-29!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_Incl_OpenModal  // new (FND-125 stage 3): opens an included row in a modal window in the parent's process; restores Foundation's state and the parent's record and selection
				Fnd_Incl_OpenRow  // "modal" rows go to Fnd_Incl_OpenModal
				Fnd_Incl_Attach  // header documents the open option
				Fnd_Incl_ButtonMethod  // new (FND-125 stage 2): an included list button's object method; <list>-Edit opens the highlighted row
				Fnd_Incl_EditRow  // new: opens the row under the cursor or the first highlighted, as a double-click does
				Fnd_Incl_OpenMode  // new: "process", "modal" or "none" for an included list's rows
				Fnd_Incl_OpenRow  // new: opens an included row through Fnd_IO_DisplayRecord; Next and Previous page through the list
				Fnd_Incl_SetButtons  // new: enables or greys an included list's buttons
				Fnd_IO_KeepPage  // new: keeps an input form's page across First, Previous, Next and Last on the DIALOG route; set for the database, a table or a form, as Fnd_IO_UseDialog
				Fnd_IO_InputFormObjectMethod  // a DIALOG navigation button records the current page on Form
				Fnd_IO_InputFormMethod  // On Load goes to the recorded page when Fnd_IO_KeepPage is on for the form
				Fnd_FCS_CompilerCheck  // optional project path, or "projectPath" in the request: checks that project, passing 4D's own components
				Fnd_Dev_CompilerCheck  // optional project path, passed to Fnd_FCS_CompilerCheck
				Fnd_Incl_FillLastColumn  // new: widens an included list's last column to the listbox's right edge, as Fnd_Out does
				Fnd_Incl_ReadLayout  // records only the resized column's width, then lays the columns out again
				Fnd_Incl_Attach  // turns 4D's column auto-resizing off; Fnd_Incl_FillLastColumn lays the columns out
				Fnd_Incl_AddColumn  // lays the columns out after adding one
				Fnd_IO_InputFormMethod  // On Resize lays out the form's included lists
				Fnd_Incl_ListBoxMethod  // double-click opens the row; selection change updates the buttons
				Fnd_Incl_AddColumn  // new (FND-125): adds a column to an included list; a pointer, an attribute path or an fo_* object
				Fnd_Incl_Attach  // new: binds an input form's listbox to the current record's children; DIALOG route only
				Fnd_Incl_ColumnDef  // new: an included list's column definition, defaults by type
				Fnd_Incl_ColumnName  // new: an included column's object name
				Fnd_Incl_Info  // new: version and name
				Fnd_Incl_Init  // new: builds Fnd.Incl; each list's state is on Form.Fnd_Incl
				Fnd_Incl_InsertColumn  // new: puts a column on an included listbox at its saved width
				Fnd_Incl_List  // new: an included list's state object
				Fnd_Incl_ListBoxMethod  // new: an included listbox's object method; keeps sort, widths and column order
				Fnd_Incl_Load  // new: fills an included list, keeping the highlighted rows
				Fnd_Incl_ReadLayout  // new: reads an included listbox's column order and widths
				Fnd_Incl_RelationTarget  // new: the dataclass a relation path leads to, "" when not a list
				Fnd_Incl_ToManyNames  // new: a dataclass's one-to-many relation names
				Fnd_Incl_Update  // new: reloads one included list or all of them
				Test_Fnd_Incl  // new: Fnd_Incl's unit tests
				Fnd_Out_ColumnDefaults  // new: a column's default width, alignment and format by type, from Fnd_Out_AddField
				Fnd_Out_InsertColumn  // optional list name: inserts into an included listbox
				Fnd_Out_StyleColumn  // optional list name, as Fnd_Out_InsertColumn
				Fnd_Out_fieldType  // optional table number; Fnd_Out is then left uninitialised
				Fnd_IO_InputFormMethod  // On Activate reloads the form's included lists

			: ($ModDate_d=!2026-11-29!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.2")
				Fnd_Gen_HookBackupTidy  // new: a .gitignore in Foundation Backups, and backups over 30 days old deleted; called by Fnd_Gen_HookApply
				Fnd_Gen_HookPropose  // new: the code proposed for a hook, the developer's lines between the template's Your code markers, with what to check
				Fnd_Gen_HookReview  // no parameter; not modal, in its own process; only hooks holding the developer's code
				Fnd_Gen_HookReviewAct  // actions now show, ok, edit, skip (No Update, remembered) and activate
				Fnd_Gen_HookReviewPage  // your code now beside the code after the update, a verdict line and warnings
				Fnd_Gen_HookStates  // carries each proposal; leaves out hooks the developer chose No Update for
				Fnd_Gen_HookApply  // $mode_t "proposed"
				Fnd_Gen_InstallerRun  // hooks never edited take the new template on Install; the rest go to the review window
				Fnd_Gen_UpdateNotice  // keeps the rest of the record when it writes its answer
				Compiler_Fnd_MethodParameters
				Test_Fnd_Gen_Hook  // Fnd_Gen_HookPropose and the new review page
				
				//MARK: 28 November

			: ($ModDate_d=!2026-11-28!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.2")
				Fnd_Pref_Init  // Fnd_Gen_Init before the semaphore: the installer was opening under it, timing out other processes
				Fnd_Out_ContextMenuPrepare  // new: starts the list's right-click menu with Foundation's eight standard items
				Fnd_Out_ContextMenuAdd  // new: adds an item (title, method, enabled) or a "-" separator
				Fnd_Out_ContextMenuExecute  // new: shows the menu and runs the choice; a host's method gets the selection
				Fnd_Out_ContextMenuEnable  // new: False shows no menu for this right-click
				Fnd_Out_ListBoxMethod  // renews Fnd.out.contextMenu before calling Fnd_Hook_Out_ContextMenu
				Fnd_Out_Init  // Fnd.out.contextMenu
				Test_Fnd_Out  // the right-click menu: Prepare, Add, Enable
				Fnd_Gen_SelectionChanged  // updates the Fnd_Out list only once its form is open; -10701 when called from Fnd_Hook_IO_DisplayTable
				Fnd_Gen_HookTemplate  // Fnd_Hook_Out_ContextMenu: now Prepare, the host's Adds, Execute; the menu itself moved into Foundation
				
			: ($ModDate_d=!2026-11-28!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				Fnd_IO_NotifyList  // sends {tableNumber; key} (primary key) instead of entity and record number
				Fnd_Rec_AddToEntitySelection  // finds the row by key; record-number fallback and probe removed
				Fnd_IO_DisplayRecord  // $1 is a Variant: table pointer (classic) or an object holding all parameters; starts Fnd_IO_DisplayRecord2 with one object, carrying add-multiple
				Fnd_IO_DisplayRecord2  // $1 is a Variant, as Fnd_IO_DisplayRecord; $5 list window now a property of the object
				Compiler_Fnd_MethodParameters
				Fnd_Rec_AddToEntitySelection  // selects the row only when the record is new to the list
				Fnd_Out_EditSelection  // passes the list's window to its helper process
				Fnd_Out_EditSelectionProc  // optional $3 list window; opens each record with the object form of Fnd_IO_DisplayRecord

				//MARK: 27 November

			: ($ModDate_d=!2026-11-27!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				Fnd_IO_NotifyList  // new: tells the Fnd_Out list's window about a saved record with CALL FORM
				Fnd_Rec_AddToEntitySelection  // new: runs in the list's process; adds the entity (or the record number) to the list and selects it
				Fnd_IO_DisplayRecord  // passes the Fnd_Out list's window to Fnd_IO_DisplayRecord2 as $5
				Fnd_IO_DisplayRecord2  // optional $5 list window; saves notify the list with Fnd_IO_NotifyList instead of Fnd_IO_RecordEdited when it is set
				Fnd_IO_RecordDialog  // Form.listWindow
				Compiler_Fnd_MethodParameters

			: ($ModDate_d=!2026-11-27!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_IO_DisplayRecord2  // second form check removed: it failed in the new process although the form exists (rc.1 bug)

			: ($ModDate_d=!2026-11-27!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.2")
				Fnd_FCS_OnValHandling  // new: "none", "own" or "hook" (calls Fnd_Hook_IO_OnValidate from its own On Validate handling)
				Fnd_Dev_SanityCheck  // new, shared: sweeps the host's forms for what the compiler cannot see (FND-127)
				Fnd_FCS_SanityCheck  // new: runs the sanity checks on the host's forms, or on forms given in memory
				Fnd_FCS_SanityContext  // new: reads the host's table and project forms and their methods once
				Fnd_FCS_SanityChkSchema  // new: check "schema", each form against 4D's forms schema
				Fnd_FCS_SanityChkEvents  // new: check "events", events enabled against events handled
				Fnd_FCS_SanityChkDialog  // new: check "dialog", DIALOG-route hazards in table forms; warns when a form calls the hook from its own On Validate
				Fnd_FCS_SanityEventMap  // new: form event constants and their form.4DForm names
				Fnd_FCS_SanityEventsTested  // new: the event constants some code compares
				Fnd_FCS_SanityObjects  // new: a form's objects, columns, headers and footers
				Fnd_FCS_SanitySchema  // new: reads the running 4D's formsSchema.json
				Fnd_FCS_SanityRun  // new: the watcher's "sanity" action, writes schedulerResult.json
				Fnd_FCS_SanityOnErr  // new: records errors during a watcher sanity run
				Test_Fnd_FCS_Sanity  // new
				Fnd_FCS_SchedStart  // dispatches the "sanity" action
				Fnd_Dev_ConvertOnValidate  // new, shared: step-through window that moves On Validate code into Fnd_Hook_IO_OnValidate
				Fnd_FCS_ConvertOnValidate  // new: opens the converter window, reloads routes and sums up on close; Foundation sends On Validate to the hook
				Fnd_FCS_OnValAction  // new: the converter window's controller
				Fnd_FCS_OnValCases  // new: lists the host methods that handle On Validate, hook or not, with their method paths
				Fnd_FCS_OnValDraft  // new: drafts one case's method and hook texts and notes; a branch with nothing to move leaves the hook as it is
				Fnd_FCS_OnValExtract  // new: finds the On Validate Case branch and removes it (an emptied Case too); hook calls in it are not moved
				Fnd_FCS_OnValMergeHook  // new: adds code to the hook under a table (or nil) and form Case
				Fnd_FCS_OnValUndeclared  // new: locals moved code uses without declaring them
				Fnd_FCS_OnValLocals  // new: the $names in some code
				Fnd_FCS_OnValIsBranch  // new: whether a line is a clean On Validate Case branch
				Fnd_FCS_OnValCaseEnd  // new: a Case of's End case, branches and Else
				Fnd_FCS_OnValIndent  // new: a line's leading whitespace
				Fnd_FCS_OnValIndentAll  // new: indents lines
				Fnd_FCS_OnValReadCode  // new: reads a host method, attributes line apart
				Fnd_FCS_OnValWrite  // new: writes a host method keeping its attributes, checks the read-back
				Fnd_IO_StripComments  // new: comments out, line ends kept; factored out of Fnd_IO_RouteClassify
				Test_Fnd_FCS_OnValConvert  // new
				Fnd_IO_UseDialog  // new, shared: DIALOG route opt-in for the host, a table or a form (nil = project form); asks a form's route
				Fnd_IO_RouteClassify  // new: "dialog" or "modify" from a form's code, comments ignored (Fnd_IO_StripComments)
				Fnd_IO_RouteScan  // new: classifies every host table and project form, lists methods that handle On Validate
				Fnd_IO_RoutesLoad  // new: scans or reads Resources/Foundation/Fnd_IO_FormRoutes.json, reports changes
				Fnd_IO_CallOnValidate  // new: runs Fnd_Hook_IO_OnValidate when the host has it
				Test_Fnd_IO_Routes  // new
				Fnd_Gen_InstallerItems  // Fnd_Hook_IO_OnValidate joins the hooks
				Fnd_Gen_HookTemplate  // Fnd_Hook_IO_OnValidate template: optional parameters, project-form example, Foundation calls it on both routes; Fnd_Hook_IO_InputFormMethod: On Validate note
				Fnd_Gen_RequiredCompilerMethod  // types Fnd_Hook_IO_OnValidate
				Fnd_IO_DisplayRecord2  // DIALOG or MODIFY RECORD / ADD RECORD per form, by Fnd_IO_UseDialog
				Fnd_IO_DisplayRecord3  // the same
				Fnd_IO_DisplayTable2  // MODIFY SELECTION again; the DIALOG trial switch removed
				Fnd_IO_Init  // trial switches removed
				Fnd_IO_InputFormMethod  // trial switches removed; On Validate passed to Fnd_Hook_IO_OnValidate
				Fnd_IO_InputFormObjectMethod  // calls Fnd_IO_CallOnValidate before saving under DIALOG
				Fnd_IO_InputFormClose  // the same
				Fnd_IO_RecordDialog  // comments only
				Compiler_Fnd_MethodParameters
			: ($ModDate_d=!2026-11-27!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				Fnd_Gen_HookReview  // new: the hook review window, opened after the installer closes
				Fnd_Gen_HookReviewAct  // new: what each click in the hook review window does
				Fnd_Gen_HookReviewPage  // new: the diff page for one hook
				Fnd_Gen_HookStage  // new: writes each hook's versions to a Hook review folder
				Fnd_Gen_HookApply  // optional $mode_t: "replace" writes Foundation's version whatever the offer
				Fnd_Gen_InstallerRun  // hooks are only counted on the page and reviewed in their own window; no ticked boxes
				Test_Fnd_Gen_Hook  // Fnd_Gen_HookStage and Fnd_Gen_HookReviewPage
				// Form Fnd_Shell_HookReview: new; form Fnd_Shell_Installer: no hook boxes, Done only when nothing is missing

				//MARK: 26 November

			: ($ModDate_d=!2026-11-26!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				Fnd_IO_DisplayRecord  // checks the input form exists before starting a process; a missing one gives a bug alert, not a 4D error
				Fnd_IO_DisplayRecord2  // checks again after the hook, which may change the form name

			: ($ModDate_d=!2026-11-26!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_Info  // Version 6.0.0-rc.1 (Prepare commit)
				Fnd_Out_EditSelectionProc  // waits for each record's window before opening the next, so they cascade

				//MARK: 25 November

			: ($ModDate_d=!2026-11-25!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// Form Fnd_Art_About (form method): the Licence tab adds Resources/Third-Party Licences.txt below the MIT licence
				Fnd_Gen_DiffCode  // Dani Beaubien and David Dancy on the Created by line; Hertel's BSD notice moved to Third-Party Licences.txt
				Fnd_Gen_DiffKeyed
				Fnd_Gen_DiffLCS
				Fnd_Gen_DiffLines
				Fnd_Gen_DiffList
				Fnd_Gen_DiffOptimise
				Fnd_Gen_DiffSMS
				Fnd_Gen_Assert  // new: FND-122, assumption check that returns its condition; test failure, TRACE interpreted, else Fnd_Gen_BugAlert
				Test_Fnd_Gen  // Fnd_Gen_Assert section
				Fnd_Test_Assert  // caller found by name: the log named the harness, not the test
				Fnd_Test_End  // the same
				Fnd_FCS_TestAssert  // the same
				Fnd_FCS_TestEnd  // the same
				Fnd_Log_TestAssert  // renamed from Test_Fnd_Log_Assert, so the runner no longer collects it as a test
				Test_Fnd_Log  // calls Fnd_Log_TestAssert

			: ($ModDate_d=!2026-11-25!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				Fnd_Dev_SchedStart  // new module Fnd_Dev: six shared wrappers for a host's developer tools
				Fnd_Dev_SchedStop
				Fnd_Dev_CompilerCheck
				Fnd_Dev_WriteDocumentation  // takes an options object
				Fnd_Dev_WriteClassDocumentation
				Fnd_Dev_ResizeDesignWindows
				Compiler_Fnd_MethodParameters  // typing entry for Fnd_Dev_WriteDocumentation
				Fnd_FCS_SchedStart  // the six Fnd_FCS methods behind Fnd_Dev are private again
				Fnd_FCS_SchedStop
				Fnd_FCS_CompilerCheck
				Fnd_FCS_WriteDocumentation
				Fnd_FCS_WriteClassDocumentation
				Fnd_FCS_ResizeDesignWindows

				//MARK: 24 November

			: ($ModDate_d=!2026-11-24!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				Fnd_List_SortList  // new: a hook sorts the command dialog with "asc", "desc" or "none"
				Fnd_List_Clear  // resets the sort order to none
				Fnd_List_CommandDialog  // sorts commands and methods together when a sort order is set
				Compiler_Fnd_MethodParameters  // typing entry for Fnd_List_SortList
				Fnd_Gen_InstallerRun  // box "Start Foundation when this database opens": creates a missing On Startup/On Exit database method (one line each), shown only when the host lacks one
				Fnd_FCS_BuildSetAside  // new: moves development material out of the project around BUILD APPLICATION and back
				Fnd_FCS_BuildComponent  // sets the material aside before BUILD APPLICATION and restores it after, success or not
				Fnd_FCS_WriteDocumentation  // excludePrivate also skips the shared development methods (aaa…, Fnd_FCS_…)
				Compiler_Fnd_MethodParameters  // typing entry for Fnd_FCS_BuildSetAside
				Fnd_Gen_InstallerRun  // always shows a note that On Startup and On Exit must call Fnd_Shell_OnStartup and Fnd_Shell_OnExit; repeated in the closing alert
				Fnd_Gen_HookTemplate  // new layout: description, example code, defaults, Your code markers, Foundation's action; ISO creation date
				Fnd_Gen_RequiredHostMethod  // Created by Foundation line; host methods generated invisible
				Fnd_Gen_RequiredHookMethod  // hook methods generated invisible
				Fnd_Gen_RequiredCompilerMethod  // Created by Foundation line, ISO date
				Fnd_Gen_HookLines  // Created by Foundation on <date> normalises to the same marker as the old generated-on line
				Fnd_Gen_HookNormalise  // header text only
				Test_Fnd_Gen_Hook  // Created by Foundation cases; bases are beta.4 and beta.3
				Fnd_Nav_AddButtonMethod  // header: the method named must be shared
				Fnd_List_AddItem  // header: the method named must be shared
				Fnd_Find_AddCustom  // header: the method named must be shared
				Fnd_Find_AddItem  // header: the method named must be shared
				Fnd_Find_SetEditorButton  // header: the method named must be shared
				Fnd_Tlbr_Button_Add  // header: the method named must be shared
				Fnd_Tlbr_Button_Insert  // header: the method named must be shared
				Fnd_Tlbr_Button_Method  // header: the method named must be shared
				Fnd_Gen_LaunchAsNewProcess  // header: the method named must be shared
				Fnd_Wnd_Register  // header: the onClose method must be shared
				Fnd_Out_AddField  // header: a host method called from a formula must be shared
				Fnd_Out_OfferFormula  // header: a host method called from the formula must be shared
				Fnd_Shell_Administration  // open to every user, the Password Editor to administrators only; shows the dialog and re-enables the menus after the hook
				Fnd_Shell_Print  // shows the dialog and re-enables the menus after the hook
				Fnd_Shell_SpecialFunctions  // shows the dialog and re-enables the menus after the hook
				Fnd_Menu_OpenTable  // shows the Open Table dialog and re-enables the menus after the hook
				Fnd_List_CommandDialog  // sets Fnd.List.dialogShown so a hook that shows the dialog itself is not followed by a second
				Fnd_Shell_OpenTableDialog  // sets Fnd.Shell.openTableShown, likewise
				Fnd_Gen_HookTemplate  // Administration, Print: Foundation's commands in their own block; the four shell hooks no longer end with Foundation's action

			: ($ModDate_d=!2026-11-24!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_FCS_BuildComponent  // reloads and compiles before BUILD APPLICATION, which was reusing stale compiled code
				Fnd_FCS_BuildSetAside  // also the .4DProject shortcut and symlink
				Fnd_Gen_RequiredCompilerMethod  // Fnd_Tlbr_Info_t, Fnd_Host_IntegerValue_t and the Fnd_Host_Tlbr_SetMessage typing entry removed
				Fnd_Gen_RequiredHostMethod  // Fnd_Host_Tlbr_SetMessage no longer generated; Fnd_Host_GetIntegerValue uses Formula from string, no process variable
				Fnd_Gen_InstallerItems  // Fnd_Host_Tlbr_SetMessage dropped
				Fnd_Tlbr_SetHostVars  // last two parameters optional
				Fnd_Gen_HookTemplate  // Print: who-sees-what note and an empty administrators-only If; Fnd_List_SortList example in the three list-dialog hooks
				Fnd_Gen_InstallerRun  // missing items listed alphabetically; the hook footer sentence only with the changed-hooks section
				// _Testing  // invisible
				// aaa_Test_Fnd  // invisible
				Fnd_Shell_Installer  // runs in a process of its own
				Fnd_FCS_BuildComponent  // returns True when the component was built and staged
				Fnd_Shell_Documentation  // own process; touches Foundation only when the shell is running, so it opens in a host that has not started Foundation
				Fnd_Gen_InstallerRun  // records the release as answered whenever it returns True, so the start-up notice does not follow an install
				Fnd_Out_UpdateToolbar  // status line counts with thousands separators
				Fnd_IO_OutputFormMethod  // status line counts with thousands separators
				Fnd_Gen_InstallerRun  // nothing-to-add page: no Database methods section or footer; release notes only when called from the notice
				Fnd_Gen_UpdateNotice  // Review now asks for the release notes
				Fnd_FCS_SchedStart  // test: shared, and reads and writes the host's Resources so a host can run the compile-check watcher
				Fnd_FCS_SchedStop  // test: shared
				Fnd_FCS_CompilerCheck  // test: checks the host project; result in the host's Resources
				Fnd_FCS_WriteFailedResult  // host's Resources and structure file
				Fnd_FCS_CompilationPath  // reads the host's settings
				Fnd_FCS_TestRunner  // result in the host's Resources
				Fnd_FCS_BuildComponent  // returns {success; path}, the path being the built Foundation.4dbase
				Fnd_FCS_SchedStart  // the watcher is excluded from quit
				Fnd_FCS_WriteDocumentation  // shared; works on the host (* on METHOD commands and Database folder); shared Fnd_FCS methods now documented
				Fnd_FCS_WriteClassDocumentation  // shared; works on the host's classes
				Fnd_FCS_ResizeDesignWindows  // shared
				Fnd_FCS_TestRunner  // trial: a request may name its own error handler (errorMethod)
				Fnd_Test_Assert  // shared, so a host's test methods can record failures
				Fnd_Test_End  // shared
				Fnd_FCS_TestRunner  // result names the host project

				//MARK: 23 November

			: ($ModDate_d=!2026-11-23!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				Fnd_Gen_HookTemplate  // new: hook templates moved out of Fnd_Gen_RequiredHookMethod, which now calls it
				Fnd_Gen_HookLines  // new: a hook's lines, raw or normalised
				Fnd_Gen_HookNormalise  // new: the comparison form of a hook's code
				Fnd_Gen_HookUpdate  // new: classifies a host hook against the shipped templates, with a three-way merge
				Fnd_Gen_HookStates  // new: the host's hooks that Foundation has an update for
				Fnd_Gen_HookApply  // new: backup then write a hook update
				Fnd_Gen_RequiredHookMethod  // templates moved to Fnd_Gen_HookTemplate
				Fnd_Gen_InstallerRun  // the installer page lists hook updates, and OK applies the ticked ones
				Fnd_Shell_Installer  // form: OK reads the ticked hooks from the page
				Compiler_Fnd_MethodParameters  // typing entries for the hook update methods
				Test_Fnd_Gen_Hook  // new: hook normalise, template drift guard, update classification and merge
				// Release/Scripts/build-hooktemplates.py reads Fnd_Gen_HookTemplate (old tags: Fnd_Gen_RequiredHookMethod); installer.html and strings.json gain the hook section
				Fnd_Gen_DiffMergeHtml  // New: diff engine port (Hook updates E, F, G)
				Fnd_Gen_DiffMerge3  // New: diff engine port (Hook updates E, F, G)
				Fnd_Gen_DiffHtml  // New: diff engine port (Hook updates E, F, G)
				Fnd_Gen_DiffLines  // New: diff engine port (Hook updates E, F, G)
				// Fnd_Gen_Diff helpers (Keyed, Code, LCS, SMS, Optimise, List, Side, Same, Esc, Head, Row) and Test_Fnd_Gen_Diff added; Resources/Fnd_Shell_Installer/diff.css
				Fnd_Out_ApplyColumnOverrides  // Redundant Fnd_Out_Init removed
				Fnd_Out_ApplyDefaults  // Redundant Fnd_Out_Init removed
				Fnd_Out_ApplyViewOptions  // Redundant Fnd_Out_Init removed
				Fnd_Out_CandidateColumns  // Redundant Fnd_Out_Init removed
				Fnd_Out_CustomAllowed  // Redundant Fnd_Out_Init removed
				Fnd_Out_CustomGate  // Redundant Fnd_Out_Init removed
				Fnd_Out_DevConfigForTable  // Redundant Fnd_Out_Init removed
				Fnd_Out_FontChoice  // Redundant Fnd_Out_Init removed
				Fnd_Out_FormulaToOrda  // Redundant Fnd_Out_Init removed
				Fnd_Out_LayoutApply  // Redundant Fnd_Out_Init removed
				Fnd_Out_LayoutDelete  // Redundant Fnd_Out_Init removed
				Fnd_Out_LayoutDeleteBuiltIn  // Redundant Fnd_Out_Init removed
				Fnd_Out_LayoutList  // Redundant Fnd_Out_Init removed
				Fnd_Out_LayoutPublish  // Redundant Fnd_Out_Init removed
				Fnd_Out_LayoutRename  // Redundant Fnd_Out_Init removed
				Fnd_Out_LayoutSaveAs  // Redundant Fnd_Out_Init removed
				Fnd_Out_LayoutSaveBuiltIn  // Redundant Fnd_Out_Init removed
				Fnd_Out_LayoutSharedDefault  // Redundant Fnd_Out_Init removed
				Fnd_Out_ManageGather  // Redundant Fnd_Out_Init removed
				Fnd_Out_ManageLayouts  // Redundant Fnd_Out_Init removed
				Fnd_Out_PaletteIsOpen  // Redundant Fnd_Out_Init removed
				Fnd_Out_PalettePrompt  // Redundant Fnd_Out_Init removed
				Fnd_Out_PickOutputColumns  // Redundant Fnd_Out_Init removed
				Fnd_Out_PublishAllowed  // Redundant Fnd_Out_Init removed
				Fnd_Out_RestoreVisibleColumns  // Redundant Fnd_Out_Init removed
				Fnd_Out_RowRuleAdd  // Redundant Fnd_Out_Init removed
				Fnd_Out_RowRulePanel  // Redundant Fnd_Out_Init removed
				Fnd_Out_SearchQuery  // Redundant Fnd_Out_Init removed
				Fnd_Out_SharedLayoutsRead  // Redundant Fnd_Out_Init removed
				Fnd_Out_SharedPrefName  // Redundant Fnd_Out_Init removed
				Fnd_Out_ViewOptionsColumnPanel  // Redundant Fnd_Out_Init removed
				Fnd_Out_ViewOptionsListBuild  // Redundant Fnd_Out_Init removed
				Fnd_Out_ViewOptionsLoad  // Redundant Fnd_Out_Init removed
				Fnd_Out_ViewOptionsSave  // Redundant Fnd_Out_Init removed
				Fnd_Out_ViewOptionsSend  // Redundant Fnd_Out_Init removed
				Fnd_Out_ViewOptionsState  // Redundant Fnd_Out_Init removed
				Fnd_Out_ViewOptionsToListBox  // Redundant Fnd_Out_Init removed
				Fnd_Out_ViewOptionsWithDefaults  // Redundant Fnd_Out_Init removed
				Fnd_Out_OpenDialog  // Redundant Fnd_Out_Init removed
				Fnd_Out_ApplyAppearance  // Redundant Fnd_Out_Init removed
				Fnd_Out_ApplyRowStyle  // Redundant Fnd_Out_Init removed
				Fnd_Out_ListWindowRegister  // Redundant Fnd_Out_Init removed
				Fnd_Out_PaletteShouldHide  // Redundant Fnd_Out_Init removed
				Fnd_Out_ColumnFont  // Redundant Fnd_Out_Init removed
				Fnd_Out_ColumnVAlign  // Redundant Fnd_Out_Init removed
				Fnd_Out_ViewOptionsRedraw  // Redundant Fnd_Out_Init removed
				// Fnd_Out_ViewOptionsList and Fnd_Out_Search form and object methods (17): redundant Fnd_Out_Init removed
				// Classes out, _wnd, _wnd_sketch removed: empty or unfinished; sketch kept in AgentNotes/Reference/Wnd-Class-Sketch.md for FND-114
				// Class fnd corrected: info, current table and form type delegate to Fnd_Info, Fnd_Gen_CurrentTable, Fnd_Gen_CurrentFormType
				Fnd_Out_ViewOptionsListBuild  // View Options arrays → dynamic column variables
				Fnd_Out_ViewOptionsColumnPanel  // View Options arrays → dynamic column variables
				Compiler_Fnd_Out  // View Options arrays → dynamic column variables
				// Fnd_Out_ViewOptionsList form (col_section, col_style added) and its col_visible, col_offer methods: dynamic column variables

			: ($ModDate_d=!2026-11-23!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// Form Fnd_Out_ViewOptionsList: col_name hidden and col_section 197 px, so the hierarchy no longer shows each column name twice
				Fnd_Gen_InstallerRun  // hooks with no traceable starting point folded into one collapsed group
				// Resources/Fnd_Shell_Installer: HookTemplates.json (build-hooktemplates.py); strings hookCompareGroup and backup wording
				// Form Fnd_Art_About: credits and version history follow the colour scheme; Credits_EN/FR: text comparison credited, headings no longer forced black
				Fnd_Dlg_LoadIcon  // a full path in POSIX form loads too
				Fnd_Dlg_CustomIcon  // header: the name may be a POSIX path
				Test_Fnd_Bttn  // POSIX icon path
				// Resources/Fnd_Bttn_Pictures: note icon is the cog; warn and stop icons defringed for dark mode
				Fnd_Out_ViewOptionsRedraw  // swatches pass 4D's automatic colours through instead of showing white
				// Forms Fnd_Out_ViewOptionsList, Fnd_Out_ManageLayouts, Fnd_Pref_Editor: fixed light-blue list box fills replaced by automatic, for dark mode
				Fnd_Shell_IsPreemptive  // new: True when the current process runs preemptively
				Compiler_Fnd_MethodParameters  // typing entry for Fnd_Shell_IsPreemptive
				Fnd_Tlbr_Button_OnShortcut  // matched by key name: Char(Backspace)="" is True, so indexOf hit the first button without a shortcut; Cmd-Backspace deletes again
				Fnd_Tlbr_Object_Draw  // a shortcut registered as Char(Backspace) is no longer taken for empty

				//MARK: 22 November

			: ($ModDate_d=!2026-11-22!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Fnd_Dict_Save, the View Options maps and the Constants builder off process variables (FND-103)
				Fnd_Dict_Save  // XML node references and the destination pointer are locals
				Compiler_Fnd_Dict  // the Fnd_Dict_Save process variables are gone
				Fnd_Out_ViewOptionsListBuild  // block and candidate-index maps are Form.voBlocks and Form.voIndexes
				Fnd_Out_ViewOptionsColumnPanel  // reads the maps from Form
				Compiler_Fnd_Out  // Fnd_Out_VOBlock_at and Fnd_Out_VOIndex_ai are gone
				Constants_NewFile  // builder state on Fnd.Constants; NewGroup, AddLong, AddReal, AddString read it
				Constants_SaveFile  // removes Fnd.Constants once the file is written
				// Compiler_Constants  // emptied, _DeleteMe:=True
				
				// Fnd_Reg state on Fnd.Reg and the Register dialog's Form object (FND-103)
				Fnd_Reg_Init  // table, field and host pointers on Fnd.Reg; Fnd.Reg=Null is the process guard
				Fnd_Reg_SetHostVars  // stores the host pointers on Fnd.Reg; signature unchanged
				Fnd_Reg_RegistrationDialog  // passes a Form object; OK sets Form.okClicked_b
				Compiler_Fnd_Reg  // only the seven demo-dialog variables a pointer is taken to
				Fnd_Loc_FixLabelWidths  // each object by pointer or by name; typing entry is Variant
				
				Test_Fnd_Out  // offer-rule assertions seed offered:False, so they hold compiled (ApplyOfferRules drops non-offered candidates)
				
				// List, VS, Shell, Pref, Log state on Fnd.<Mod>; the Nav, Menu, Bttn flags are Fnd.<Mod>=Null (FND-103)
				Fnd_List_Init  // Commands and Methods are collections on Fnd.List; listRef_i stays (a pointer to it goes to the host)
				Fnd_List_ChoiceList  // passes Form.Choices and Form.Position to DIALOG; collection list box
				Fnd_List_TypeAhead  // searches a local copy of Form.Choices
				Fnd_VS_Init  // Fnd.VS built first
				Fnd_Shell_Init  // table pointers and names are collections on Fnd.Shell
				Fnd_Pref_Init  // Fnd.Pref built first
				Fnd_Log_Init  // Fnd.Log.paths and docRefs; a stored document reference is read back into a Time variable
				Fnd_Nav_Init  // Fnd.Nav=Null
				Fnd_Menu_Init  // Fnd.Menu=Null
				Fnd_Bttn_Init  // Fnd.Bttn=Null
				Fnd_Gen_Reset  // also removes Fnd.out (Fnd_Out's key is lower-case)
				// Compiler_Fnd_VS  // emptied, _DeleteMe:=True, as are Compiler_Fnd_Shell, _Pref, _Log, _Nav, _Menu, _Bttn
				Compiler_Fnd_Out  // dead flag removed; the View Options arrays stay (hierarchical list box)
				
				// Fnd_Gen and Fnd_IO state on Fnd.Gen and Fnd.IO (FND-103)
				Fnd_Gen_Init  // builds Fnd.Gen when Null; Fnd_Gen_Initialized_b is gone
				Fnd_Gen_VerifyStructureItem  // now calls Fnd_Gen_Init; EXECUTE FORMULA assigns Fnd.Gen.Field_ptr
				Fnd_Gen_CurrentTable  // the remembered table is on Fnd.Gen; direct readers in Fnd_Out now call it; Fnd_Gen_Reset forgets it
				Fnd_IO_Init  // builds Fnd.IO; Fnd_IO_AddTableNumber_i and Fnd_IO_AddRecordNumber_i stay process variables (VARIABLE TO VARIABLE in Fnd_IO_RecordEdited)
				// Compiler_Fnd_Gen  // emptied, _DeleteMe:=True
				// Compiler_Fnd_IO  // emptied, _DeleteMe:=True
				Compiler_Fnd_IO2  // only the two cross-process variables; now called by Fnd_IO_Init
				
				// Fnd_SqNo state on Fnd.SqNo and its dialogs' Form objects, no process variables (FND-103)
				Fnd_SqNo_Init  // builds Fnd.SqNo (the six table and field pointers) when Null
				Fnd_SqNo_CreateTable  // EXECUTE FORMULA assigns the Fnd.SqNo pointers
				Fnd_SqNo_Editor  // Form.Label1_t and Form.NamesList_i (the hierarchical list)
				Fnd_SqNo_EditGroup  // Form object; the reuse numbers are a collection list box, saved back as a longint array blob
				// Compiler_Fnd_SqNo  // emptied, _DeleteMe:=True
				
				// Fnd_Loc state on Fnd.Loc and the Localization Editor's Form object, no process variables (FND-103)
				Fnd_Loc_Init  // builds Fnd.Loc when Null; Fnd_Loc_Initialized_b is gone
				Fnd_Loc_Editor  // passes the editor state to DIALOG as a Form object; the three list boxes are collection list boxes
				// Compiler_Fnd_Loc  // emptied, _DeleteMe:=True
				
				// Fnd_Tlbr state on Fnd.Tlbr, no process variables (FND-103)
				Fnd_Tlbr_Init  // builds Fnd.Tlbr when Null; the button stack is collections, 0-based, object number n is element n-1
				Compiler_Fnd_Tlbr2  // emptied; only calls Compiler_Fnd_Tlbr
				Fnd_Tlbr_SetHostVars  // fills Fnd.Tlbr.HostPictureVars_c and HostPictButtons_c; a nil pointer is held as Null
				Fnd_Out_FormMethod  // reads the toolbar style through Fnd_Tlbr_Style

				//MARK: 21 November

			: ($ModDate_d=!2026-11-22!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.2")
				Fnd_Info  // Version 6.0.0-beta.4 (Prepare commit)
				// Layout > Save follows the kind of layout in force; Standard saveable from the interpreted host
				Fnd_Out_ViewOptionsApply
				Fnd_Out_LayoutList
				Fnd_Out_LayoutSaveBuiltIn
				Fnd_Out_LayoutDeleteBuiltIn
				Fnd_Out_DevConfigLoad
				Fnd_Out_DevConfigSave
				Fnd_Out_OpenDialog
				Fnd_Out_FormMethod  // refreshes the list on On Activate (Wayne)

			: ($ModDate_d=!2026-11-21!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.2")
				// Host pictures in one folder, Resources/Foundation, with a README.txt (FND-106)
				Fnd_Gen_InstallHostForm  // README.txt always overwritten, other pictures never replaced
				Fnd_Gen_HostFileStates  // skips README.txt
				Test_Fnd_Gen  // picture path Foundation/Fnd_IO_FirstRec.png
				// Script: Release/Scripts/build-hostforms.sh  // writes FPS/Resources/Foundation/README.txt
				Fnd_Out_DevConfigSave  // writes Resources/Foundation/Fnd_Out
				Fnd_Out_DevConfigLoad  // reads Resources/Foundation/Fnd_Out, then the old Resources/Fnd_Out

			: ($ModDate_d=!2026-11-21!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_Gen_InstallerRun  // table upgrades listed in a single wrapping column (class "wide"), not cut off in the method columns
				// Resources: Fnd_Art/Credits_EN.txt and Credits_FR.txt - Dani Beaubien, David Dancy and Matthias Hertel added to the contributors
				// Resources: Fnd_Shell_Installer/installer.html - ul.wide rules
				
			: ($ModDate_d=!2026-11-21!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.2")
				// Fnd_Find state on Fnd.Find, no process variables (FND-103)
				Fnd_Find_Init  // builds Fnd.Find when Null; fields are collections, 0-based
				Fnd_Find_AddItem  // inserts at position-1 into the four collections
				Fnd_Find_AddTable  // position clamped on Fnd.Find.Fields_c.length
				Fnd_Find_Display  // dialog Form carries Label_t, SearchString_t and the pop-up objects Fields, Operators; discards Fnd.Find at the end
				Fnd_Find_UpdateOperators  // optional field index and Form; fills Fnd.Find operator collections, and Form.Operators when given the Form
				Fnd_Find_BestPopupSize  // optional form object name selects the collection measured
				Fnd_Find_SizeArrayObject  // optional form object name replaces the object pointer
				Fnd_Find_GetExtraWidth  // passes object names
				Fnd_Find_Engine  // reads Fnd.Find.FieldIndex_i and OperatorIndex_i
				Fnd_Find_Engine2  // table and search value from Fnd.Find
				Fnd_Find_Engine3  // table and search value from Fnd.Find
				Fnd_Find_Now  // Fnd.Find.MethodNames_c
				Fnd_Find_SetEditorButton  // Fnd.Find.EditorButtonLabel_t and EditorButtonMethod_t
				// Compiler_Fnd_Find  // emptied, _DeleteMe:=True
				Compiler_Fnd_MethodParameters  // typing entries for the new optional parameters
				// Form: Fnd_Find_Dialog/method  // pop-ups addressed as Form.Fields and Form.Operators, objects by name
				// Form: Fnd_Find_Dialog/ObjectMethods  // field pop-up refuses a separator; operator pop-up only moves focus
				// Fnd_Rec state on Fnd.Rec, no process variables (FND-103)
				Fnd_Rec_Init  // builds Fnd.Rec when Null; fields are collections, 0-based
				Fnd_Rec_AddItem  // inserts at position-1 into the three collections
				Fnd_Rec_AddTable  // position clamped on Fnd.Rec.Fields_c.length
				Fnd_Rec_Modify  // dialog Form carries the labels, Value_t, Formula_t and the pop-up objects Fields, Values; EDIT FORMULA called directly
				Fnd_Rec_BestPopupSize  // optional form object name selects the collection measured
				Fnd_Rec_SizeArrayObject  // optional form object name replaces the object pointer
				Fnd_Rec_GetExtraWidth  // passes object names
				// Compiler_Fnd_Rec  // emptied, _DeleteMe:=True
				Compiler_Fnd_MethodParameters  // typing entries for the new optional parameters of Fnd_Rec_BestPopupSize and Fnd_Rec_SizeArrayObject
				// Form: Fnd_Rec_Modify/method  // labels and value bound to Form properties; label widths fitted by object name
				// Form: Fnd_Rec_Modify/ObjectMethods  // field pop-up reads Form.Fields
				// Form: Fnd_Rec_ModFormula/method  // label and formula bound to Form.Label_t and Form.Formula_t

				//MARK: 20 November

			: ($ModDate_d=!2026-11-20!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Palette button text readable in dark mode (automatic colour chosen for contrast): Fnd_Nav_UpdateColors
				// Start-up notice for a new Foundation release, and what-has-changed page in the installer (FND-108)
				Fnd_Gen_UpdateNotice  // new
				Fnd_Gen_UpdateNoticeDue  // new
				Fnd_Gen_UpdateRecord  // new
				Fnd_Gen_InstallerRun  // optional $showAlways_b; "What has changed" section from changes.json
				Fnd_Shell_Installer  // nothing missing: shows the page instead of an alert
				Fnd_Shell_OnStartup  // calls Fnd_Gen_UpdateNotice last
				// Fnd_Sort state on Fnd.Sort, no process variables (FND-103)
				Fnd_Sort_Init  // builds Fnd.Sort when Null; fields are collections, 0-based
				Fnd_Sort_AddItem  // inserts at position-1 into the four collections
				Fnd_Sort_AddTable  // position clamped on Fnd.Sort.Fields_c.length
				Fnd_Sort_Display  // dialog Form carries Label_t and the drop-down object Fields
				Fnd_Sort_Direction  // reads and writes Fnd.Sort.Direction_i
				Fnd_Sort_SelectedField  // searches Fnd.Sort.Fields_c
				Fnd_Sort_OrderByEditor  // Fnd.Sort.Table_ptr
				// Compiler_Fnd_Sort  // emptied, _DeleteMe:=True
				// Form: Fnd_Sort_Dialog/method  // label width fixed by object name
				Fnd_Shell_CommandWrapper  // Get application info / Application info (command 1599)
				Compiler_Fnd_MethodParameters
				// Form: Fnd_Shell_Installer/method  // nothing to install: only Close

				//MARK: 19 November

			: ($ModDate_d=!2026-11-19!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Calendar popup readable in dark mode (FND-97): Fnd_Date_CalendarPopup form method, Fnd_Date_CalendarSetDate

				//MARK: 18 November

			: ($ModDate_d=!2026-11-18!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.2")
				// A new host's lists open in Fnd_Out (found installing into EA_Invoices)
				Fnd_Gen_RequiredHookMethod  // the Fnd_Hook_IO_DisplayTable template calls Fnd_Out_Active(True)
				// Fnd_Bttn_DarkDemo  // CLOSE WINDOW without a reference (demo since parked out of the repo)

			: ($ModDate_d=!2026-11-18!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Installer lists host forms and pictures that differ from Foundation's, read-only (FND-108)
				Fnd_Gen_HostFileHash  // new
				Fnd_Gen_HostFileStates  // new
				Fnd_Gen_InstallerRun  // "Installed earlier, since changed" section
				Fnd_Shell_Installer  // same list in the already-installed alert

				//MARK: 17 November

			: ($ModDate_d=!2026-11-17!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.2")
				// Installer page was empty on Windows (FND-106)
				// Form: Fnd_Shell_Installer/method  // page loaded from a temporary file with WA OPEN URL

				//MARK: 16 November

			: ($ModDate_d=!2026-11-16!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.2")
				// _dark and @2x demo form (FND-97)
				// Fnd_Bttn_DarkDemo  // new (demo since parked out of the repo)
				// Form: Fnd_Bttn_DarkDemo  // new

			: ($ModDate_d=!2026-11-16!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Existing tables upgraded from the installer (FND-88)
				Fnd_Gen_TableUpgradeReason  // new
				Fnd_Gen_UpgradeTable  // new: primary key, journaling, renumbers empty and duplicate IDs
				Fnd_Gen_InstallerItems  // lists tables to upgrade
				Fnd_Gen_InstallerRun  // runs the upgrades
				Fnd_Shell_Installer
				
				// Host forms copied in by the installer (FND-106)
				Fnd_Gen_InstallHostForm  // new
				Fnd_Gen_ConfirmHostChanges  // header only
				
				// stopping flag made live (FND-26)
				Fnd_Log_Shutdown  // raises it while a writer is active
				Fnd_Log_WorkerControl  // last writer to stop releases it
				
				// Radio and editor button variables gone; the dialogs use Form (FND-103 slice 9)
				Fnd_Find_Display
				Fnd_Find_Engine  // optional second parameter: the radio button code
				Fnd_Sort_Display
				Fnd_Rec_Modify
				// Compiler_Fnd_Find
				// Compiler_Fnd_Sort
				// Compiler_Fnd_Rec
				
				//MARK: 15 November

			: ($ModDate_d=!2026-11-15!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Beta 4 small fixes (FND-26, FND-88, FND-109)
				Fnd_Log_CreateTable  // clipboard left alone; table journaled
				Fnd_Reg_CreateTable  // table journaled
				Fnd_Pref_CreateTable  // primary key; table journaled
				Fnd_List_CreateTable
				Fnd_SqNo_CreateTable
				Fnd_FCS_WriteClassDocumentation  // exposed and local functions; no page for a class with no live code
				Fnd_FCS_WriteDocumentation  // no page for _Testing

			: ($ModDate_d=!2026-11-15!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_Info  // Version 6.0.0-beta.3 (Prepare commit)

			: ($ModDate_d=!2026-11-15!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Fnd_Gen_ComponentInfo("Fnd"; "version") returns the release version (request from Thomas Schlumberger, 4D_Info_Report)
				Fnd_Info  // Foundation as a whole: version, info, name from InfoPlist.strings
				Compiler_Fnd_MethodParameters
				Fnd_Init  // Storage.Fnd created already initialised, in one step
				Fnd_Gen_ComponentInfo  // "Foundation" answered as "Fnd"
				Fnd_Gen_ComponentAvailable  // Same
				// The installer dialog replaces the CONFIRM: lists what is missing, Install adds it all at once
				Fnd_Shell_Installer  // New, shared: the developer runs it to install Foundation's methods and tables
				Fnd_Gen_InstallerItems  // New: the one list of what Foundation installs in a host
				Fnd_Gen_InstallerRun  // New: shows the dialog and installs, with a progress window
				Fnd_Gen_ConfirmHostChanges  // Asks through the installer dialog
				Fnd_Gen_Init  // Hook and host methods come from Fnd_Gen_InstallerItems
				Fnd_Gen_RequiredCompilerMethod  // Declares the two process variables the host methods use
				Fnd_Gen_HasTypingEntries  // A missing process variable declaration counts too

			: ($ModDate_d=!2026-11-15!) & ($Developer_t="WBS") & ($agent_t="Claude Haiku 5.5")
				Fnd_List_Init  // No alert after [Fnd_List] is created
				Fnd_Gen_Init  // Requests the Fnd_Host_ methods with the hooks
				Fnd_Shell_OnStartup  // No longer requests them
				Fnd_Gen_ConfirmHostChanges  // The request recommends a restart after a table is added

				//MARK: 14 November

			: ($ModDate_d=!2026-11-14!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Host tables are only created after the developer agrees to a CONFIRM (was silent)
				Fnd_Gen_ConfirmCreateTable  // New: is a missing table allowed (asks through Fnd_Gen_ConfirmHostChanges)
				Fnd_Gen_TableExists  // New: is a table in the host
				Fnd_Pref_Init  // Asks before creating [Fnd_Pref]
				Fnd_Pref_LoadServerPrefs  // Does nothing without the table
				Fnd_Pref_GetSharedValue  // Same
				Fnd_Pref_SaveServerPreference  // Same
				Fnd_Pref_EditorRows  // Same
				Fnd_Pref_Remove  // Same
				Fnd_List_Init  // Asks before creating [Fnd_List]; skips verification when absent
				Fnd_SqNo_Init  // Asks before creating [Fnd_SqNo]
				Compiler_Fnd_MethodParameters  // Typing for the three new methods
				// Generated host methods are only written after the developer agrees, asked once per session (was silent)
				Fnd_Gen_ConfirmHostChanges  // New: one request per session before methods or tables are added to the host
				Fnd_Gen_RequiredHookMethod  // Creates a missing hook only with agreement
				Fnd_Gen_RequiredHostMethod  // Creates or replaces only with agreement
				Fnd_Gen_RequiredCompilerMethod  // Creates or replaces only with agreement

				//MARK: 13 November

			: ($ModDate_d=!2026-11-13!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.2")
				// Form size read through pointers to locals
				Fnd_Pref_Display
				// Compiler_Fnd_Pref
				
			: ($ModDate_d=!2026-11-13!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Fnd_Pref names ignore case again (FND-104)
				Fnd_Pref_GetText
				Fnd_Pref_GetBoolean
				Fnd_Pref_GetLongInt
				Fnd_Pref_GetReal
				Fnd_Pref_GetObject
				Fnd_Pref_GetWindow
				Fnd_Pref_Remove
				Fnd_Pref_SetValue
				Fnd_Pref_LoadServerPrefs
				Fnd_Pref_LoadLocalPrefs
				Fnd_Pref_SaveLocalPrefs
				Fnd_Pref_SaveServerPrefs
				Fnd_Pref_EditorRows
				Fnd_Out_ManageGather
				Test_Fnd_Pref

				//MARK: 11 November

			: ($ModDate_d=!2026-11-11!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// FND-101: the dialog icon falls back to the component's Fnd_Bttn_Pictures when the host's alternative picture folder lacks it
				Fnd_Dlg_LoadIcon
				Test_Fnd_Bttn  // Fallback, override, alternative-only name and full path

			: ($ModDate_d=!2026-11-11!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.2")
				// Localization Editor: saving raised error 54 (arguments to Fnd_Host_ArrayToList were reversed, since 2011); the +, - and Export glyphs sit in front of their buttons
				Fnd_Loc_ArrayToList  // Also no longer flagged _DeleteMe (Wayne): it works and has six callers
				// Form Fnd_Loc_Editor
				// FND-103: the toolbar's 86 button variables are gone; the code reaches a button by its object name
				Compiler_Fnd_Tlbr
				Compiler_Fnd_Tlbr2  // Fnd_Tlbr_PictureButtons_aptr is gone
				Fnd_Tlbr_Button_OnShortcut
				Fnd_Tlbr_Button_Position  // Now finds the button on the host's form
				Fnd_Tlbr_Init
				// FND-103: 14 button variables that no code reads are gone; 19 form objects no longer name a variable
				// Compiler_Fnd_Find
				// Compiler_Fnd_IO
				Compiler_Fnd_IO2
				// Compiler_Fnd_Loc
				// Compiler_Fnd_Rec
				Compiler_Fnd_Reg
				// Compiler_Fnd_Sort
				// Forms Fnd_IO_InputForm, Fnd_Loc_Editor, Fnd_Reg_DemoDialog, Fnd_Reg_RegisterDialog, Fnd_Sort_Dialog, Fnd_Rec_Modify, Fnd_Rec_ModFormula, Fnd_Find_Dialog
				// FND-103: ten OK, Cancel and sizing button variables are gone; Fnd_Gen_ButtonText is given the object names
				// Compiler_Fnd_IO
				// Compiler_Fnd_Rec
				Compiler_Fnd_Reg
				// Compiler_Fnd_Sort
				// Compiler_Fnd_SqNo
				Fnd_IO_InputDrawButtons
				Fnd_Reg_RegDialogFormMethod
				// Forms Fnd_IO_InputForm, Fnd_Rec_ModFormula, Fnd_Rec_Modify, Fnd_Reg_RegisterDialog, Fnd_Sort_Dialog, Fnd_SqNo_EditGroup (form methods and objects)
				// FND-103: the old array-based list's process variables are gone, 80 to 9
				Compiler_Fnd_Out  // The 50 Fnd_Out_Column arrays and 21 others; the View Options arrays stay
				Fnd_Out_AddField  // The commented-out array code at the foot is deleted (Wayne)
				// FND-103: Fnd_Bttn's 30 settings, pictures and arrays are properties of Fnd.Bttn; only the Initialized flag is still a process variable
				// Compiler_Fnd_Bttn
				Fnd_Bttn_Init
				Fnd_Bttn_SetVariables
				Fnd_Bttn_SetTextProperties
				Fnd_Bttn_SetBackgroundPict
				Fnd_Bttn_CreateBackgrounds
				Fnd_Bttn_MakeBackground
				Fnd_Bttn_MakeCrntBackground
				Fnd_Bttn_MakeButton
				Fnd_Bttn_MakeTextPicture
				Fnd_Bttn_MakeIconPicture
				Fnd_Bttn_MakeMenuIndicatorPic
				Fnd_Bttn_Platform
				Fnd_Bttn_Style
				Fnd_Bttn_GetSizedIconName
				Fnd_Bttn_GetPictureName
				Fnd_Bttn_GetIcon  // A failed load can no longer return the previous icon
				Test_Fnd_Bttn  // Composes a button in every style on both platforms; 36 new checks
				// FND-103: 20 more process variables that nothing reads are gone, found by a case-insensitive survey
				// Compiler_Fnd_Bttn
				Compiler_Fnd_Cmpt
				// Compiler_Fnd_Find
				// Compiler_Fnd_Gen
				// Compiler_Fnd_IO
				Compiler_Fnd_List
				// Compiler_Fnd_Loc
				// Compiler_Fnd_Rec
				// Compiler_Fnd_SqNo
				// Forms Fnd_List_Editor, Fnd_SqNo_EditGroup, Fnd_SqNo_Editor
				// FND-103: the toolbar's 20 button pictures are one array, Fnd_Tlbr_ButtonImages_apic; nothing is reached by Get pointer
				Compiler_Fnd_Tlbr  // Two variables left
				Compiler_Fnd_Tlbr2  // picture_ptr and Fnd_Tlbr_Pictures_aptr are gone
				Fnd_Tlbr_Init
				Fnd_Tlbr_Object_Draw
				Fnd_Tlbr_UpdateButtons
				Test_Fnd_Tlbr  // +2: the array has 20 elements and the redraw fills it
				// FND-34: the last test on the old naming is renamed; the runner no longer collects Fnd_Test_@
				Fnd_FCS_TestRunner
				Test_Fnd_FCS  // Was Fnd_Test_VersionCapabilities
				// FND-30: the second of the two empty Compiler_ methods is deleted
				// Compiler_Fnd_Text  // Deleted: empty since 2026-08-13, nothing called it
				// FND-64: a full documentation pass removes the pages of methods that no longer exist
				Fnd_FCS_WriteDocumentation
				// The test index every project carries: the register, and Wayne's live listing
				// ____________Test_Index  // New: 21 active, 2 scratch; not collected by the runner
				// ____________Test_Index2  // New: one call per test; never run it
				// FND-103: 13 buttons with object methods are addressed by object name, and the list box header variables are gone
				// Compiler_Fnd_Find
				// Compiler_Fnd_Gen
				// Compiler_Fnd_Loc
				// Compiler_Fnd_SqNo
				Fnd_Loc_Editor_ClickOnCodesList
				Fnd_Loc_Editor_ClickOnGroupList
				Fnd_Loc_Editor_ClickOnModsList
				// Forms Fnd_Find_Dialog, Fnd_Loc_Editor, Fnd_SqNo_EditGroup, Fnd_SqNo_Editor (form methods and objects)
				
			: ($ModDate_d=!2026-11-10!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5")
				// Beta.3 row 8: the Fnd_Out list's entity selection names an ORDA optimization context, one per table
				Fnd_Out_OpenDialog  // Create entity selection is given the context label "Fnd_Out:"+table name
				Test_Fnd_Out  // The selection, its label and getRemoteContextAttributes
				// FND-95: click-to-copy in the alert dialog, behind a setting the host turns on (form Fnd_Dlg_OSX_Dialog)
				Fnd_Dlg_SetClickToCopy  // New, shared: turns the setting on or off for every process
				Fnd_Dlg_Init  // Storage.Fnd.Dlg.ClickToCopy_b, off by default
				Compiler_Fnd_MethodParameters
				Test_Fnd_Dlg  // New: the setting's default, on and off

			: ($ModDate_d=!2026-11-10!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.1")
				// FND-35: Fnd_Nav off interprocess variables; the buttons are on Storage.Fnd.Nav, the labels on Fnd.Nav
				// Compiler_Fnd_Nav
				Fnd_Nav_Add
				Fnd_Nav_AddButtonMethod
				Fnd_Nav_AddButtonTable
				Fnd_Nav_AutoConfigure
				Fnd_Nav_ButtonMethod
				Fnd_Nav_Delete
				Fnd_Nav_Display
				Fnd_Nav_Init
				Fnd_Nav_UpdateColors
				Fnd_Nav_WindowHeight
				Fnd_Nav_WindowWidth
				Test_Fnd_Nav  // new
				Compiler_Fnd_MethodParameters
				// Fnd_Hook_Tbl_UserCanDisplay is generated in the host, and Fnd_Tbl_CreateAccessArray now executes that name
				Fnd_Gen_RequiredHookMethod
				Fnd_Gen_RequiredCompilerMethod
				Fnd_Gen_Init
				Fnd_Tbl_CreateAccessArray
				// Fnd_List_Editor and Fnd_List_EditOne forms: EDIT ITEM(*; object name) - the Form.x list reference raised error 59 (FND-35 fallout, found in the FPS smoke run)
				// FND-35: Fnd_Bttn off interprocess variables; paths and cache limit on Storage.Fnd.Bttn, the picture cache per process on Fnd.Bttn
				// Compiler_Fnd_Bttn
				Fnd_Bttn_Init
				Fnd_Bttn_Cache_Startup
				Fnd_Bttn_Cache_Image_Add
				Fnd_Bttn_Cache_Image_Get
				Fnd_Bttn_Cache_Image_Delete
				Fnd_Bttn_Cache_GarbageCollec
				Fnd_Bttn_CacheMaximumSize
				Fnd_Bttn_AlternativePicturePath
				Fnd_Bttn_GetIcon
				Fnd_Bttn_GetPictureWidth
				Fnd_Bttn_MakeCrntBackground
				Fnd_Bttn_SetVariables
				Fnd_Dlg_LoadIcon
				Fnd_Tlbr_Divider_GetPicture
				Test_Fnd_Bttn
				// FND-35: Fnd_VS off interprocess variables; the virtual structure is Storage.Fnd.VS.tables, a shared collection of {number; name; fields}
				// Compiler_Fnd_VS
				Fnd_VS_Init
				Fnd_VS_AddTable
				Fnd_VS_TableName
				Fnd_VS_FieldName
				Fnd_VS_SetTableTitle
				Fnd_VS_SetTableTitles
				Fnd_VS_SetFieldTitle
				Fnd_VS_SetFieldTitles
				Fnd_VS_ShowTable
				Fnd_VS_ReplaceString
				Fnd_VS_UseNameLists
				Fnd_VS_CreateNameLists
				Fnd_VS_TableEntry  // new
				Fnd_VS_ApplyTableTitles  // new
				Fnd_VS_ApplyFieldTitles  // new
				Fnd_VS_ReplaceInName  // new
				Test_Fnd_VS  // new
				// FND-35: Fnd_Loc off interprocess variables; the string cache and language on Storage.Fnd.Loc, the Localization Editor's state in process variables
				// Compiler_Fnd_Loc
				Fnd_Loc_Init
				Fnd_Loc_LanguageCode
				Fnd_Loc_Info
				Fnd_Loc_GetString
				Fnd_Loc_LoadStringList
				Fnd_Loc_SetLocalizationStrings
				Fnd_Loc_DuplicateList
				Fnd_Loc_Editor_ClickOnCodesList
				Fnd_Loc_Editor_ClickOnGroupList
				Fnd_Loc_Editor_ClickOnModsList
				Fnd_Loc_Editor_EditorClosed
				Fnd_Loc_Editor_Export
				Fnd_Loc_Editor_Import
				Fnd_Loc_Editor_LoadModules
				Fnd_Loc_Editor_SaveList
				Fnd_Loc_InitStorage  // new
				Fnd_Loc_DefaultLanguage  // new
				Fnd_Loc_StoreStrings  // new
				Test_Fnd_Loc  // new
				// FND-35: Fnd_SqNo off interprocess variables; the Distributor's mailbox on Storage.Fnd.SqNo, the table pointers and editor state process variables; the table is only created in a host
				// Compiler_Fnd_SqNo
				Fnd_SqNo_Init
				Fnd_SqNo_CreateTable
				Fnd_SqNo_Distributor
				Fnd_SqNo_Get
				Fnd_SqNo_Get2
				Fnd_SqNo_GetMany
				Fnd_SqNo_GetMany2
				Fnd_SqNo_Put2
				Fnd_SqNo_Set
				Fnd_SqNo_Enable
				Fnd_SqNo_LoadGroupRecord
				Fnd_SqNo_TableName
				Fnd_SqNo_Editor
				Fnd_SqNo_EditGroup
				Fnd_SqNo_InitStorage  // new
				Test_Fnd_SqNo  // new
				// FND-35: the Distributor and Fnd_SqNo_Put2 run in their own processes and set their own table pointers (Fnd_SqNo_Init)
				// Fnd_Out: back from an input form shown in the list's window, the toolbar gets New, Show All and Find back
				Fnd_IO_DisplayRecord3
				Fnd_Out_EditRecord
				Fnd_Out_UpdateToolbar
				
			: ($ModDate_d=!2026-11-09!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.1")
				// Methods flagged _DeleteMe removed before the repository goes public (beta.3)
				// Compiler_Fnd_Data  // Deleted: state on Storage.Fnd.Data since August (FND-30)
				// Compiler_Fnd_Date  // Deleted: emptied
				// Compiler_Fnd_Ext  // Deleted: emptied
				// Compiler_Fnd_Wnd  // Deleted: state on Storage.Fnd.Wnd and Fnd.Wnd (FND-54)
				// Fnd_Gen_DummyMethod  // Deleted: Fnd_Gen_SilentError is the one no-op
				// Fnd_Nav_DummyMethod  // Deleted: Fnd_Gen_SilentError
				// Fnd_Pref_DummyMethod  // Deleted: Fnd_Gen_SilentError
				// Fnd_Log_SilentError  // Deleted: Fnd_Gen_SilentError
				// Fnd_Rec_ModifyErrorHandler  // Deleted: Fnd_Gen_SilentError
				// Fnd_Out_ConfigureList  // Deleted: Fnd_Out_Default or Resources/Fnd_Out/<Table>.json appearance
				// Fnd_Out_ORDARelatedField  // Deleted: unused
				// Fnd_Out_SetupToolbar  // Deleted: unused
				// Fnd_Out_ChoosePotentialColumns  // Deleted: unused
				// Fnd_Out_ViewOptionsGridBuild  // Deleted: the Show Columns grid became a list (FND-72)
				// Fnd_Out_ViewOptionsGridPlan  // Deleted: as above
				// Fnd_Out_ViewOptionsGridJson  // Deleted: as above
				// Fnd_Out_ViewOptionsGridClick  // Deleted: as above
				Compiler_Fnd_MethodParameters  // Typing entries of the deleted methods removed
				// FND-35: interprocess variables out of the small modules; state on Storage.Fnd.<Mod>
				Fnd_Shell_Init  // Storage.Fnd.Shell.running and .noQuitProcessNames; Initialized guard
				Fnd_Shell_InitStorage  // New: makes Storage.Fnd.Shell without initialising the shell
				Fnd_Shell_ExcludeFromQuit  // Pushes onto Storage.Fnd.Shell.noQuitProcessNames
				Fnd_Shell_QuitAllProcesses  // Reads the shared collection
				Fnd_Shell_OnStartup  // Storage.Fnd.Shell.running
				Fnd_Shell_Quitter  // Storage.Fnd.Shell.running
				Fnd_Shell_IsRunning  // Storage.Fnd.Shell.running
				// Compiler_Fnd_Shell  // Interprocess section deleted
				Fnd_IO_Init  // Storage.Fnd.IO.passSelectionReceived; Initialized guard
				Fnd_IO_DisplayRecord  // Storage.Fnd.IO.passSelectionReceived
				Fnd_IO_DisplayRecord2  // Storage.Fnd.IO.passSelectionReceived
				Compiler_Fnd_IO2  // Interprocess section deleted
				Fnd_Reltd_Init  // Storage.Fnd.Reltd.one and .many replace the two pointer arrays
				Fnd_Reltd_Pointers  // New: a side of the relation map as a pointer array
				Fnd_Reltd_GetManyKeys  // Through Fnd_Reltd_Pointers
				Fnd_Reltd_GetOneKeys  // Through Fnd_Reltd_Pointers
				Fnd_Reltd_FindRelated  // Through Fnd_Reltd_Pointers
				// Compiler_Fnd_Reltd  // Deleted: nothing left to declare
				Fnd_RegG_Init  // Storage.Fnd.RegG.defaultFeatureCode and .unlockCodeFormat
				Fnd_RegG_GenerateUnlockCode  // Reads Storage.Fnd.RegG
				// Compiler_Fnd_RegG  // Deleted: nothing left to declare
				Fnd_Tbl_Init  // Storage.Fnd.Tbl.userCanAccess
				Fnd_Tbl_CreateAccessArray  // Builds the collection and stores it shared
				Fnd_Tbl_UserCanAccess  // Reads Storage.Fnd.Tbl.userCanAccess
				// Compiler_Fnd_Tbl  // Deleted: nothing left to declare
				Fnd_Tlbr_Init  // Storage.Fnd.Tlbr.maxObjects; Initialized guard
				Fnd_Tlbr_Clear  // Storage.Fnd.Tlbr.maxObjects
				Fnd_Tlbr_Button_Add  // Storage.Fnd.Tlbr.maxObjects
				Fnd_Tlbr_Button_Insert  // Storage.Fnd.Tlbr.maxObjects
				Fnd_Tlbr_Divider_Add  // Storage.Fnd.Tlbr.maxObjects
				Compiler_Fnd_Tlbr2  // Interprocess section deleted
				Fnd_Find_Init  // Storage.Fnd.Find.Initialized guard; dead <>Fnd_Find_DistinctPaths_at gone
				// Compiler_Fnd_Find  // Interprocess section deleted
				Fnd_Sort_Init  // Storage.Fnd.Sort.Initialized guard
				// Compiler_Fnd_Sort  // Interprocess section deleted
				Fnd_Rec_Init  // Storage.Fnd.Rec.Initialized guard
				// Compiler_Fnd_Rec  // Interprocess section deleted
				Fnd_Prnt_Init  // No state left; calls Fnd_Init only
				// Compiler_Fnd_Prnt  // Deleted: nothing left to declare
				Compiler_DeleteThese  // Dead <>Fnd_Art_ declarations removed
				Test_Fnd_Log  // Reads Storage.Fnd.Shell.noQuitProcessNames
				// FND-35: Fnd_Gen off interprocess variables
				Fnd_Gen_Init  // Storage.Fnd.Gen: Initialized, runningInHost, quitting, menuName, waitToContinue, installedComponents, unavailableComponents
				Fnd_Gen_RunningInHost  // Storage.Fnd.Gen.runningInHost
				Fnd_Gen_IsRunning  // Through Fnd_Gen_RunningInHost
				Fnd_Gen_QuitNow  // Storage.Fnd.Gen.quitting; reads False before Storage.Fnd.Gen exists
				Fnd_Gen_CancelQuit  // Storage.Fnd.Gen.quitting
				Fnd_Gen_Quitting  // Storage.Fnd.Gen.quitting
				Fnd_Gen_MenuBar  // Storage.Fnd.Gen.menuName
				Fnd_Gen_WaitToContinue  // Storage.Fnd.Gen.waitToContinue
				Fnd_Gen_ComponentAvailable  // The two component lists are shared collections
				Fnd_Gen_VerifyStructureItem  // Fnd_Gen_Field_ptr is a process variable
				Fnd_Gen_RequiredHookMethod  // Reads Fnd_Gen_RunningInHost
				Fnd_Gen_RequiredHostMethod  // Reads Fnd_Gen_RunningInHost
				Fnd_Gen_RequiredCompilerMethod  // Reads Fnd_Gen_RunningInHost
				Fnd_Bttn_GetIcon  // Reads Fnd_Gen_RunningInHost
				Fnd_Dlg_LoadIcon  // Reads Fnd_Gen_RunningInHost
				// Compiler_Fnd_Gen  // Interprocess section deleted: twelve of the twenty-one were declared and never read
				Test_Fnd_Gen  // Storage.Fnd.Gen, the component lists, quitting, running in host
				// FND-35: Fnd_Reg off interprocess variables
				Fnd_Reg_Init  // Storage.Fnd.Reg: settings, secret key, feature table, Initialized; Fnd.Reg: dialog state; pointers per process; the first process does the setup (FND-89)
				Fnd_Reg_FeatureEntry  // New: the feature's shared entry in Storage.Fnd.Reg.features, keyed by code
				// Fnd_Reg_FeatureCodeIndex  // Deleted: an index into arrays that no longer exist
				Fnd_Reg_FeatureName  // Through Fnd_Reg_FeatureEntry; no semaphore
				Fnd_Reg_DemoMessage  // Through Fnd_Reg_FeatureEntry; no semaphore
				Fnd_Reg_BuyNowURL  // Through Fnd_Reg_FeatureEntry; no semaphore
				Fnd_Reg_Reset  // Resets or removes the feature entry; no semaphore
				Fnd_Reg_SetSecretKey  // Storage.Fnd.Reg.secretKey
				Fnd_Reg_DemoDialog  // Fnd.Reg.dialogFeatureCode and .doneWithDemoDialog
				Fnd_Reg_RegistrationDialog  // As above
				Fnd_Reg_DemoDialogFormMethod  // Fnd.Reg.finishTime and .buyNowURL; the pointers are process variables
				Fnd_Reg_RegDialogFormMethod  // Process variables for the dialog
				Fnd_Reg_SetHostVars  // Sets the process pointers
				Compiler_Fnd_Reg  // Interprocess section deleted; process section declares the pointers and dialog variables
				Test_Fnd_Reg  // New: settings, the feature table, the secret key, Fnd.Reg
				// FND-35: Fnd_Menu off interprocess variables
				Fnd_Menu_Init  // Storage.Fnd.Menu holds the menus; Fnd.Menu the process state; first process builds, others wait
				Fnd_Menu_BuildMenuBar  // Built into locals, stored in one Use; the Nav Palette item is counted in the Tools menu, so it can be disabled
				Fnd_Menu_EnableDisableItems  // Reads Storage.Fnd.Menu
				Fnd_Menu_Window_Update  // Reads Storage.Fnd.Menu.windowMenu
				Fnd_Menu_MenuBar  // Storage.Fnd.Menu.menuBar; Fnd.Menu.lastMenuBarName
				Fnd_Menu_MenuBarName  // Fnd.Menu.menuName and .windowMenuNumber
				Fnd_Out_ViewOptionsFront  // Reads Storage.Fnd.Menu
				// Fnd_Menu_LoadMenuTitles  // Deleted: set twenty-one interprocess strings that nothing read; its one call was commented out in 2005
				// Compiler_Fnd_Menu  // Interprocess section deleted
				Test_Fnd_Menu  // New: the menu bar and its menus on Storage.Fnd.Menu
				// FND-35: Fnd_Pref and Fnd_Msg off interprocess variables
				Fnd_Pref_XmlParse  // Second parameter: the parser state object, in place of six interprocess variables
				Fnd_Pref_LoadLegacyPrefs  // Makes the state object
				Fnd_Pref_Display  // Form name crosses to the new process on Storage.Fnd.Pref.formName
				// Compiler_Fnd_Pref  // Interprocess section deleted
				Fnd_Msg_Init  // Storage.Fnd.Msg: settings and the messages queue, a shared collection
				Fnd_Msg_Send  // Pushes a shared object; an optional blob travels as Base64 text
				Fnd_Msg_Get  // Takes the oldest message for the process out of the queue
				Fnd_Msg_BackgroundProcess  // Walks the queue; dead or timed-out messages are removed, not flagged
				Fnd_Msg_QuitBackgroundProcess  // Clears the queue
				Fnd_Msg_GetParameter  // Storage.Fnd.Msg.paramDelimiter
				Fnd_Msg_PackParameters  // Storage.Fnd.Msg.paramDelimiter
				// Fnd_Test_PackParameters  // Renamed Test_Fnd_Msg (FND-34), which also tests the queue
				Test_Fnd_Msg  // New: packing, Send, Get, blob round trip, QuitBackgroundProcess
				// Fnd_Msg_BlobToPicture  // Deleted: the 2003 blob-in-a-picture disguise is not needed by a shared object
				// Fnd_Msg_PictureToBlob  // Deleted: as above
				// Compiler_Fnd_Msg  // Deleted: nothing left to declare
				// FND-35: Fnd_List off interprocess variables; records through ORDA
				Fnd_List_Init  // Storage.Fnd.List for the session (infoName, Initialized); the editor state on Fnd.List; semaphore gone
				Fnd_List_Dataclass  // New: ds.Fnd_List or Null, in place of the four structure pointers
				Fnd_List_SaveEntity  // New: save with a wait for a locked record; the ORDA successor to Fnd_List_RecordLoaded
				Fnd_List_ListToRecord  // ORDA
				Fnd_List_UpdateStructureLists  // ORDA; literal semaphore name
				Fnd_List_OnStartup  // ORDA
				Fnd_List_OnExit  // ORDA; the stamp is written as Mac text, as it is read
				Fnd_List_CreateTable  // The index is made in SQL; no pointers
				Fnd_List_Editor  // DIALOG receives Fnd.List, so Form is the editor state
				Fnd_List_EditOne2  // As above; the host writes the list reference into listRef_i
				Fnd_List_AddToListEditor  // Fnd.List.listOfLists
				Fnd_List_SaveListItems  // Fnd.List
				Fnd_List_UpdateItemsList  // Fnd.List
				Compiler_Fnd_List  // Interprocess section deleted
				Test_Fnd_List  // New: Storage.Fnd.List, Fnd.List, Fnd_List_AddToListEditor, Fnd_List_Dataclass

			: ($ModDate_d=!2026-11-08!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// FND-81: search box titles and hint override
				Fnd_Out_AddSearchField  // Third parameter title; object keys fo_field, fo_operator, fo_title
				Fnd_Out_SearchFieldPointer  // New: the field an attribute path ends at
				Fnd_Out_SearchHint  // New: replaces the box's hint and tooltip
				Fnd_Out_SearchHelp  // Shared
				Fnd_Out_Init  // searchHint, searchTooltip
				Fnd_Out_OpenDialog  // Hint and tooltip reset per list
				Fnd_Gen_RequiredHookMethod  // Fnd_Hook_Out_SearchFields template
				Test_Fnd_Out  // Titles, Fnd_Out_SearchFieldPointer, Fnd_Out_SearchHint

			: ($ModDate_d=!2026-11-06!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// FND-82: user-facing list font
				Fnd_Out_ColumnFont  // New: the column's own font, else the list's
				Fnd_Out_FontChoice  // New: the Font popup's values and selection
				Fnd_Out_Init  // standardFontName
				Fnd_Out_OpenDialog  // Font restored from the visual default and the saved list; standardFontName captured
				Fnd_Out_ViewOptionsState  // fontName, standardFontName
				Fnd_Out_ViewOptionsWithDefaults  // fontName default
				Fnd_Out_ViewOptionsLoad  // Header lists fontName
				Fnd_Out_ViewOptionsApply  // "apply" takes fontName; saved with the visual default and on reset
				Fnd_Out_LayoutApply  // Font from the layout, the standard one when it has none
				Fnd_Out_LayoutList  // Standard entry carries fontName
				Fnd_Out_LayoutSaveAs  // Keeps fontName
				Fnd_Out_LayoutPublish  // Keeps fontName
				Fnd_Out_LayoutSaveBuiltIn  // Keeps fontName
				Fnd_Out_ApplyAppearance  // Sets the font on columns and headers
				Fnd_Out_StyleColumn  // Sets the column's font
				Fnd_Out_InsertColumn  // Column font via Fnd_Out_ColumnFont
				Fnd_Out_ApplyColumnOverrides  // fo_fontName overridable
				Fnd_Out_ViewOptionsColumnPanel  // Font popup load and send
				Fnd_Out_ViewOptionsRedraw  // Font popup
				Compiler_Fnd_MethodParameters  // Typing for the two new methods
				Test_Fnd_Out  // Font choice, column font, layouts

			: ($ModDate_d=!2026-11-06!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// Review of FND-54 and FND-81
				Fnd_Wnd_SendCloseRequests  // Before a window exists: marks the next one
				Fnd_Wnd_OpenWindow  // Honours that
				Fnd_Wnd_CloseAllWindows2  // Prime waits until siblings have gone; disposable prime is asked
				Fnd_Wnd_Register  // Prime heuristic: the calling process's windows only
				Fnd_Menu_Window_Add  // Empty text uses the window title
				Fnd_Out_SearchClear  // Shared, for EXECUTE METHOD IN SUBFORM
				Fnd_Out_SearchPlace  // Hidden when there is no toolbar band
				Fnd_Out_SearchRun  // Refreshes the menu items
				Fnd_Out_SearchHelp  // Optional maximum length, for the placeholder
				Fnd_Menu_EnableDisableItems  // A Fnd_Out list's own count decides
				Fnd_IO_UpdateToolbar  // A Fnd_Out list's own count decides; Print follows it
				Fnd_Out_UpdateToolbar  // Print follows the list
				Test_Fnd_Wnd  // SendCloseRequests before a window; no prime across processes

			: ($ModDate_d=!2026-11-06!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Pre-1900 ISO dates on 21 R
				Fnd_Date_DateAndTimeToISO  // Built from the date's parts
				Test_Fnd_Date  // No dependence on String with ISO date
				Fnd_Out_SearchDate  // Reads a bare ISO date
				Test_Fnd_Out  // Search box tests (FND-81)

			: ($ModDate_d=!2026-11-06!) & ($Developer_t="WBS") & ($agent_t="Claude Haiku 5.5")
				// Beta 2: click-to-copy no longer repeats the heading (FND-95, form Fnd_Dlg_OSX_Dialog)
				Test_Fnd_Out  // Layout popup expectations follow Manage Layouts

			: ($ModDate_d=!2026-11-04!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Fnd_Out search box (FND-81); form Fnd_Out_Search is the subform
				Fnd_Out_AddSearchField  // Declares one searched field: pointer, path or object
				Fnd_Out_SearchRun  // Runs the search in the list's form; empty text shows all
				Fnd_Out_SearchQuery  // One ORDA query ORing the declared fields by type
				Fnd_Out_SearchDate  // Today, Yesterday, day, d/m in system order, full date
				Fnd_Out_SearchFieldType  // Field type of a path through relations
				Fnd_Out_SearchHelp  // Searched field names for the help tip
				Fnd_Out_SearchInput  // Input events: keystroke timer, Enter, focus ring
				Fnd_Out_SearchClear  // Clear button; also empties the box after Show All or Find
				Fnd_Gen_SelectionChanged  // Empties the search box when the list is replaced
				Fnd_Out_SearchShowClear  // Clear button, and the Windows magnifier swap
				Fnd_Out_SearchPlace  // Places the box right of the toolbar buttons, hides it when too narrow
				Fnd_Out_Init  // searchFields; creates the two search hooks
				Fnd_Out_OpenDialog  // Calls Fnd_Hook_Out_SearchFields
				Fnd_Out_FormMethod  // Hides, tips and places the Fnd_Out_Search object
				Fnd_Gen_RequiredHookMethod  // Fnd_Hook_Out_SearchFields and Fnd_Hook_Out_Search templates
				Fnd_Gen_GeneratedReport  // Regeneration report is a plain Alert2 on the UI worker
				Fnd_Gen_RequiredCompilerMethod  // Typing for both hooks
				Fnd_Gen_SelectionChanged  // Forgets the previous search

			: ($ModDate_d=!2026-11-04!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// Fnd_Out: error 1600 on outside call in 4Vet
				Fnd_Out_AddToSelection  // Table from Form.listData; stray or deleted record ignored

			: ($ModDate_d=!2026-11-03!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Fnd_Wnd: process variables moved onto Fnd.Wnd; Compiler_Fnd_Wnd emptied (FND-54)
				// Compiler_Fnd_Wnd  // Emptied, marked _DeleteMe
				Fnd_Wnd_Init  // Defaults written to Fnd.Wnd, which keeps closeRequested
				Fnd_Wnd_OpenWindow  // Init now runs before the coordinates are stored
				Fnd_Wnd_OpenFormWindow  // Width and height read into locals
				
			: ($ModDate_d=!2026-11-03!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// Fnd_Wnd defect fixes (FND-54)
				Fnd_Wnd_OpenWindow  // StackedOnWindow uses the vertical offset
				Fnd_Wnd_SendCloseRequests  // Records the target's process name
				Fnd_Wnd_CloseAllWindows2  // Excluded from quit
				Fnd_Wnd_MoveOnScreen  // Header corrected; multi-screen branch in Windows SDI too
				
			: ($ModDate_d=!2026-11-03!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Fnd_Menu: Window menu rendered from the Fnd_Wnd registry, one item per window (FND-54)
				Fnd_Menu_Window_Add  // New trailing optional $prime_b; registers the window
				Fnd_Menu_Window_Remove  // Clears inMenu only
				Fnd_Menu_Window_Update
				Fnd_Menu_WindowItem  // Reads the item parameter: a window reference or "closeAll"
				Fnd_Menu_Init  // Window arrays removed
				// Compiler_Fnd_Menu
				// Fnd_Menu_LoadMenuTitles
				Compiler_Fnd_MethodParameters
				
			: ($ModDate_d=!2026-11-03!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Fnd_Wnd: interprocess variables replaced by the Storage.Fnd.Wnd window registry (FND-54)
				// Compiler_Fnd_Wnd  // Interprocess section deleted
				Fnd_Wnd_Init  // Builds Storage.Fnd.Wnd; no longer reads the screens or the menu bar
				Fnd_Wnd_GetNextStackElement  // Reserves the highest slot plus one in the registry
				Fnd_Wnd_OpenWindow  // Registers the window; the cascade position is computed from the slot
				Fnd_Wnd_Purge  // New method; drops entries whose window or process has gone
				Fnd_Wnd_Register  // New method; adds a window or merges options, with the prime rule
				Fnd_Wnd_Unregister  // New method
				Fnd_Wnd_Windows  // New method; filtered copy of the live entries
				Fnd_Wnd_SendCloseRequests  // Marks the process's frontmost window closeable
				Fnd_Wnd_CloseAllWindows  // Sets Storage.Fnd.Wnd.closing; dead locals and the self-assignment removed
				Fnd_Wnd_CloseAllWindows2  // Asks each closeable window once through CALL FORM, siblings before the prime
				Fnd_Wnd_CloseRequest  // New method; runs inside the window being closed
				Fnd_Wnd_CloseWindow  // New method; closes one window, a prime after its siblings
				Fnd_Wnd_CloseNow  // Also true for a window asked to close singly
				Fnd_Wnd_CancelCloseAll
				Fnd_Wnd_BringToFront  // Shows a hidden process first
				Fnd_Wnd_MoveOnScreen  // Reads the screens live
				Test_Fnd_Wnd  // Ported to the registry
				

			: ($ModDate_d=!2026-11-01!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Documentation opens the online reference
				Fnd_Shell_Documentation
				
				//MARK: 10 October

			: ($ModDate_d=!2026-11-01!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Fnd_Dlg: process and interprocess variables replaced by Fnd.Dlg and Storage.Fnd.Dlg
				// Compiler_Fnd_Dlg  // Deleted; nothing left to declare
				Fnd_Dlg_Init  // Builds Storage.Fnd.Dlg once and Fnd.Dlg per alert
				Fnd_Dlg_LoadIcon  // New method; resolves the icon name into Fnd.Dlg.IconPicture, called by Fnd_Dlg_FormAlert
				Fnd_Dlg_Display  // Resets by clearing Fnd.Dlg, keeping the entered request value
				Fnd_Dlg_FormAlert  // DIALOG opened with Fnd.Dlg; loads the icon; button 2 read from buttonClicked_i
				Fnd_Dlg_FixButtonTexts  // Works on Fnd.Dlg
				Fnd_Dlg_SetText  // Works on Fnd.Dlg
				Fnd_Dlg_SetButtons  // Works on Fnd.Dlg; Count parameters read once
				Fnd_Dlg_SetCancelable  // Works on Fnd.Dlg
				Fnd_Dlg_SetRequest  // Works on Fnd.Dlg
				Fnd_Dlg_GetRequest  // Reads Fnd.Dlg
				Fnd_Dlg_Confirm  // Reads Text2_t from Fnd.Dlg
				Fnd_Dlg_SetIcon  // Sets Fnd.Dlg.IconPictureName_t; anything but Warn or Stop means Note
				Fnd_Dlg_CustomIcon  // Sets Fnd.Dlg.IconPictureName_t
				Fnd_Dlg_MessageOpen  // Copies the settings into Storage.Fnd.Dlg
				Fnd_Dlg_MessageOpen2  // Reads Storage.Fnd.Dlg; passes the height adjustments as the Form object
				Fnd_Dlg_MessageUpdate  // Progress in Storage.Fnd.Dlg
				Fnd_Dlg_MessageClose  // Resets by clearing Fnd.Dlg
				Fnd_Dlg_MessageCanceled  // Reads Storage.Fnd.Dlg
				Fnd_Dlg_SetProgress  // Progress in Storage.Fnd.Dlg
				// Form: Fnd_Dlg_OSX_Dialog/method  // Fields from Form; clicks recorded in Form.buttonClicked_i
				// Form: Fnd_Dlg_MessageDialog/method  // Fields from Form; settings from Storage.Fnd.Dlg
				
			: ($ModDate_d=!2026-11-01!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.1")
				// Foundation dates from 1993, not 2003 (Walt Nelson, 4DMethod #6); copyright and credits follow
				Fnd_FCS_BuildComponent  // Info.plist copyright starts at 1993
				Fnd_FCS_BuildComponent  // InfoPlist.json written as UTF-8 without a BOM
				Fnd_FCS_BuildComponent  // Documentation passes silent and inline during a build
				Fnd_FCS_BuildComponent  // Successful build logged rather than alerted; no SHOW ON DISK
				Fnd_FCS_WriteDocumentation  // Inline exclude-private pass clears the Methods folder first, so a build ships public pages only
				Fnd_Shell_Documentation  // Opens like every Foundation window: Fnd_Gen_LaunchAsNewProcess, Fnd_Wnd, menu bar, Window menu
				// Resources: Fnd_Art/Credits_EN.txt and Credits_FR.txt - Third-Party Modules block acknowledges Cannon Smith's Constants, DevSync and DevQuickOpen; Guide/11-Developer-Tooling.md documents Fnd_FCS
				// Resources: Fnd_Art/Credits_EN.txt and Credits_FR.txt - eleven contributors named in Foundation-History.json added to the list, Jérôme Pupier added to both; the incorporated components (Mitchenall, Dillon, Laveaux, Cannon Smith's Object module) named in the Third-Party Modules block, README and Guide chapter 1
				// Fnd_Find_GetDistinctAttributes, 2 and 3 moved to the Project Trash: a 2017 stub that never did anything, and its two dead callers
				
			: ($ModDate_d=!2026-10-29!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// FND-96: the standalone Logging component is removed; the test harness records through Fnd_Log
				Fnd_FCS_TestAssert  // Writes the Fnd_FCS_Test log through Fnd_Log (FND-96)
				Fnd_FCS_TestEnd  // Writes the tally through Fnd_Log (FND-96)
				
				// FND-92: duplicate images consolidated
				Fnd_Bttn_MakeMenuIndicatorPic  // Reads Fnd_Bttn_Pictures, not the removed Fnd_Tlbr_Images (FND-92)
				
				// FND-92: compile-check scheduler files removed from Resources before the build
				Fnd_FCS_BuildComponent  // Deletes schedulerResult.json and schedulerRequest.json before BUILD APPLICATION (FND-92)
				
				// FND-5 (D6): one version in InfoPlist.json; the target comes from the running 4D
				Fnd_FCS_BuildComponent  // Version optional; target from Application version; output under Foundation-<target>
				__BuildComponent  // Bare call
				
			: ($ModDate_d=!2026-10-28!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// FND-93: the registration dialog is not shown once registered
				Fnd_Reg_RegistrationDialog  // Checks the state before opening (FND-93)
				
				// FND-94: a tampered record reports Expired on the call that detects it
				Fnd_Reg_VerifyRecord  // Reloads the record after blanking it (FND-94)
				
				// FND-90: days remaining honour a demo period set before the demo starts
				Fnd_Reg_GetExpirationDate  // Uses the record's Demo_Days before the start date is set (FND-90)
				
				// FND-87: Fnd_Reg never aborts on duplicate records for a feature code
				Fnd_Reg_ResolveDuplicates  // New method (FND-87)
				Fnd_Reg_LoadRegistrationRecord  // Resolves duplicates instead of ABORT (FND-87)
				Fnd_Reg_SaveRegistrationInfo  // Resolves duplicates instead of ABORT (FND-87)
				Fnd_Reg_VerifyRecord  // Reports through Fnd_Gen_BugAlert2 instead of ABORT (FND-87)

			: ($ModDate_d=!2026-10-27!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// FND-91: list column widths survive a reopen - nothing lays the columns out before the (0-On Load) width pass
				Fnd_Out_FormMethod  // (0-On Load) resets Form.columnWidths and sets Form.columnsReady; On Resize waits for it
				Fnd_Out_ListBoxMethod  // On Column Resize waits for Form.columnsReady
				Fnd_Out_FillLastColumn  // Header: not before Form.columnsReady

			: ($ModDate_d=!2026-10-27!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// FND-85 follow-up: Fnd_XXX_Init methods are never shared
				Fnd_Reg_Init  // Private again; no { ask } option and no result. FND-86: clears $Fnd_Reg_Semaphore, the semaphore it takes
				Fnd_Reg_IsActive  // New: whether Fnd_Reg is active for this session
				Fnd_Reg_DemoDays  // Calls Fnd_Reg_Init as a procedure and works only while Fnd_Reg_IsActive; likewise the methods below
				Fnd_Reg_DemoDialog
				Fnd_Reg_GetExpirationDate
				Fnd_Reg_GetLicenseInfo
				Fnd_Reg_GetUnlockCode
				Fnd_Reg_GetUserName
				Fnd_Reg_LoadRegistrationRecord
				Fnd_Reg_Register
				Fnd_Reg_RegistrationDialog
				Fnd_Reg_RegistrationState
				Fnd_Reg_Reset
				Fnd_Reg_SaveRecord
				Fnd_Reg_SaveRegistrationInfo
				Fnd_Reg_StartDemoPeriod
				Fnd_Reg_VerifyRecord
				// FPS: Fnd_Test_Reg deleted; Fnd_Reg's missing-table question is tested by hand

				Fnd_Art_VersionHistory  // New: the developer's version history or release notes for the About box
				Fnd_Art_Init  // Adds the versionHistory key
				Fnd_Art_About  // The generic About box opens in a resizable window
				// Form: Fnd_Art_About - About tab shows the version history when one is set; tab contents grow with the window
				// FND-85: Fnd_Reg offers to create its table, and is inactive rather than aborting without it
				Fnd_Reg_CreateTable  // New: SQL CREATE TABLE Fnd_Reg, interpreted host only
				Fnd_Reg_TableExists  // New: whether the host has a Fnd_Reg table
				Fnd_Reg_Init  // Shared; checks for the table first, asks unless { ask : False }, returns whether active
				Fnd_Reg_Info  // Header: the table and Fnd_Reg_CreateTable
				Fnd_Reg_DemoDays  // Returns while inactive; likewise the methods below
				Fnd_Reg_DemoDialog
				Fnd_Reg_GetExpirationDate
				Fnd_Reg_GetLicenseInfo
				Fnd_Reg_GetUnlockCode
				Fnd_Reg_GetUserName
				Fnd_Reg_LoadRegistrationRecord
				Fnd_Reg_Register
				Fnd_Reg_RegistrationDialog
				Fnd_Reg_RegistrationState
				Fnd_Reg_Reset
				Fnd_Reg_SaveRecord
				Fnd_Reg_SaveRegistrationInfo
				Fnd_Reg_StartDemoPeriod
				Fnd_Reg_VerifyRecord

			: ($ModDate_d=!2026-10-26!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_FCS_BuildComponent  // FND-59: Info.plist copyright names all three holders; CFBundleGetInfoString no longer doubles "Foundation"
				// Form: Fnd_Art_About - Licence tab shows Resources/MIT Licence.txt as it is (now a copy of LICENSE); username easter egg commented

			: ($ModDate_d=!2026-10-25!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_Loc_LanguageCode  // German is "DE" (ISO 639-1), not "GR", the code for Greece
				Fnd_Loc_Init  // Likewise
				Fnd_Art_Localize  // New: registers the Fnd_Art lists, as the other modules' _Localize methods do
				Fnd_Art_Init  // Calls Fnd_Art_Localize in place of the commented-out Fnd_Loc_LoadTranslation
				// Form: Fnd_Art_About - tab labels from the Fnd_Art lists (EN, FR); Foundation credits read from Resources/Fnd_Art/Credits_EN.txt and Credits_FR.txt

			: ($ModDate_d=!2026-10-24!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// FND-59 follow-up: FPS lists.json - Loc_General_EN*/FR* About-box lines now Version 6.0, Copyright © 2026 Wayne Stewart, https://foundation.open4dshell.com/; FR MultiWindowInterface translated
				Fnd_Dlg_MessageOpen  // New process uses the default stack; 32 KB gave "Stack is full" in Fnd_Dlg_MessageOpen2 on 4D 20
				Fnd_List_CreateTable  // New process uses the default stack, not 128 KB
				Fnd_SqNo_CreateTable  // New process uses the default stack, not 128 KB

			: ($ModDate_d=!2026-10-23!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				Fnd_Art_Init  // Storage keys AboutFormName, StartupFormName, StartupProcessName match their readers; About no longer opens an empty form name
				Fnd_Art_SetStartupDialogForm  // Reads Storage.Fnd.Art.StartupFormName, not Storage.Fnd.StartupFormName
				Fnd_Reg_Info  // Fnd_Reg headers: licenses the host application, not Foundation; secret-key security note (FND-63)
				// Form: Fnd_Art_About - hard-coded Batton/Nelson/Stewart credit and MIT License line; documentation index carries it too (FND-59)
				// FND-44: class wnd renamed _wnd_sketch, so hosts no longer see the unfinished cs.fnd.wnd
				Fnd_Gen_Init  // Foundation's own licensing removed: Fnd_Gen_Reg_*, Compiler_Fnd_Gen_Reg, Fnd_Gen_RemoveActivationCode, both forms, Fnd_License.xml (FND-61, FND-62)
				// FND-39: a host without Fnd_Host_ListToArray gets one report naming it, not empty strings and a report per label
				Fnd_Loc_GetString  // FND-39 follow-up: the two remaining Fnd_Gen_BugAlert calls are Fnd_Gen_BugAlert2
				Fnd_Loc_ListToArray  // Checks the hook exists; reports its absence once per session
				Fnd_Loc_LoadStringList  // Both lists empty is a failure of its own
				Fnd_Loc_GetString  // No report per label from a list that loaded empty
				// FND-42: FPS menus.json - the dead Tools > Component Report item (Fnd_Gen_ComponentReport) and the separator below it removed

			: ($ModDate_d=!2026-10-21!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Fnd_Out picture display format
				Fnd_Out_StyleColumn  // A picture's format constant is applied as a character
				Fnd_Out_ViewOptionsColumnPanel  // Picture format list; hasFormatList
				Fnd_Out_fieldType  // A "Formula: " returning a picture is Is picture
				Fnd_Out_AddField  // fo_format documented; object fo_format kept for date, time, picture
				// Fnd_Out right-click menu hook (FND-83)
				Fnd_Out_EditRecord  // New: opens a row's record for editing; the double-click and the hook template use it
				Fnd_Out_EditSelection  // New: opens each record of an entity selection for editing, in one new process
				Fnd_Out_EditSelectionProc  // New: that process's body
				Fnd_Out_ListBoxMethod  // Contextual click selects, unloads the record, calls Fnd_Hook_Out_ContextMenu, redisplays
				Fnd_Out_Init  // Creates Fnd_Hook_Out_ContextMenu once per session
				Fnd_Out_Info  // Version 7.1
				Fnd_Gen_RequiredHookMethod  // Fnd_Hook_Out_ContextMenu template; Edit Record(s) disabled above a limit
				Fnd_Gen_RequiredCompilerMethod  // Fnd_Hook_Out_ContextMenu typing
				Compiler_Fnd_MethodParameters  // Fnd_Out_EditRecord typing

			: ($ModDate_d=!2026-10-18!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// A stale host method is replaced and a hook with a changed signature reported, both at startup
				Fnd_Gen_RequiredHostMethod  // Any method not beginning with its template is replaced, the old code kept commented out
				Fnd_Gen_RequiredHookMethod  // Reports a declared signature that no longer matches; never rewrites
				Fnd_Gen_MethodBody  // New: method code reduced to its comparable body
				Fnd_Gen_MethodSignature  // New: the declared parameter and return types as text
				// Fnd_Out vertical alignment: layout vAlign, per-column fo_vAlign, default Align center
				Fnd_Out_ColumnVAlign  // New: the vertical alignment a column's cells take
				Fnd_Out_StyleColumn  // Cells take it
				Fnd_Out_ApplyAppearance  // Cells take it, layout-wide
				Fnd_Out_ApplyColumnOverrides  // fo_vAlign is an override
				Fnd_Out_ViewOptionsColumnPanel  // Vertical alignment drop-down
				Fnd_Out_ViewOptionsRedraw  // Vertical alignment popup
				Fnd_Out_ViewOptionsApply  // vAlign applied, saved, reset
				Fnd_Out_ViewOptionsState  // Carries vAlign
				Fnd_Out_Init  // columnVAlign
				Fnd_Out_Default  // vAlign tag
				Fnd_Out_AppearanceMerge  // Layers vAlign
				Fnd_Out_ApplyDefaults  // Layers vAlign
				Fnd_Out_DevConfigLoad  // Appearance may hold vAlign
				Fnd_Out_OpenDialog  // Restores a saved vAlign
				Fnd_Out_LayoutApply  // Restores a layout's vAlign
				Fnd_Out_LayoutList  // Standard carries vAlign
				Fnd_Out_LayoutSaveAs  // A layout carries vAlign
				Fnd_Out_LayoutSaveBuiltIn  // A layout carries vAlign
				Fnd_Out_LayoutPublish  // A layout carries vAlign
				Fnd_Out_AddField  // fo_vAlign
				Fnd_Out_InsertColumn  // fo_vAlign documented
				Fnd_FCS_Constants  // fo_vAlign, Fnd_Out_VAlign
				Compiler_Fnd_MethodParameters  // Fnd_Out_ColumnVAlign typing
				
			: ($ModDate_d=!2026-10-18!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// A host or hook method that cannot be judged is reported as left unchanged, to be checked
				Fnd_Gen_RequiredHostMethod  // Declares nothing: recorded, not replaced
				Fnd_Gen_RequiredHookMethod  // Declares nothing where Foundation passes or expects values: recorded
				
				// A host method is replaced only when its declared signature differs, not its wording
				Fnd_Gen_RequiredHostMethod  // Compares Fnd_Gen_MethodSignature, as the hook check does
				Fnd_Gen_MethodSignature  // Skips /* */ blocks, so a replaced method's old code is not read
				
				// Generated-method changes are reported in one alert and opened for review
				Fnd_Gen_GeneratedReport  // New: collects the changes, then one alert and METHOD OPEN PATH for each
				Fnd_Gen_RequiredHostMethod  // Records rather than alerts; a replacement keeps the host's attributes
				Fnd_Gen_RequiredHookMethod  // Records a signature mismatch rather than alerting
				Fnd_Gen_RequiredCompilerMethod  // Records rather than alerts; a replacement keeps the attributes
				Fnd_Shell_OnStartup  // Flushes the report after the host methods
				Fnd_Out_Init  // Flushes the report after the row-style hook
				
				// Compiler_Fnd_HookAndHost suits the running 4D and is kept up to date
				Fnd_Gen_RequiredCompilerMethod  // Typing block active or wrapped by version; an existing copy missing entries is replaced
				Fnd_Gen_HasTypingEntries  // New: are all of a template's C_XX entries present
				Fnd_Gen_Init  // Calls Fnd_Gen_RequiredCompilerMethod on every launch
				
				// Foundation open on its own is not a host: nothing is generated into it
				Fnd_Gen_Init  // <>Fnd_Gen_RunningInHost_b compares structure files, set before the hooks are generated
				Fnd_Bttn_GetIcon  // The unreachable Fnd_Host_GetPictureFromLibrary branch removed
				Fnd_Out_AddField  // Reads fo_vAlign through the constant
				
				// A stale one-parameter Fnd_Host_IO_DisplayDialog dropped Fnd_Out's form data
				Fnd_Gen_RequiredHostMethod  // Replaces it in an interpreted host
				
			: ($ModDate_d=!2026-10-16!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5.5")
				// Fnd_Hook_Out_RowStyle is created like the other hooks (FND-79)
				Fnd_Gen_RequiredHookMethod
				Fnd_Gen_RequiredCompilerMethod
				Fnd_Out_Init  // Creates Fnd_Hook_Out_RowStyle once per session
				Fnd_Out_OpenDialog  // On close, saves only the columns (FND-80)
				Fnd_Out_ViewOptionsState  // A vanished layout in force reads as Standard (edited) (FND-80)
				
			: ($ModDate_d=!2026-10-16!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Fnd_Out row style: per-layout rules and a host hook (FND-79)
				Fnd_Out_ApplyRowStyle
				Fnd_Out_FormMethod  // (0-On Load) applies the row style
				Fnd_Out_ViewOptionsApply  // Applies the row style after every action; rowStyle sync; "editRowRule"
				Fnd_Out_ViewOptionsState  // rowStyle
				Fnd_Out_ViewOptionsWithDefaults  // rowStyle defaults to an empty collection
				Fnd_Out_LayoutApply  // Restores the layout's rowStyle
				Fnd_Out_LayoutSaveAs  // rowStyle
				Fnd_Out_LayoutSaveBuiltIn  // rowStyle
				Fnd_Out_LayoutPublish  // rowStyle
				Fnd_Out_RowRuleAdd  // Row Styles editor: adds a rule from an EDIT FORMULA condition, or changes one's condition (optional position) (FND-79 stage 2)
				Fnd_Out_RowRulePanel  // Row Styles section of the palette's advanced panel; one-column list, own-table prefix removed, per-row meta; "edit"
				Fnd_Out_ViewOptionsRedraw  // Reloads the Row Styles section
				// Fnd_Out Manage Layouts (FND-80)
				Fnd_Out_ManageLayouts  // Opens the Manage Layouts dialog
				Fnd_Out_ManageGather  // The dialog's rows: user, shared and per-table reset
				Fnd_Out_ManageDelete  // Deletes the ticked rows after one CONFIRM
				Fnd_Out_ManageRefresh  // Rebuilds the rows and the empty line
				Fnd_Out_ManageTick  // Command/Shift/Option-click on a tick box ticks all, a range, or one table's rows
				Fnd_Out_PalettePrompt  // Hides the palette for a dialog and holds promptOpen so activation cannot re-show it
				Fnd_Out_SharedPrefName  // Optional table number
				Fnd_Out_SharedLayoutsRead  // Optional table number
				Fnd_Out_LayoutPopupValues  // Manage Layouts… item
				Fnd_Out_ViewOptionsApply  // "manageLayouts"

			: ($ModDate_d=!2026-10-15!) & ($Developer_t="WBS") & ($agent_t="Claude Sonnet 5.5")
				// Fnd_Out View Options: publish shared layouts (FND-74)
				Fnd_Out_PublishAllowed
				Fnd_Out_SharedPrefName
				Fnd_Out_SharedLayoutsRead
				Fnd_Out_LayoutPublish
				Fnd_Out_LayoutSharedDefault
				Fnd_Out_LayoutDelete  // Shared layouts, when permitted
				Fnd_Out_LayoutList  // Fnd_Out_SharedPrefName
				Fnd_Out_OpenDialog  // Fnd_Out_SharedPrefName
				Fnd_Out_LayoutPopupValues  // Publish Layout, shared default; enabled/current flags, Delete always listed
				Fnd_Out_LayoutMenuShow  // New: Layout button menu (Create menu .. RELEASE MENU straight-line)
				Fnd_Out_ViewOptionsRedraw  // publishAllowed; Layout button title and menu items
				Fnd_Out_ViewOptionsState  // publishAllowed
				Fnd_Out_ViewOptionsApply  // publishShared, sharedDefault
				Fnd_Out_Default  // allowPublish
				Fnd_FCS_Constants  // Fnd_Out_AllowPublish
				Compiler_Fnd_MethodParameters

			: ($ModDate_d=!2026-10-15!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.1")
				// Fnd_Out View Options palette (FND-72)
				Fnd_Out_ViewOptionsFront  // Hides for a same-window record (Fnd_IO_MultiWindow(False))
				Fnd_Out_ListBoxMethod  // Restores the Output form type after a same-window record
				Fnd_Out_PopupParens
				Fnd_Out_LayoutPopupValues  // Popups: "(-" separators, ornamental parentheses, Application Layout items
				Fnd_Out_ViewOptionsRedraw
				Fnd_Out_ColumnReplayPlan
				Fnd_Out_ListWindowRegister
				Fnd_Out_PaletteShouldHide
				Fnd_Out_AllowCustomColumns
				Fnd_Out_CustomAllowed
				Fnd_Out_CustomGate
				Fnd_Test_IsRunning
				Fnd_Gen_BugAlert  // Log only during a test run
				Fnd_Out_CandidateColumns  // Custom Columns block
				Fnd_Out_ViewOptionsListBuild  // Custom Columns section
				Fnd_Out_ViewOptionsColumnPanel  // Custom heading; formula controls hidden when off
				Fnd_Out_ViewOptionsApply  // Custom gate; customTextSize prompt
				Fnd_Out_Default  // allowCustom
				Fnd_Out_DevConfigLoad  // allowCustomColumns
				Fnd_Out_ApplyDefaults  // allowCustom
				Fnd_Out_Init  // allowCustom
				Fnd_Out_ViewOptionsState  // allowCustom
				Fnd_FCS_Constants  // Fnd_Out_AllowCustom
				Compiler_Fnd_MethodParameters
				Test_Fnd_Out

			: ($ModDate_d=!2026-10-14!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.1")
				// Fnd_Out View Options palette (FND-72)
				Fnd_Out_Default
				Fnd_Out_ApplyDefaults
				Fnd_Out_AppearanceMerge
				Fnd_Out_PaletteIsOpen
				// Fnd_Out_ConfigureList  // Retired, _DeleteMe
				Fnd_Out_Init  // Storage.Fnd.Out.defaults
				Fnd_Out_OpenDialog  // Applies the defaults
				Fnd_Out_CandidateColumns  // Relation depth default
				Fnd_Out_DevConfigLoad  // appearance
				Fnd_Out_ViewOptionsApply  // resetAppearance; prompts run here
				Fnd_Out_ViewOptionsFront
				Fnd_Menu_ViewOptions
				Fnd_Out_ViewOptionsProcess  // Saved position
				Fnd_Out_FormulaToOrda  // Command wrapper
				Fnd_Pref_GetObject  // Null default reads only
				Fnd_Pref_LoadLocalPrefs  // Valueless object entry
				Fnd_FCS_Constants  // Fnd_Out_FontName to Fnd_Out_MaxColumns
				Compiler_Fnd_MethodParameters
				Test_Fnd_Out

			: ($ModDate_d=!2026-10-13!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.1")
				// Fnd_Out View Options palette (FND-72)
				Fnd_Out_FormulaAction
				Fnd_Out_ViewOptionsListBuild  // Two levels
				Fnd_Out_ViewOptionsColumnPanel  // Selection guard; formula box
				Fnd_Out_ViewOptionsApply  // formulaBox, editFormula
				Test_Fnd_Out

				//MARK: 09 September
				
			: ($ModDate_d=!2026-09-26!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.1")
				// FND-72: View Options palette - formula shown and editable, Appearance Reset, Grid variant retired

				// Modified
				Fnd_Out_CandidateColumns  // a user formula's source
				Fnd_Out_ViewOptionsApply  // "changeFormula", "resetVisualDefault"; "editFormula" opens on an existing formula
				Fnd_Out_ViewOptionsColumnPanel  // shows the column's formula
				Fnd_Out_ViewOptionsRedraw  // grid/JSON subform paths removed
				Test_Fnd_Out  // GridPlan/GridJson sections dropped

				// Retired (_DeleteMe:=True)
				// Fnd_Out_ViewOptionsGridBuild, Fnd_Out_ViewOptionsGridClick, Fnd_Out_ViewOptionsGridJson, Fnd_Out_ViewOptionsGridPlan - their forms were deleted 2026-09-19

			: ($ModDate_d=!2026-09-20!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.1")
				// FND-72: View Options palette

				// New method
				Fnd_Out_ApplyColumnOverrides
				Fnd_Out_FillLastColumn
				Fnd_Out_FormulaToOrda
				Fnd_Out_FormulaType
				Fnd_Out_PrefFile
				Fnd_Out_PrefRead
				Fnd_Out_PrefWrite
				Fnd_Out_StyleColumn
				Fnd_Out_ViewOptionsColumnPanel

				// Modified
				Fnd_Menu_ViewOptions
				Fnd_Out_CandidateColumns
				Fnd_Out_FormMethod
				Fnd_Out_InsertColumn
				Fnd_Out_LayoutApply
				Fnd_Out_LayoutSaveAs
				Fnd_Out_LayoutSaveBuiltIn
				Fnd_Out_ListBoxMethod
				Fnd_Out_OpenDialog
				Fnd_Out_ViewOptionsApply
				Fnd_Out_ViewOptionsListBuild
				Fnd_Out_ViewOptionsLoad
				Fnd_Out_ViewOptionsRedraw
				Fnd_Out_ViewOptionsSave
				Fnd_Out_ViewOptionsState
				Fnd_Out_ViewOptionsToListBox
				Fnd_Out_ViewOptionsWithDefaults
				Test_Fnd_Out

			: ($ModDate_d=!2026-09-19!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.1")
				// FND-72: View Options palette

				// New method
				Fnd_Out_MaxRelationDepth

				// Modified
				Fnd_Out_CandidateColumns
				Fnd_Out_FormMethod
				Fnd_Out_ViewOptionsListBuild

			: ($ModDate_d=!2026-09-15!) & ($Developer_t="WBS") & ($agent_t="Claude Fable 5.1")
				// FND-69: Fnd_Out defects

				// New method
				Fnd_Out_ColumnObjectName  // Shared derivation so the On Load column build and the (0-On Load) width pass agree on a dotted fo_field's object name

				// Modified
				Fnd_Rec_DeleteUserSet  // Form.listData now written back on the clean delete path, not only the locked-records one
				Fnd_Out_AddField  // fo_visible and fo_maxWidth honoured when supplied; a "Formula:" fo_field normalised to "Formula: "+trimmed remainder
				Fnd_Out_FormMethod  // Column name derivation shared with the width pass; row height honours Fnd.out.columnRowHeight; a path column only gets "This." prefixed when it doesn't already carry it
				Fnd_Out_fieldType  // A "Formula:" path, a method()-shaped path, or anything that fails to resolve gives Is text, not Null.fieldType (0)
				// Fnd_Out_ConfigureList  // Documented the row height parameter as a line count
				Fnd_Out_PickOutputColumns  // Dropped an unused local
				Fnd_Out_ListBoxMethod  // FND-67 comment only, no behaviour change
				Compiler_Fnd_Out  // Removed a stray trailing "*/" with no matching opener
				Test_Fnd_Out  // Assertions updated to the new behaviour; FND-69 tags dropped; coverage added for Fnd_Out_ColumnObjectName

				// Retired
				// Fnd_Out_SetupToolbar - no live callers; called the nonexistent Fnd_Out_DeleteUserSet; Fnd_IO_SetupToolbar is the live method
				// Fnd_Out_ORDARelatedField - no live callers found

				// FND-68: View Options for Fnd_Out, native

				// New method
				Fnd_Out_CandidateColumns  // Candidate columns from ds[table].getInfo().attributes: direct storage attributes plus one level of related-entity storage attributes; PK excluded
				Fnd_Out_ApplyViewOptions  // Headless write-back: toggles fo_visible on existing columns, AddFields a newly-checked one, never invents a Formula: column
				Fnd_Out_InsertColumn  // Per-column listbox insert/configure, factored out of Fnd_Out_FormMethod's On Load loop for reuse
				Fnd_Out_ViewOptionsToListBox  // Host-only: applies the picker's choice to the live listbox and Form.listBoxConfiguration.visibleColumns
				Fnd_Out_RestoreVisibleColumns  // Reproduces a saved visibleColumns set on a fresh process, before the listbox is built

				// Modified
				Fnd_Menu_ViewOptions  // Implemented, replacing the "Still coming" placeholder
				Fnd_Out_OpenDialog  // Restores a saved View Options choice before the listbox is built
				// Form: Fnd_Out_ViewOptions  // Redesigned: a checkbox picker listbox, replacing the Finder/iTunes mockup

				// Retired
				// Fnd_Out_ChoosePotentialColumns - marked _DeleteMe:=True. 2023, array-based, never walked relations, never published Fnd.out.potentialColumns anywhere. Superseded by Fnd_Out_CandidateColumns.

			: ($ModDate_d=!2026-09-13!) & ($Developer_t="WBS") & ($agent_t="Codex")
				Fnd_Log_CreateTable  // Preserve developer clipboard result diagnostic
				Fnd_Log_Init  // Request host context for the default Logs folder
				Fnd_Log_RecordProblem
				Fnd_Log_WriteRecord
				Fnd_Log_Shutdown
				Fnd_Log_Acknowledge
				Test_Fnd_Log  // Verify batch triggers before close cleanup (FND-26)
				
			: ($ModDate_d=!2026-09-12!) & ($Developer_t="WBS") & ($agent_t="Codex")
				Fnd_Shell_Documentation  // Current Foundation 6 API reference
				// Expanded logging engine (FND-26)
				Compiler_Fnd_MethodParameters
				Fnd_FCS_Constants
				Fnd_Log_Acknowledge
				Fnd_Log_AddEntry
				Fnd_Log_BufferEntry
				Fnd_Log_CloseLog
				// Fnd_Log_CloseLog2
				Fnd_Log_Config
				Fnd_Log_Control
				Fnd_Log_CreateTable
				Fnd_Log_DeclareLog
				Fnd_Log_DeclareServer
				Fnd_Log_DispatchEntry
				Fnd_Log_Entry
				Fnd_Log_FileError
				Fnd_Log_FileName
				Fnd_Log_Flush
				Fnd_Log_FlushBuffers
				Fnd_Log_Init
				Fnd_Log_Label
				Fnd_Log_OverrideLevel
				Fnd_Log_Path
				Fnd_Log_QueueEntry
				Fnd_Log_RecordError
				Fnd_Log_RecordFailure
				Fnd_Log_RecordProblem
				Fnd_Log_ServerControl
				Fnd_Log_ServerEntry
				Fnd_Log_Settings
				Fnd_Log_Shutdown
				Fnd_Log_StopLogWriter
				Fnd_Log_This
				Fnd_Log_Timer
				Fnd_Log_UseLog
				Fnd_Log_WorkerControl
				Fnd_Log_WorkerFor
				Fnd_Log_WriteBuffer
				Fnd_Log_WriteRecord
				Fnd_Shell_Quitter
				Test_Fnd_Log
				Fnd_Log_TestAssert  // then named Test_Fnd_Log_Assert
				// Classes/log and Classes/text: logging access and trim wrapper
				
				// New method
				Fnd_Log_Extension  // Run-wide preferred extension (FND-57)
				Fnd_Log_ResolveFileName  // Preserve overrides and supply missing extensions
				// _____exampleTrim  // Retired 2026-09-13; developer removed reference example
				Fnd_Text_Trim  // Native whitespace-set wrapper over Fnd_Text_StripSpaces (FND-56)
				
				// Modified
				Fnd_Log_Init  // Initialize extension preference (FND-57)
				Fnd_Log_DeclareLog  // Apply preference to named logs
				Fnd_Log_FileName  // Apply preference to process filenames
				Fnd_Log_This  // Repair rollover (FND-21); apply preferred extension (FND-57)
				Fnd_Log_StopLogWriter  // Dispatch the terminal worker call (FND-22)
				Fnd_Log_UseLog  // Initialize and select default for empty labels (FND-23)
				// Fnd_FCS_ListToTextFile  // Use the UTF-8 charset name when writing text (FND-55)
				Fnd_Obj_SaveToFile  // Same
				Fnd_Text_StripSpaces  // Marked preemptive capable for Fnd_Text_Trim
				Test_Fnd_Text  // Fnd_Text_Trim assertions
				Compiler_Fnd_MethodParameters  // Fnd_Text_Trim and log extension typing
				aaaMods  // Document retired-method convention (FND-31)
				Fnd_SVG_GetStringHeight  // Parseable documentation header (FND-19)
				Fnd_SVG_GetStringWidth  // Same
				
				
				
				//MARK: 08 August
				
			: ($ModDate_d=!2026-08-15!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5")
				
				// New method
				Fnd_Pref_Editor  // Opens the preferences editor; the module's first look at what is stored
				Fnd_Pref_EditorRows  // The stored preferences as list box rows, built without a form so they can be checked without one
				Fnd_Pref_EditorLoad  // Puts the rows on the Form object and resets what a reload invalidates
				Fnd_Pref_EditorApply  // Writes an edited row back, refusing text that no longer fits the stored type
				Fnd_Pref_EditorRemove  // Deletes the selected preference, after asking
				Fnd_Pref_EditorIsNumber  // Whether text is a number, which Num cannot answer since it reads 0 for anything unreadable
				Fnd_Pref_TypeName  // The stored type as something to read, including the -1 a window rectangle carries
				
				// New form
				//  Fnd_Pref_Editor - a collection list box over Storage.Fnd.Pref.preferences, no object methods
				
				// New test
				Test_Fnd_Tlbr  // The toolbar's button stack characterised; the drawing half needs a form and is untouched
				
			: ($ModDate_d=!2026-08-14!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5")
				// New class - Fnd_Pref
				//  pref - the module through the class store, cs.fnd.pref in a host. Delegates to the methods; getWindow is the one that changes shape, returning an object rather than writing through four pointers
				
				// Modified - Fnd_Test
				Test_Fnd_File  // The compression test waited for the zip and then asserted the source was gone, which is a race the worker lost once a longer Test_Fnd_Pref shifted the timing
				
				// Modified - Fnd_Pref, the internal mechanism
				// Compiler_Fnd_Pref  // The five parallel arrays, the user name, the Initialized flag and the six structure pointers are all gone; what is left is the legacy parser's recursion state
				Fnd_Pref_Init  // Builds Storage.Fnd.Pref; no pointer setup, and the process flag is declared before the test that guards Compiler_Fnd_Pref
				Fnd_Pref_SetValue  // Writes one shared object per preference in place of five arrays indexed in lockstep
				Fnd_Pref_GetText  // Reads the store by key rather than scanning with Find in array
				Fnd_Pref_GetBoolean  // Same
				Fnd_Pref_GetLongInt  // Same
				Fnd_Pref_GetReal  // Same
				Fnd_Pref_GetObject  // Same
				Fnd_Pref_GetWindow  // Same
				Fnd_Pref_Remove  // Same, and plain ORDA rather than the class functions each host carries its own copy of
				Fnd_Pref_SaveLocalPrefs  // Iterates the store
				Fnd_Pref_SaveServerPrefs  // Same
				Fnd_Pref_UserName  // The name is a key on the store; Fnd_Pref_Init no longer needs to know this method exists
				Fnd_Pref_LoadPrefs  // Guards on Storage.Fnd.Pref.Initialized
				Fnd_Pref_LoadLocalPrefs  // Same
				Fnd_Pref_GetSharedValue  // ORDA in place of QUERY and the field pointers
				Fnd_Pref_SaveServerPreference  // ORDA in place of CREATE RECORD, SAVE RECORD and DELETE RECORD
				Fnd_Pref_LoadServerPrefs  // ORDA in place of SELECTION TO ARRAY straight into the interprocess arrays
				Fnd_Pref_CreateTable  // The three pointers it needs are locals, from Fnd_Gen_VerifyStructureItem rather than EXECUTE FORMULA, which cannot see one
				
				// New method - Fnd_Pref
				Test_Fnd_Pref  // The Fnd_Pref module as it stands, before it is touched: the five typed accessors, the window pair, the XML helpers, the local file round trip, the shared preferences and both classes
				
				// Modified - Fnd_Pref
				Fnd_Pref_ErrorHandler  // TRACE commented out; every leaf element of the preferences file raises the 9925 it catches, so a headless run stopped in the debugger on the first one
				Fnd_Pref_GetWindow  // Split string in place of four hand written scans, and a window left of or above the main screen is restored rather than silently dropped
				Fnd_Pref_GetObject  // Stores the default it returns, as the other four getters always have
				Fnd_Pref_Init  // Right was never seeded - the line set Bottom twice
				Fnd_Pref_LoadLocalPrefs  // No longer takes and clears the semaphore its caller holds, which left the rest of Fnd_Pref_Init unprotected
				Fnd_Pref_UserName  // Holds the semaphore over its reload, which Fnd_Pref_LoadLocalPrefs used to do for it
				Fnd_Pref_SaveServerPreference  // Owner and name identify the row; the type in the query left a stale row behind whenever a preference changed type
				Fnd_Pref_SetWindow  // The two parameter form copies the window reference before GET WINDOW RECT overwrites it; three no-op self assignments removed
				
				Fnd_Pref_SetValue  // The scope may be a label - any text - which becomes the owner of a row in [Fnd_Pref] and so a namespace of the caller's own
				Fnd_Pref_GetSharedValue  // Optional owner, so one reader serves the shared scope and the labelled ones
				Fnd_Pref_GetText  // Scope widened to Variant; a label is read from its own namespace, which nothing local shadows
				Fnd_Pref_GetBoolean  // Same
				Fnd_Pref_GetLongInt  // Same
				Fnd_Pref_GetReal  // Same
				Fnd_Pref_GetObject  // Same
				Fnd_Pref_SetText  // Scope widened to Variant; a label is written through at once, as the shared scope is
				Fnd_Pref_SetBoolean  // Same
				Fnd_Pref_SetLongInt  // Same
				Fnd_Pref_SetReal  // Same
				Fnd_Pref_SetObject  // Same
				Compiler_Fnd_MethodParameters  // C_VARIANT for the ten widened scope parameters, and the owner Fnd_Pref_GetSharedValue gained
				
				// New method - Fnd_Pref
				Fnd_Pref_Remove  // The delete the module has never had at any scope; the arrays and the row both go, and a label or the shared owner deletes its row at once
				
				// New method - Fnd_Pref, the move off the property list
				Fnd_Pref_Utf8ToText  // Undoes the byte pair expansion the old writer left in every character above 127, so a converted file comes back as what was stored
				Fnd_Pref_LegacyPath  // The .plist and .xml pair, split out of Fnd_Pref_Path now that the current file is JSON
				Fnd_Pref_LoadLegacyPrefs  // The DOM half of Fnd_Pref_LoadLocalPrefs, now the conversion path rather than the normal one
				
				// Modified - Fnd_Pref, the move off the property list
				Fnd_Pref_SaveLocalPrefs  // Writes JSON through File.setText; the hand concatenated plist, its DOCTYPE, the four coordinate scans and both encoders are gone
				Fnd_Pref_LoadLocalPrefs  // Reads JSON, and falls back to the legacy file once so an installation converts itself the first time it runs
				Fnd_Pref_Path  // The preferences file is .json on both platforms
				Fnd_Pref_XmlParse  // Repairs the doubled characters on the way in, at the one point every legacy value passes through
				Fnd_Pref_Iso2Utf8  // Not called any more; kept as the reference Fnd_Pref_Utf8ToText is checked against, and retires when the legacy reader does
				Fnd_Pref_XmlEncode  // Same standing against Fnd_Pref_XmlDecode
				Fnd_FCS_Constants  // Fnd_Pref_FileFormat, the format number in the local file
				
				// Modified - class
				//  Fnd_Pref - getNamed, setNamed, removeNamed, namesFor and owners; getShared and setShared are now those with the shared name filled in
				//  Fnd_Pref.getShared - queried Owner against the scope constant 2 where setShared writes "Fnd_Pref_Shared", so it could not read what it had written. This copy only: the class is a DataClass extension each host carries, and 4vet, 4dtoday and TFT all have Fnd_Pref_SharedName in both queries. This file is the template they came from and it had drifted behind them
				//  Fnd_Pref.setShared - the same mix-up in its find query. Both now go through one _row function
				
				// New method
				Fnd_FCS_WriteClassDocumentation  // Documentation/Classes/<class>.md from the class source, since METHOD SET COMMENTS has no equivalent for classes
				Test_Fnd_Bttn  // Fnd_Bttn characterised as it stands; every branch ending in Fnd_Gen_BugAlert left alone, its bare ALERT would hang a headless run
				Fnd_Pswd_RandomBelow  // Uniform draw from Generate UUID, rejection sampled, using only the hex that is random in a v4 and a v7 alike
				Fnd_Pswd_Settings  // The stored settings with a caller's options laid over the top, as a plain copy
				Fnd_Pswd_ClassCharacters  // The character classes in use, exclusions applied, kept apart so one per class can be guaranteed
				Fnd_Pswd_Pronounceable  // Syllable passwords in the shape macOS offers; no word list involved
				Fnd_Pswd_Strength  // Entropy in bits and a 0 to 4 rating; counts the syllable form properly when told the type
				Fnd_Pswd_GeneratorRefresh  // The dialog's regeneration, driven by the Form object rather than by stored state
				Fnd_Pswd_GeneratorApply  // Writes the dialog's controls back to the settings, on OK only
				Test_Fnd_Pswd  // The Fnd_Pswd module, every method that can be driven without a form
				
				// New class
				//  pswd - the module through the class store, cs.fnd.pswd in a host
				
				// Retired - the generator dialog's eleven object methods, every one of
				//   which did the same thing; the form method now says it once
				// Fnd_Pswd_Generator.Fnd_Pswd_UppercaseCheckbox_i and its ten siblings
				
				// Modified
				Compiler_Fnd_Pswd  // The 32 interprocess variables are gone and nothing replaced them: the dialog keeps its state on the Form object, so there is nothing left to declare
				Fnd_Pswd_Init  // State moved to Storage.Fnd.Pswd; defaults now 12 to 24 with symbols on; the exclusion list spells out every character it removes
				Fnd_Pswd_GeneratePassword  // Takes an options object so generation need not touch shared state; draws from Generate UUID; guarantees one character per class; pronounceable and PIN types
				Fnd_Pswd_GetValidCharacters  // Takes an options object, calls Fnd_Pswd_Init as a shared method always should have, and excludes exactly rather than case insensitively
				Fnd_Pswd_MinLength  // Storage, and carries the maximum up rather than leaving the pair inverted
				Fnd_Pswd_MaxLength  // Storage, and carries the minimum down
				Fnd_Pswd_CustomCharacters  // Storage, and a plain read no longer writes
				Fnd_Pswd_ExcludeCharacters  // Same
				Fnd_Pswd_UseUppercase  // Storage
				Fnd_Pswd_UseLowercase  // Same
				Fnd_Pswd_UseNumbers  // Same
				Fnd_Pswd_UseSymbols  // Same
				Fnd_Pswd_BulletEntry  // Masking character from the Fnd_Pswd_BulletCharacter constant, so the Is Windows split is gone
				Fnd_Pswd_GeneratorDialog  // Hands the form a data object and reads the password back off it, so the dialog needs no variable of any scope
				Fnd_FCS_Constants  // Foundation Password group: the bullet character and the three type selectors
				Fnd_FCS_VersionCapabilities  // uuidVersion, for the parameter Generate UUID gained in 20 R10
				// Fnd_Test_VersionCapabilities  // Assertions for it
				Compiler_Fnd_MethodParameters  // Typing entries for the new methods and the widened ones; Fnd_Date_CalendarDayButton's entry dropped with the method
				
				// New method - Fnd_Date
				Test_Fnd_Date  // The Fnd_Date module, every method that can be driven without a form, plus the corpus proving the built-in conversions equal the hand written ones
				
				// New class
				//  date - the module through the class store, cs.fnd.date in a host
				
				// Retired - Fnd_Date
				//  Fnd_Date_Localize - body was "_DeleteMe:=True"; shared, and nothing called it
				//  Fnd_Date_CalendarDayButton - the calendar's day cells are handled by its form method
				//  Fnd_Date_CalendarEventHandler - closed the palette the 4D 2003 branches opened, which no supported version reaches
				//  The calendar popup's sixty-one object methods, forty-two of them the same line
				
				// Modified - Fnd_Date
				// Compiler_Fnd_Date  // Emptied. The fifty-eight interprocess variables are gone: state is Storage.Fnd.Date, Fnd.Date and the Form object
				Fnd_Date_Init  // Session guard moved to Storage.Fnd.Date.Initialized; no longer calls the empty compiler method
				Fnd_Date_Calendar  // The date travels through a form data object rather than two interprocess variables; the 4D 2003 and 2004 window branches went, none of them reachable since Application version started reading "20xx"
				Fnd_Date_CalendarSetDate  // Reads and writes the Form object; day cells addressed by name rather than through Get pointer; its four coordinate locals were never declared
				Fnd_Date_DateAndTimeToISO  // String with the ISO date format replaces six Substrings for a real date; a null date alone returns empty rather than "0000-00-00", which read back as a date in 1899
				Fnd_Date_ISOtoTime  // Reads a stamp carrying milliseconds or a zone suffix, so the module can read its own Fnd_Date_LocalTimestamp
				Fnd_Date_DateToString  // Tests the null date before the relative cases, so a null date against a null relative date is empty rather than "Today"
				Fnd_Date_YearMonthDayToDate  // Header says the roll over is the intent
				Fnd_Date_RoundTime  // Header called the option a Longint; the declaration and typing entry both say Time
				Fnd_Date_RoundTimeDown  // Access line matched to the attributes
				Fnd_Date_RoundTimeNear  // Same
				aaaMods  // Fnd_Date_CalendarDayButton commented out, or the compile fails here rather than where the method was
				
			: ($ModDate_d=!2026-08-13!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5")
				// New method
				Test_Fnd_File  // The Fnd_File module, all five methods; written against the module as it stood, then flipped where the defects were fixed
				
				// Modified
				Fnd_File_Compress  // FND-29: no folder compressed at all, the isPackage guard reading Folder() without fk platform path; archive path no longer assumes a trailing separator; object form documented and the $3 dropped from the header
				Fnd_File_DeleteEmptyFolder  // Walks 4D.Folder instead of building child paths; a trailing separator used to leave the whole tree standing, silently
				Fnd_File_DeleteFolder  // 4D.Folder.delete(fk recursive) replaces the document and folder walk
				Fnd_File_FilePathToFileName  // Reads a POSIX path as well as a platform one
				Fnd_File_FilePathToFolderName  // Same
				
			: ($ModDate_d=!2026-08-10!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5")
				// New method
				Fnd_FCS_VersionCapabilities  // What the running 4D can do: ellipsis from 20 R3, Direct typing from 20 R4
				Fnd_FCS_RequestEcho  // Answers the client's claimed version and request time in every scheduler result
				Fnd_FCS_TestRunner  // Runs Fnd_Test_ methods on request and writes the result
				Fnd_FCS_TestRunnerOnErr  // Records an error against the test rather than stopping the run
				Fnd_FCS_SchedRelaunch  // Restarts the watcher so an edit to it takes effect without the IDE
				Fnd_FCS_GetCommandNames  // Reads every command name out of the running 4D; was getCommandNames
				Fnd_FCS_CommandTableUpdate  // Teaches commands.json a version it does not know, as a table or an alias
				Fnd_Shell_CommandWrapper  // Calls a renamed command by number; command numbers are stable, names are not
				Fnd_Shell_ProcessName  // Names a process without Process info, which only exists from 20 R10
				Fnd_Gen_Trace  // Was Fnd_FCS_Trace; deployed methods call it, so it cannot sit in the Construction Set
				Fnd_Test_Assert  // Records an assertion and writes it to the Fnd_Test log
				Fnd_Test_End  // Closes a test method and writes the tally
				// Fnd_Test_VersionCapabilities  // Version decode, including the hex R number that makes 20 R10 "20A0"
				Test_Fnd_Text  // Absorbed Fnd_Test_StripSpaces; adds MD5 and Base64 equivalence against the built-ins
				// Fnd_Test_PackParameters  // The single-argument case, where an off-by-one between declaration forms shows
				Test_Fnd_Data  // The Fnd_Data module, all eleven methods
				
				// Retired
				// Fnd_Compat_LastTableNumber - folded into Fnd_Shell_CommandWrapper
				// Fnd_FCS_Trace - renamed Fnd_Gen_Trace
				// Fnd_Shell_DeveloperTools - renamed Fnd_FCS_DeveloperTools
				
				// Modified
				Fnd_FCS_DeveloperTools  // Was Fnd_Shell_DeveloperTools; both toggles now driven by version alone; Starts the compile-check watcher
				Fnd_FCS_SchedStart  // One request file dispatched by action, delay moved to the top of the loop; Reverted to the original loop; the request-swallowing it guarded against was not a real problem; Requeues a request arriving during a compile
				Fnd_FCS_ToggleDeclarationBlocks  // Sections rather than single lines, so alias lines travel with their declaration
				Fnd_FCS_ToggleTypingBlock  // Version decides, not compilation_path
				Fnd_FCS_CompilerCheck  // Writes schedulerResult.json, payload starts from Fnd_FCS_RequestEcho; Renamed success to syntaxCheckDone; it reports completion, not a clean compile; Always writes a result, echoes the request timestamp
				Fnd_FCS_WriteFailedResult  // Same; Same rename
				Fnd_Text_StripSpaces  // Leading and trailing test the whole character set at once, matching is strict
				Fnd_Log_StopLogWriter  // Typing entry said Longint while the #DECLARE said Boolean; Boolean throughout
				Fnd_Msg_Send  // Removed the PROCESS PROPERTIES call, its output was never read
				Fnd_Pref_SetWindow  // Removed the commented PROCESS PROPERTIES call and the two locals it fed
				Fnd_VS_GetTables  // Last table number now read through Fnd_Shell_CommandWrapper
				Fnd_VS_Init  // Same
				Fnd_VS_ReplaceString  // Same
				Fnd_VS_ShowTable  // Same
				Fnd_Gen_ButtonText  // Returns with return, classic section declares its own named locals
				Fnd_Msg_PackParameters  // Same
				Fnd_Loc_GetString  // Declaration sections marked, history line moved into the header
				Fnd_Loc_FixButtonWidths  // Same
				Fnd_Loc_FixLabelWidths  // Same
				Fnd_Log_AddEntry  // Same
				Fnd_Shell_OpenTableAdd  // Declaration sections marked
				Compiler_Fnd_MethodParameters  // Typing entries for the FCS tooling, Fnd_Test and Fnd_Shell_CommandWrapper; Dropped C_BOOLEAN(Fnd_Rec_NewRecord; $0), added 2014-04-07; the Boolean belongs to Fnd_Hook_Rec_New, which EXECUTE METHOD returns into a local; Wrapped in /* */ so Direct typing ignores it; toggled by METHOD GET CODE / METHOD SET CODE
				Fnd_Gen_GetString  // Fnd_FCS_Trace renamed Fnd_Gen_Trace
				Fnd_Out_FormMethod  // Same
				Fnd_Out_Init  // Same
				Fnd_Out_OpenDialog  // Same
				Fnd_Out_UpdateToolbar  // Same
				Fnd_Pref_LoadLocalPrefs  // Same
				Fnd_Pref_XmlParse  // Same
				Fnd_Rec_DeleteUserSet  // Same
				Fnd_Msg_Broadcast  // PROCESS PROPERTIES replaced by Process activity; the name and origin tests had been left unfed
				Fnd_Shell_QuitAllProcesses  // Same command, and Process info dropped because 20 LTS does not have it
				Fnd_Wnd_CloseAllWindows2  // PROCESS PROPERTIES replaced by Fnd_Shell_ProcessName, and a delay added to the wait loop
				Fnd_Log_Init  // Create Storage.Fnd.Logs; without it Fnd_Log_DeclareLog fails on any named log
				
				
				// Modified - FND-17: bodies use the named parameters rather than $1..$n, and C_XX local declarations swapped for var
				BugAlert
				CenterWindow
				ChoiceList
				Confirm2
				Constants_AddLong
				Constants_AddReal
				Constants_AddString
				Constants_NewFile
				Constants_NewGroup
				Fnd_Art_About
				Fnd_Art_SetAboutForm
				Fnd_Art_SetBestFontSize
				Fnd_Art_SetStartupDialogForm
				Fnd_Art_StartupDialog
				Fnd_Bttn_AlternativePicturePath
				Fnd_Bttn_CacheMaximumSize
				Fnd_Bttn_Cache_GarbageCollec
				Fnd_Bttn_Cache_Image_Add
				Fnd_Bttn_Cache_Image_Delete
				Fnd_Bttn_Cache_Image_Get
				Fnd_Bttn_CreateBackgrounds
				Fnd_Bttn_CreateButton
				Fnd_Bttn_GetIcon
				Fnd_Bttn_GetPicture
				Fnd_Bttn_GetPictureName
				Fnd_Bttn_GetPictureWidth
				Fnd_Bttn_GetSizedIconName
				Fnd_Bttn_Init
				Fnd_Bttn_LibraryToResource
				Fnd_Bttn_MakeBackground
				Fnd_Bttn_MakeButton
				Fnd_Bttn_MakeCrntBackground
				Fnd_Bttn_MakeIconPicture
				Fnd_Bttn_MakeMenuIndicatorPic
				Fnd_Bttn_MakeTextPicture
				Fnd_Bttn_Platform
				Fnd_Bttn_SetBackgroundPict
				Fnd_Bttn_SetTextProperties
				Fnd_Bttn_SetVariables
				Fnd_Bttn_Style
				Fnd_Bttn_TextToPict
				Fnd_Cmpt_GetBooleanValue
				Fnd_Cmpt_GetLongintValue
				Fnd_Cmpt_SetBooleanValue
				Fnd_Cmpt_SetLongintValue
				Fnd_Data_EmailAddressError
				Fnd_Data_FormatBypassKey
				Fnd_Data_FormatError
				Fnd_Data_FormatPhone
				Fnd_Data_FormatPostalCode
				Fnd_Data_FormatText
				Fnd_Data_FormatWebURL
				Fnd_Data_Init
				Fnd_Data_ParseName
				Fnd_Date_Calendar
				Fnd_Date_CalendarSetDate
				Fnd_Date_DateAndTimeToISO
				Fnd_Date_DateToString
				Fnd_Date_EndOfMonth
				Fnd_Date_EntryFilter
				Fnd_Date_ISOtoDate
				Fnd_Date_ISOtoTime
				Fnd_Date_LocalTimestamp
				Fnd_Date_MonthName
				Fnd_Date_RoundTime
				Fnd_Date_RoundTimeDown
				Fnd_Date_RoundTimeNear
				Fnd_Date_StringToDate
				Fnd_Date_SystemDateFormat
				Fnd_Date_YearMonthDayToDate
				Fnd_Dict_DataType
				Fnd_Dict_GetArray
				Fnd_Dict_GetDate
				Fnd_Dict_GetPointer
				Fnd_Dict_GetReal
				Fnd_Dict_GetText
				Fnd_Dict_GetValue
				Fnd_Dict_HasKey
				Fnd_Dict_ID
				Fnd_Dict_Load
				Fnd_Dict_New
				Fnd_Dict_Release
				Fnd_Dict_Remove
				Fnd_Dict_Save
				Fnd_Dict_SetArray
				Fnd_Dict_SetDate
				Fnd_Dict_SetPointer
				Fnd_Dict_SetReal
				Fnd_Dict_SetValue
				Fnd_Dlg_Alert
				Fnd_Dlg_Confirm
				Fnd_Dlg_CustomIcon
				Fnd_Dlg_Display
				Fnd_Dlg_FormAlert
				Fnd_Dlg_GetRequest
				Fnd_Dlg_Init
				Fnd_Dlg_Localize
				Fnd_Dlg_MessageCanceled
				Fnd_Dlg_MessageOpen
				Fnd_Dlg_MessageUpdate
				Fnd_Dlg_PasswordEntry
				Fnd_Dlg_Request
				Fnd_Dlg_SetButtons
				Fnd_Dlg_SetCancelable
				Fnd_Dlg_SetIcon
				Fnd_Dlg_SetProgress
				Fnd_Dlg_SetRequest
				Fnd_Dlg_SetText
				Fnd_Ext_TextLines
				Fnd_FCS_BuildComponent
				Fnd_FCS_CompilationPath
				Fnd_FCS_ConfirmListExists
				//  Fnd_FCS_InferReturnName
				// Fnd_FCS_ListToTextFile
				Fnd_FCS_ParseParameterLine
				// Fnd_FCS_TrnsListToJSON
				Fnd_File_Compress
				Fnd_File_DeleteEmptyFolder
				Fnd_File_DeleteFolder
				Fnd_File_FilePathToFileName
				Fnd_File_FilePathToFolderName
				Fnd_Find_AddCustom
				Fnd_Find_AddField
				Fnd_Find_AddItem
				Fnd_Find_AddMultiField
				Fnd_Find_AddSeparator
				Fnd_Find_AddSubfield
				Fnd_Find_AddTable
				Fnd_Find_BestPopupSize
				Fnd_Find_Display
				Fnd_Find_Engine
				Fnd_Find_Engine2
				Fnd_Find_Engine3
				//Fnd_Find_GetDistinctAttributes  // Moved to the Project Trash 2026-11-01
				//Fnd_Find_GetDistinctAttributes2  // Moved to the Project Trash 2026-11-01
				//Fnd_Find_GetDistinctAttributes3  // Moved to the Project Trash 2026-11-01
				Fnd_Find_GetExtraWidth
				Fnd_Find_Localize
				Fnd_Find_Now
				Fnd_Find_PrefsGet
				Fnd_Find_SetEditorButton
				Fnd_Find_SizeArrayObject
				Fnd_Find_UpdateOperators
				Fnd_FontDiscovery
				Fnd_Gen_CenterWindow
				Fnd_Gen_ComponentData
				Fnd_Gen_ComponentInfo
				Fnd_Gen_CurrentFormType
				Fnd_Gen_CurrentTable
				Fnd_Gen_FieldIsVisible
				Fnd_Gen_FileName
				Fnd_Gen_GetArrayWidth
				Fnd_Gen_GetDatabaseInfo
				Fnd_Gen_Init
				Fnd_Gen_IsRunning
				Fnd_Gen_LaunchAsNewProcess
				Fnd_Gen_Localize
				Fnd_Gen_MenuBar
				Fnd_Gen_Platform
				Fnd_Gen_PlugInAvailable
				Fnd_Gen_PositionR
				//  Fnd_Gen_ProcessName - retired 2026-08-22; the Process info branch was gated at 20 R7 and that command arrives at 20 R10, and the PROCESS PROPERTIES branch borrowed the window rectangle variables as output parameters
				Fnd_Gen_QuitNow
				Fnd_Gen_Quitting
				//  Fnd_Gen_Reg_BuyNowButtonMethod - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				//  Fnd_Gen_Reg_DemoDialog - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				//  Fnd_Gen_Reg_GetActivationCode - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				//  Fnd_Gen_Reg_GetUserName - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				//  Fnd_Gen_Reg_GetValueForElement - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				//  Fnd_Gen_Reg_LicenseFilePath - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				//  Fnd_Gen_Reg_SaveRegInfo - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				//  Fnd_Gen_Reg_Validate - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				//  Fnd_Gen_RemoveActivationCode - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				Fnd_Gen_RequiredHookMethod
				Fnd_Gen_RequiredHostMethod
				Fnd_Gen_Reset
				Fnd_Gen_RunningInHost
				Fnd_Gen_SetDatabaseInfo
				Fnd_Gen_SetLocalizationStrings
				Fnd_Gen_TableIsVisible
				Fnd_Gen_TableOf
				Fnd_Gen_ToolbarDisplayed
				Fnd_Gen_VerifyStructureItem
				Fnd_Gen_WaitToContinue
				Fnd_IO_AddMultipleRecords
				Fnd_IO_DisplayNavButtons
				Fnd_IO_DisplayRecord
				Fnd_IO_DisplayRecord2
				Fnd_IO_DisplayRecord3
				Fnd_IO_DisplayTable
				Fnd_IO_DisplayTable2
				Fnd_IO_GetWindowTitle
				Fnd_IO_InputDrawButtons
				Fnd_IO_InputFormClose
				Fnd_IO_InputFormMethod
				Fnd_IO_InputFormName
				Fnd_IO_InputFormObjectMethod
				Fnd_IO_InputFormResize
				Fnd_IO_Localize
				Fnd_IO_MultiWindow
				Fnd_IO_OutputFormMethod
				Fnd_IO_OutputFormName
				Fnd_IO_RecordEdited
				Fnd_IO_ToolbarIconGroup
				Fnd_IO_UpdateToolbar
				Fnd_List_AddButton
				Fnd_List_AddItem
				Fnd_List_ChoiceList
				Fnd_List_CommandDialog
				Fnd_List_CreateTable
				Fnd_List_DoesListExist
				Fnd_List_EditOne
				Fnd_List_EditOne2
				Fnd_List_Editor
				Fnd_List_ListToRecord
				Fnd_List_Localize
				Fnd_List_OnExit
				Fnd_List_OnStartup
				Fnd_List_RecordLoaded
				Fnd_List_SaveListItems
				Fnd_List_TypeAhead
				Fnd_List_UpdateItemsList
				Fnd_List_UpdateStructureLists
				Fnd_List_UseTypeAhead
				Fnd_List_XML_FilePath
				Fnd_List_XML_GetDateTime
				Fnd_List_XML_SetDateTime
				Fnd_Loc_DuplicateList
				Fnd_Loc_Editor
				Fnd_Loc_Editor_ArrayToList
				Fnd_Loc_Editor_ClickOnModsList
				Fnd_Loc_Editor_EditorClosed
				Fnd_Loc_Editor_Export
				Fnd_Loc_Editor_Import
				Fnd_Loc_Editor_LoadModules
				Fnd_Loc_Editor_SaveList
				Fnd_Loc_Init
				Fnd_Loc_LanguageCode
				Fnd_Loc_LoadStringList
				Fnd_Loc_LoadTranslation
				Fnd_Loc_SetLocalizationStrings
				Fnd_Log_CloseLog
				// Fnd_Log_CloseLog2
				Fnd_Log_DeclareLog
				Fnd_Log_Enable
				Fnd_Log_FileName
				Fnd_Log_FormEventAsText
				Fnd_Log_MaximumSize
				Fnd_Log_Path
				Fnd_Log_This
				Fnd_Log_UseLog
				Fnd_Menu_BuildMenuBar
				Fnd_Menu_DisableAll
				Fnd_Menu_DisableAllMenuItems
				Fnd_Menu_EnableAllMenuItems
				Fnd_Menu_EnableDisableItems
				Fnd_Menu_Localize
				Fnd_Menu_MenuBar
				Fnd_Menu_MenuBarName
				Fnd_Menu_QueryEditor
				Fnd_Menu_SetMenuItem
				Fnd_Menu_SortOrderEditor
				Fnd_Menu_UpdateResources
				Fnd_Menu_WindowItem
				Fnd_Menu_Window_Add
				Fnd_Menu_Window_Remove
				Fnd_Menu_Window_Update
				Fnd_Msg_BackgroundProcess
				// Fnd_Msg_BlobToPicture
				Fnd_Msg_Get
				Fnd_Msg_GetParameter
				Fnd_Msg_QuitBackgroundProcess
				Fnd_Nav_Add
				Fnd_Nav_AddButtonMethod
				Fnd_Nav_AddButtonTable
				Fnd_Nav_AutoConfigure
				Fnd_Nav_Delete
				Fnd_Nav_Display
				Fnd_Nav_UpdateColors
				Fnd_Nav_WindowHeight
				Fnd_Nav_WindowWidth
				Fnd_Obj_LoadFromFile
				Fnd_Obj_SaveToFile
				Fnd_Out_Active
				Fnd_Out_AddField
				Fnd_Out_AddToSelection
				// Fnd_Out_ConfigureList
				// Fnd_Out_ORDARelatedField
				Fnd_Out_fieldName
				Fnd_Out_fieldType
				Fnd_Out_getPrimaryKey
				Fnd_Pref_CreateTable
				Fnd_Pref_Display
				Fnd_Pref_ErrorHandler
				Fnd_Pref_GetBoolean
				Fnd_Pref_GetLongInt
				Fnd_Pref_GetObject
				Fnd_Pref_GetProcessWindowRef
				Fnd_Pref_GetReal
				Fnd_Pref_GetSharedValue
				Fnd_Pref_GetText
				Fnd_Pref_GetWindow
				Fnd_Pref_Iso2Utf8
				Fnd_Pref_Localize
				Fnd_Pref_SaveLocalPrefs
				Fnd_Pref_SavePrefs
				Fnd_Pref_SaveServerPreference
				Fnd_Pref_SaveServerPrefs
				Fnd_Pref_SetBoolean
				Fnd_Pref_SetLongInt
				Fnd_Pref_SetObject
				Fnd_Pref_SetReal
				Fnd_Pref_SetText
				Fnd_Pref_SetValue
				Fnd_Pref_UserName
				Fnd_Pref_XmlDecode
				Fnd_Pref_XmlEncode
				Fnd_Pswd_BulletEntry
				Fnd_Pswd_CustomCharacters
				Fnd_Pswd_ExcludeCharacters
				Fnd_Pswd_GeneratePassword
				Fnd_Pswd_GeneratorDialog
				Fnd_Pswd_GetValidCharacters
				Fnd_Pswd_Localize
				Fnd_Pswd_MaxLength
				Fnd_Pswd_MinLength
				Fnd_Pswd_UseLowercase
				Fnd_Pswd_UseNumbers
				Fnd_Pswd_UseSymbols
				Fnd_Pswd_UseUppercase
				Fnd_Rec_AddItem
				Fnd_Rec_AddTable
				Fnd_Rec_AddToSelection
				Fnd_Rec_BestPopupSize
				Fnd_Rec_GetExtraWidth
				Fnd_Rec_Localize
				Fnd_Rec_Modify
				Fnd_Rec_NewRecord
				Fnd_Rec_ShowAll
				Fnd_Rec_SizeArrayObject
				Fnd_RegG_Format
				Fnd_RegG_GenerateUnlockCode
				Fnd_Reg_BuyNowURL
				Fnd_Reg_DemoDays
				Fnd_Reg_DemoDialog
				Fnd_Reg_DemoDialogFormMethod
				Fnd_Reg_DemoMessage
				Fnd_Reg_FeatureName
				Fnd_Reg_Format
				Fnd_Reg_GetDemoDaysRemaining
				Fnd_Reg_GetExpirationDate
				Fnd_Reg_GetLicenseInfo
				Fnd_Reg_GetUnlockCode
				Fnd_Reg_GetUserName
				Fnd_Reg_LoadRegistrationRecord
				Fnd_Reg_Localize
				Fnd_Reg_Register
				Fnd_Reg_RegistrationDialog
				Fnd_Reg_RegistrationState
				Fnd_Reg_Reset
				Fnd_Reg_SaveRecord
				Fnd_Reg_SaveRegistrationInfo
				Fnd_Reg_SetHostVars
				Fnd_Reg_SetSecretKey
				Fnd_Reg_StartDemoPeriod
				Fnd_Reg_ValidateUnlockCode
				Fnd_Reg_VerifyRecord
				Fnd_Reltd_GetManyKeys
				Fnd_Reltd_GetOneKeys
				Fnd_Reltd_Info
				Fnd_Reltd_SetName
				Fnd_SVG_GetStringHeight
				Fnd_SVG_GetStringWidth
				Fnd_Shell_DoesMethodExist
				Fnd_Shell_ExcludeFromQuit
				Fnd_Shell_GetFndObject
				Fnd_Shell_IsRunning
				Fnd_Shell_Localize
				Fnd_Shell_MenuBar
				Fnd_Shell_OnExit
				Fnd_Shell_OpenTableDialog
				Fnd_Shell_Quitter
				Fnd_Shell_SelectTable
				Fnd_Shell_WriteComments
				Fnd_Sort_AddField
				Fnd_Sort_AddItem
				Fnd_Sort_AddSeparator
				Fnd_Sort_AddTable
				Fnd_Sort_Direction
				Fnd_Sort_Display
				Fnd_Sort_Localize
				Fnd_Sort_PrefsGet
				Fnd_Sort_PrefsPut
				Fnd_Sort_SelectedField
				Fnd_SqNo_CreateTable
				Fnd_SqNo_EditGroup
				Fnd_SqNo_Editor
				Fnd_SqNo_Enable
				Fnd_SqNo_Fix
				Fnd_SqNo_Get
				Fnd_SqNo_GetMany
				Fnd_SqNo_GetMany2
				Fnd_SqNo_IDFieldPtr
				Fnd_SqNo_IsInDesignGroup
				Fnd_SqNo_LoadGroupRecord
				Fnd_SqNo_Localize
				Fnd_SqNo_Put
				Fnd_SqNo_Put2
				Fnd_SqNo_Set
				Fnd_SqNo_SetRecordID
				Fnd_SqNo_TableName
				Fnd_SqNo_TableSeqNoName
				Fnd_Tbl_Info
				Fnd_Tbl_UserCanAccess
				Fnd_Text_Base64ToText
				Fnd_Text_Capitalize
				Fnd_Text_DecodeBase64Blob
				Fnd_Text_EncodeBase64Blob
				Fnd_Text_EqualStrings
				Fnd_Text_FormatNumber
				Fnd_Text_Info
				Fnd_Text_Init
				Fnd_Text_PadSpaces
				Fnd_Text_TextToBase64
				Fnd_Text_TextToMD5
				Fnd_Text_Wrap
				Fnd_Tlbr_Button_Add
				Fnd_Tlbr_Button_Enabled
				Fnd_Tlbr_Button_Icon
				Fnd_Tlbr_Button_Insert
				Fnd_Tlbr_Button_Label
				Fnd_Tlbr_Button_Menu
				Fnd_Tlbr_Button_Method
				Fnd_Tlbr_Button_Name
				Fnd_Tlbr_Button_OnClicked
				Fnd_Tlbr_Button_OnShortcut
				Fnd_Tlbr_Button_Position
				Fnd_Tlbr_Button_Remove
				Fnd_Tlbr_Button_Shortcut
				Fnd_Tlbr_Clear
				Fnd_Tlbr_CurrentButton
				Fnd_Tlbr_Divider_Add
				Fnd_Tlbr_Divider_GetPicture
				Fnd_Tlbr_FormMethod
				Fnd_Tlbr_Info
				Fnd_Tlbr_Init
				Fnd_Tlbr_Object_Draw
				Fnd_Tlbr_Object_GetNumber
				Fnd_Tlbr_Platform
				Fnd_Tlbr_SetHostVars
				Fnd_Tlbr_ShortcutKeyName_Get
				Fnd_Tlbr_StatusMessage
				Fnd_Tlbr_Style
				Fnd_Tlbr_UpdateBackground
				Fnd_Tlbr_UpdateButtons
				Fnd_VS_AddTable
				Fnd_VS_CreateNameLists
				Fnd_VS_FieldName
				Fnd_VS_GetFields
				Fnd_VS_Info
				Fnd_VS_SetFieldTitle
				Fnd_VS_SetFieldTitles
				Fnd_VS_SetTableTitle
				Fnd_VS_SetTableTitles
				Fnd_VS_TableName
				Fnd_VS_UseNameLists
				Fnd_VS_WasSubtable
				Fnd_Wnd_CloseAllWindows
				Fnd_Wnd_CloseBox
				Fnd_Wnd_GetProcessWindowRef
				Fnd_Wnd_Info
				Fnd_Wnd_MoveOnScreen
				Fnd_Wnd_OpenFormWindow
				Fnd_Wnd_OpenWindow
				Fnd_Wnd_Position
				Fnd_Wnd_SavePosition
				Fnd_Wnd_SendCloseRequests
				Fnd_Wnd_Title
				Fnd_Wnd_Type
				Fnd_Wnd_UseSavedPosition
				Message2
				OutputSort
				PrefsGet
				PrefsPut
				ProgOpen
				ProgUpdate
				Request2
				SelfStart
				YesNoCancel
				
				// Modified - FND-17: C_XX locals swapped for var in the form and object methods
				// 37 files under Forms; each C_XX line was one 21 R4 warning, 223 down to 157
				
				// Modified - the three deprecated symbols 21 R4 reports
				Fnd_Reg_DemoDialogFormMethod  // _O_OBJECT SET COLOR replaced by OBJECT SET RGB COLORS, red on white
				Fnd_Shell_Quitter  // Dropped the obsolete _o_4D Interpreted desktop from the Application type test
				
				// Modified - "// Access Type:" corrected to "// Access:" in 207 method headers
				// The generator anchors on "// Access:" alone, so every one of them was losing
				//   its Attributes line. Docs carrying one go from 519 to 722.
				
				// Modified - an Access line added to 40 more headers that had none
				// Above Parameters, not below Returns: the generator folds anything after the
				//   Returns block into the tooltip. Docs carrying attributes now 762 of 796.
				
				// Modified
				Fnd_Log_AddEntry  // Falls back to the default log when none is selected; a host cannot select one, so entries were going nowhere
			: ($ModDate_d=!2026-08-09!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5")
				// Modified
				
				// New method
				Fnd_FCS_ToggleDeclarationBlocks  // Switches variadic methods between the ellipsis and classic declaration, per compilation_path
				//  Fnd_FCS_StripParameterTyping  // Removes $0/$n from local C_XX lines; #DECLARE now declares them
				
				// Modified
				//  Fnd_FCS_GenerateDeclarations  // Calls the above; without it 399 of 412 methods get a redefinition error
				
				
				// Modified - parameters swapped to #DECLARE by Fnd_FCS_GenerateDeclarations
				Fnd_Bttn_ColorToString
				Fnd_Bttn_Info
				Fnd_Cmpt_Info
				Fnd_Data_FormatBypass
				Fnd_Data_Info
				// Fnd_Date_CalendarDayButton - retired 2026-08-14, the calendar's day cells are handled by its form method
				Fnd_Date_Info
				Fnd_Dict_GetBoolean
				Fnd_Dict_GetLongint
				Fnd_Dict_GetTime
				Fnd_Dict_Info
				Fnd_Dict_IsValid
				Fnd_Dict_ItemCount
				Fnd_Dict_Key
				Fnd_Dict_Keys
				Fnd_Dict_LoadFromBlob
				Fnd_Dict_LoadFromFile
				Fnd_Dict_Name
				Fnd_Dict_Retain
				Fnd_Dict_RetainCount
				Fnd_Dict_SaveToBlob
				Fnd_Dict_SaveToFile
				Fnd_Dict_SetBoolean
				Fnd_Dict_SetLongint
				Fnd_Dict_SetText
				Fnd_Dict_SetTime
				Fnd_Dict_Values
				Fnd_Dlg_Info
				Fnd_Dlg_Message
				Fnd_Dlg_MessageOpen2
				Fnd_Ext_TextWidth
				Fnd_Find_Info
				Fnd_Find_PrefsPut
				Fnd_Gen_Alert
				Fnd_Gen_BugAlert
				Fnd_Gen_ComponentAvailable
				Fnd_Gen_ComponentCheck
				Fnd_Gen_Info
				//  Fnd_Gen_Reg_Alert - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				//  Fnd_Gen_Reg_Register - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				Fnd_IO_Info
				Fnd_List_AddToListEditor
				Fnd_List_Info
				Fnd_Loc_ArrayToList
				Fnd_Loc_Info
				Fnd_Loc_ListToArray
				Fnd_Log_Info
				Fnd_Menu_Info
				Fnd_Msg_Info
				// Fnd_Msg_PictureToBlob
				Fnd_Nav_ButtonMethod
				Fnd_Nav_Info
				Fnd_Out_Info
				Fnd_Pref_Alert
				Fnd_Pref_Info
				Fnd_Pref_Path
				Fnd_Prnt_Alert
				Fnd_Prnt_Info
				Fnd_Pswd_Info
				Fnd_Rec_Info
				Fnd_RegG_Info
				Fnd_Reg_Alert
				// Fnd_Reg_FeatureCodeIndex
				Fnd_Reg_Info
				Fnd_Reltd_ShowSet
				Fnd_Shell_Info
				Fnd_Sort_Info
				Fnd_SqNo_Get2
				Fnd_SqNo_Info
				Fnd_Text_CapitalizeExclude
				SetMenuBar
				// _Testing
				
			: ($ModDate_d=!2026-08-08!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5")
				// New method
				Fnd_FCS_CompilationPath  // Reads compilation_path from settings, reported in the compile-check payload
				Fnd_FCS_DeleteSyntaxFile  // Removes syntaxEN.json, which is version-specific and only wanted in a build
				//  Fnd_FCS_GenerateDeclarations  // Gives every typed method its own #DECLARE, which Direct typing requires
				//  Fnd_FCS_ParseTypingEntries  // Reads the signatures out of Compiler_Fnd_MethodParameters
				//  Fnd_FCS_BuildDeclareLine  // Builds one #DECLARE line from a parsed signature
				//  Fnd_FCS_StripTypingBlock  // Removes a method's own If (False) typing block
				//  Fnd_FCS_InsertDeclareLine  // Places the #DECLARE after the header comments
				
				// Modified
				// on Startup - Calls Fnd_FCS_DeveloperTools
				// on Exit - Calls Fnd_FCS_DeveloperTools
				Fnd_Dict_LockInternalState  // Swapped to #DECLARE
				Fnd_Prnt_QuickReportEditor  // Drop the two extra booleans from the QR REPORT call, wrong since v14
				Fnd_FCS_WriteDocumentation  // Made private, so it leaves the component's published syntax file
				
			: ($ModDate_d=!2026-08-07!) & ($Developer_t="WBS") & ($agent_t="Claude Opus 5")
				
				// New methods
				Fnd_Date_LocalTimestamp  // Local ISO timestamp with milliseconds
				Fnd_FCS_CompilerCheckOnErr  // Writes a failure result if a compile dies
				Fnd_FCS_ParseParameterLine  // Extracted from Fnd_FCS_WriteDocumentation
				Fnd_FCS_WriteFailedResult  // Failure payload for compilerResults.json
				
				// Modified
				// Compiler_Fnd_Date  // Declaration for Fnd_Date_LocalTimestamp
				Compiler_Fnd_FCS  // Declarations for the new FCS methods
				Fnd_FCS_SchedStop  // Guarded against a missing Storage.sched
				Fnd_FCS_WriteDocumentation  // Rewritten with structured output
				
		End case 
		
	: (Year of($ModDate_d)=2025)
		//MARK:- 2025
		Case of 
				//MARK: 10 October
				
			: ($ModDate_d=!2025-10-02!) & ($Developer_t="WBS")
				// Fnd_Compat_LastTableNumber - retired 2026-08-10, folded into Fnd_Shell_CommandWrapper
				
		End case 
		
	: (Year of($ModDate_d)=2023)
		//MARK:- 2023
		Case of 
				
				//MARK: 08 August
				
			: ($ModDate_d=!2023-08-23!) & ($Developer_t="WBS")
				Fnd_Rec_Modify()  // Remove some leftover test code
				
				//MARK: 07 July
				
			: ($ModDate_d=!2023-07-26!) & ($Developer_t="WBS")
				Fnd_Wnd_Init  //   Placed the semaphore checking code
				Fnd_Pref_Init  //  so that it will only run
				Fnd_List_Init  //  on the module initialisation,
				Fnd_Menu_Init  //  rather than on EVERY call
				Fnd_Gen_ButtonText  // Modified so buttons can be referred to by name as well as by pointer
				// Fnd_Out_ChoosePotentialColumns  // Inital implementation
				Fnd_Wnd_OpenWindow  // Calls Fnd_Pref_GetWindow directly rather than via EXECUTE
				Fnd_Wnd_SavePosition  // Calls Fnd_Pref_SetWindow directly rather than via EXECUTE
				
				
				//MARK: 02 February
				
			: ($ModDate_d=!2023-02-28!) & ($Developer_t="WBS")
				// Conform the Comments in Fnd_Reltd methods so documentation will be written correctly
				Fnd_Tbl_Info
				Fnd_Tbl_Init
				// Compiler_Fnd_Tbl
				Fnd_Reltd_Info
				Fnd_Reltd_FindRelated  // Code that does the actual finding of related records has been moved here
				
				// Modified
				Fnd_Menu_FindRelated  // Removed code, this now calls Fnd_Reltd_FindRelated which does the work
				Fnd_IO_DisplayTable2  // Add support for alternative name to iLB 'listbox magic'
				
			: ($ModDate_d=!2023-02-11!) & ($Developer_t="JDH")
				
				// New methods
				Fnd_Reltd_GetManyKeys
				Fnd_Reltd_GetOneKeys
				Fnd_Reltd_Init
				Fnd_Reltd_SetName
				Fnd_Reltd_ShowSet
				// Compiler_Fnd_Reltd
				
				Fnd_Gen_TableIsVisible
				Fnd_Gen_TableOf
				
				Fnd_Tbl_CreateAccessArray
				Fnd_Tbl_UserCanAccess
				
				Fnd_Menu_FindRelated
				
				
				
				// Modified
				Fnd_IO_DisplayTable2  // Added support for Fnd_Reltd routines
				// Compiler_Fnd_Gen
				Fnd_Find_AddField
				Fnd_Find_AddTable
				// Fnd_Menu_LoadMenuTitles
				Fnd_Shell_OnStartup
				
		End case 
		
		
	: (Year of($ModDate_d)=2021)
		//MARK:- 2021
		
		Case of 
				//MARK: 08 August
				
			: ($ModDate_d=!2021-08-11!) & ($Developer_t="WBS")
				Fnd_Log_MaximumSize  // Correct error by forgetting to use "Use" with a shared object
				Fnd_Loc_ArrayToList  // Tweaked method comments
				Fnd_File_Compress  // Allowed for calling with extra parameters
				Fnd_FCS_WriteDocumentation  // Can now choose to not document non shared methods
				Fnd_FCS_BuildComponent  //  New method to build new component after changing version number
				Fnd_Dlg_PasswordEntry  // Tweaked method comments
				Fnd_Date_Calendar  // Tweaked method comments
				
			: ($ModDate_d=!2021-08-10!) & ($Developer_t="WBS")
				
				Fnd_FCS_WriteDocumentation  // some minor polishing of docs
				Fnd_File_Compress  // New method to zip a file
				Fnd_Gen_PositionR  // Tweaked the comments
				Fnd_Log_MaximumSize  // Set a maximum size, after this the log is rolled over
				Fnd_Log_StopLogWriter  // Closes logs in this method now and the terminates worker
				Fnd_Log_This  // Support for rolling over log files
				TimetoDie  // Removed the log file closing from this method so it can be used to kill any worker
				
				// List updated: Fnd_Gen_ComponentVersions
				
				
				If (True)  // All the info methods have been updated to to return 6.0 unless noted otherwise
					Fnd_Bttn_Info
					Fnd_Data_Info
					Fnd_Date_Info
					Fnd_Dict_Info
					Fnd_Dlg_Info
					Fnd_Find_Info
					Fnd_Gen_Info
					Fnd_IO_Info
					Fnd_Loc_Info
					Fnd_Log_Info  // 6.0.1
					Fnd_Log_Init
					Fnd_Menu_Info
					Fnd_Msg_Info
					Fnd_Nav_Info
					Fnd_Pref_Info
					Fnd_Prnt_Info
					Fnd_Pswd_Info
					Fnd_Rec_Info
					Fnd_Reg_Info
					Fnd_RegG_Info
					Fnd_Shell_Info
					Fnd_Sort_Info
					Fnd_SqNo_Info
					Fnd_Text_Info
					Fnd_Tlbr_Info
					Fnd_VS_Info
					Fnd_Wnd_Info
				End if 
				
				
				
				//MARK: 05 May
				
			: ($ModDate_d=!2021-05-23!) & ($Developer_t="WBS")
				// v19 beta release 
				Fnd_Gen_ComponentAvailable
				
				// Form: "Fnd_FontDiscovery"
				__BuildComponent
				
				aaaMods
				Compiler_DeleteThese
				// Compiler_Fnd_Shell
				Fnd_FCS_WriteDocumentation
				Fnd_Gen_Info
				Fnd_Gen_MenuBar
				Fnd_Gen_QuitNow
				//  Fnd_Gen_Reg_Alert - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				Fnd_Gen_SelectionChanged
				Fnd_Gen_SetLocalizationStrings
				Fnd_List_Editor
				Fnd_Loc_Editor
				Fnd_Loc_LanguageCode
				// Fnd_Log_SilentError
				Fnd_Log_StopLogWriter
				Fnd_Log_UseLog
				Fnd_Menu_About
				Fnd_Menu_Administration
				Fnd_Menu_Delete
				Fnd_Menu_Find
				Fnd_Menu_ModifyRecords
				Fnd_Menu_NavPalette
				Fnd_Menu_NewRecord
				Fnd_Menu_OmitSubset
				Fnd_Menu_OpenTable
				Fnd_Menu_Preferences
				Fnd_Menu_Print
				Fnd_Menu_QueryEditor
				Fnd_Menu_ShowAll
				Fnd_Menu_ShowSubset
				Fnd_Menu_Sort
				Fnd_Menu_SpecialFunctions
				Fnd_Menu_WindowItem
				Fnd_Menu_Window_Add
				Fnd_Menu_Window_Update
				Fnd_Nav_AddButtonTable
				Fnd_Nav_AutoConfigure
				Fnd_Nav_ButtonMethod
				Fnd_Nav_Display
				Fnd_Pref_Alert
				Fnd_Pref_Display
				Fnd_Prnt_Alert
				Fnd_Pswd_GeneratorDialog
				Fnd_Rec_AddItem
				Fnd_Rec_Modify
				Fnd_Rec_NewRecord
				Fnd_Reg_Alert
				Fnd_Reg_DemoDialogFormMethod
				Fnd_Reg_RegDialogFormMethod
				Fnd_Shell_Administration
				Fnd_Shell_Find
				Fnd_Shell_NavigationPalette
				Fnd_Shell_Print
				Fnd_Shell_ShowAll
				Fnd_Shell_Sort
				Fnd_Sort_AddItem
				Fnd_Sort_Display
				Fnd_Sort_PrefsGet
				Fnd_Sort_PrefsPut
				Fnd_SqNo_Editor
				Fnd_SqNo_TableName
				TimetoDie
				
				
				
			: ($ModDate_d=!2021-05-23!) & ($Developer_t="WBS")
				// Continue to remove internal calls to 
				Fnd_Gen_ComponentAvailable
				
				Fnd_Gen_Info
				Fnd_Gen_MenuBar
				Fnd_Gen_QuitNow
				//  Fnd_Gen_Reg_Alert - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				Fnd_Gen_SelectionChanged
				Fnd_Gen_SetLocalizationStrings
				
				Fnd_List_Editor
				
				Fnd_Loc_Editor
				Fnd_Loc_LanguageCode
				
				Fnd_Menu_About
				Fnd_Menu_Administration
				Fnd_Menu_Delete
				Fnd_Menu_Find
				Fnd_Menu_ModifyRecords
				Fnd_Menu_NavPalette
				Fnd_Menu_NewRecord
				Fnd_Menu_OmitSubset
				Fnd_Menu_OpenTable
				Fnd_Menu_Preferences
				Fnd_Menu_Print
				Fnd_Menu_QueryEditor
				Fnd_Menu_ShowAll
				Fnd_Menu_ShowSubset
				Fnd_Menu_Sort
				Fnd_Menu_SpecialFunctions
				Fnd_Menu_Window_Add
				Fnd_Menu_Window_Update
				Fnd_Menu_WindowItem
				
				Fnd_Nav_AddButtonTable
				Fnd_Nav_AutoConfigure
				Fnd_Nav_ButtonMethod
				Fnd_Nav_Display
				
				Fnd_Pref_Alert
				Fnd_Pref_Display
				
				Fnd_Prnt_Alert
				
				Fnd_Pswd_GeneratorDialog
				
				Fnd_Rec_AddItem
				Fnd_Rec_Modify
				Fnd_Rec_NewRecord
				
				Fnd_Reg_DemoDialogFormMethod
				Fnd_Reg_RegDialogFormMethod
				
				Fnd_Shell_Administration
				Fnd_Shell_Find
				Fnd_Shell_NavigationPalette
				Fnd_Shell_Print
				Fnd_Shell_ShowAll
				
				Fnd_Sort_AddItem
				Fnd_Sort_Display
				Fnd_Sort_PrefsGet
				Fnd_Sort_PrefsPut
				
				Fnd_SqNo_Editor
				Fnd_SqNo_TableName
				
				
				
				
				
				
				
				
			: ($ModDate_d=!2021-05-23!) & ($Developer_t="WBS")
				Fnd_Ext_TextLines  // Remove SVG calculation and swap to TEXT TO ARRAY
				
			: ($ModDate_d>=!2021-05-05!) & ($ModDate_d<!2021-05-17!) & ($Developer_t="WBS")
				
				// Continue to remove internal calls to 
				Fnd_Gen_ComponentAvailable
				
				Fnd_Find_PrefsGet
				Fnd_Find_AddItem
				Fnd_Find_Display
				Fnd_Gen_Alert
				Fnd_Gen_CenterWindow
				Fnd_Gen_FormMethod
				
				//MARK: 04 April
				
			: ($ModDate_d=!2021-04-26!) & ($Developer_t="WBS")
				Fnd_Gen_ComponentAvailable  // Revised method reverted to previous db method and introduced a "not available array"
				
			: ($ModDate_d=!2021-04-16!) & ($Developer_t="WBS")
				// Compiler_Fnd_Bttn
				
				// Made certain all Init method also call new method Fnd_init
				Fnd_Art_Init
				Fnd_Bttn_Init
				Fnd_Data_Init
				Fnd_Dict_Init
				Fnd_Dlg_Init
				Fnd_Find_Init
				Fnd_Init
				Fnd_IO_Init
				Fnd_List_Init
				Fnd_Loc_Init
				Fnd_Menu_Init
				Fnd_Msg_Init
				Fnd_Pref_Init
				Fnd_Prnt_Init
				Fnd_Pswd_Init
				Fnd_Rec_Init
				Fnd_Reg_Init
				Fnd_Shell_Init
				Fnd_Sort_Init
				Fnd_SqNo_Init
				Fnd_Text_Init
				Fnd_Tlbr_Init
				Fnd_VS_Init
				Fnd_Wnd_Init
				
				Fnd_List_DoesListExist  // Fixed a bug in this method
				
				
				Fnd_FontDiscovery  // Now called earlier in startup so had to make certain there was not a loop with Fnd_Gen_Init
				
				//  New Logging routines
				// Compiler_Fnd_Log
				Fnd_Log_AddEntry
				Fnd_Log_CloseLog
				// Fnd_Log_CloseLog2
				Fnd_Log_DeclareLog
				Fnd_Log_Enable
				Fnd_Log_FileName
				Fnd_Log_FormEventAsText
				Fnd_Log_Info
				Fnd_Log_Init
				Fnd_Log_Path
				// Fnd_Log_SilentError
				Fnd_Log_StopLogWriter
				Fnd_Log_This
				Fnd_Log_UseLog
				TimetoDie  // Breaks naming convention but it's a cool name  😀
				
				// formMethod [projectForm]/Fnd_FontDiscovery/{formMethod}
				
			: ($ModDate_d=!2021-04-14!) & ($Developer_t="WBS")
				Compiler_Fnd_List  // Method declarations adde/modified
				// Fnd_FCS_ListToTextFile  // Updated comments (no code change)
				// Fnd_FCS_TrnsListToJSON  // Updated comments (no code change)
				Fnd_Gen_Init  //  Define and store the database name and preferences folder in Storage.Fnd.Gen
				Fnd_List_DoesListExist  // New command to determine if a list is defined, useful for checking translations for example
				Fnd_List_XML_FilePath  // Change to store Fnd_List.xml in the preferences folder rather than the Resources folder
				Fnd_Log_Path  // Change to store logs in new Preferences folder
				Fnd_Pref_Path  // Change to store preferences within new Preferences folder
				// [projectForm]/Fnd_IO_InputForm/process
				
				
			: ($ModDate_d=!2021-04-13!) & ($Developer_t="WBS")
				// Compiler_Fnd_Date  // Swap to use Fnd.Date.EntryFilterValue
				Fnd_Date_EntryFilter  // Swap to use Fnd.Date.EntryFilterValue
				Fnd_Date_Init  // Swap to use Fnd.Date.EntryFilterValue
				Fnd_Date_MonthName  // Swap to use Fnd.Date.EntryFilterValue
				Fnd_Find_AddItem  // Removed Fnd_Gen_ComponentAvailable check
				Fnd_Find_PrefsPut  // Removed Fnd_Gen_ComponentAvailable check
				Fnd_List_DoesListExist  // New command to determine if a list is defined, useful for checking translations for example
				Fnd_Nav_Redraw  // Copied this code from the Form Method so it can be called via CALL FORM 
				Fnd_Shell_Sort
/*
[projectForm]/___TestForm
[projectForm]/Fnd_IO_InputForm/Form
[projectForm]/Fnd_IO_InputForm/process
[projectForm]/Fnd_IO_InputForm/Storage
[projectForm]/Fnd_IO_InputForm
[projectForm]/Fnd_Sort_Dialog/{formMethod}
*/
				
				
			: ($ModDate_d=!2021-04-05!) & ($Developer_t="WBS")
/* Started making certain  nothing is written inside the application */
				
				
				aaaMods
				// Compiler_Fnd_Log
				Fnd_Bttn_Init  // Tidied up previous day's work
				Fnd_Bttn_LibraryToResource  // This probably needs deleting
				// Fnd_FCS_ListToTextFile  // Added a woring in comments to only use in development
				Fnd_Gen_FileName  // Use Folder separator constant
				Fnd_Gen_GetDatabaseInfo  // Removed IP arrays and swapped to Storage.Fnd.Gen.propertyName
				Fnd_Gen_Init  // Added initialisation of Storage.Fnd.Gen
				Fnd_Gen_SetDatabaseInfo  // Removed IP arrays and swapped to Storage.Fnd.Gen.propertyName
				Fnd_Init  // Added initialisation of Storage.Fnd
				Fnd_Log_FileName  // Use Folder separator constant
				Fnd_Log_Init  // Removed platform considerations
				Fnd_Log_Path  // Use Folder separator constant, remove MacOS 9 support
				Fnd_Shell_Init  // Added initialisation of Storage.Fnd.Shell
				Fnd_FCS_WriteDocumentation  // Automatic Markdown creation
				
				// Later that Day:
				// Compiler_Fnd_Nav  // Removed some IP variables
				Fnd_Art_Init  // Some debugging required
				Fnd_Art_StartupDialog  // Some debugging required
				Fnd_Art_StartupDialogClose  // Some debugging required
				Fnd_Dlg_Init  // Added Font info from the Storage.font object
				
				Fnd_Loc_Editor_Export  // Use Folder separator constant
				Fnd_Loc_Editor_Import  // Use Folder separator constant
				Fnd_Nav_Add  // Removed IP variable
				Fnd_Nav_AddButtonMethod  // Removed IP variable
				Fnd_Nav_AddButtonTable  // Removed IP variable
				Fnd_Nav_Delete  // Removed IP variable
				Fnd_Nav_Display  // Removed IP variables, stored Window Reference
				Fnd_Nav_Init  // Added Storage.Fnd.Nav shared object
				Fnd_Nav_Redraw  // A new method to resize the windo
				Fnd_Nav_WindowWidth  // Now uses Storage.font data
				
/*
[projectForm]/Fnd_Dlg_OSX_Dialog  // Refined form resizing and the picture Icon
[projectForm]/Fnd_Nav_Palette  // Button type and form resizing
*/
				
			: ($ModDate_d=!2021-04-04!) & ($Developer_t="WBS")
/* Started making certain  nothing is written inside the application */
				Fnd_Bttn_Init  // Removed code to convert images
				
		End case 
		
	: (Year of($ModDate_d)=2020)
		//MARK:- 2020
		Case of 
				//MARK: 09 September
				
			: ($ModDate_d=!2020-09-22!) & ($Developer_t="WBS")
				// Created a new branch for Fnd_Loc using new translation json files instead of lists
		End case 
		
	: (Year of($ModDate_d)=2019)
		//MARK:- 2019
		Case of 
				//MARK: 11 November
				
			: ($ModDate_d=!2019-11-11!) & ($Developer_t="WBS")  //Fnd_List
				// Eliminated most button variables in Fnd_List
				// Implemented type-ahead in Choice List
				
				//MARK: 10 October
				
			: ($ModDate_d=!2019-10-30!) & ($Developer_t="WBS")
				// Removed Fnd_Gen_ComponentReport
				// Fnd_Art refactored to get rid of IP vars
				
				Fnd_Gen_Platform  // this method has been retained for use in host db but has been rewritten
				// Replaced all calls Fnd_Gen_Platform =Windows with a call to Is Windows
				// Replaced all calls Fnd_Gen_Platform #Windows with a call to Is macOS
				// Replaced all calls Fnd_Gen_Platform =10 with a call to Is macOS
				// Too many to note!!
				
				// Methods:
				Fnd_FCS_ConfirmListExists
				// Fnd_FCS_ListToTextFile
				Fnd_Obj_SaveToFile
				// Fnd_FCS_TrnsListToJSON
				Compiler_Fnd_FCS
				Fnd_Gen_SilentError
				
			: ($ModDate_d=!2019-10-26!) & ($Developer_t="WBS")
				Fnd:=New object  // Process Object system introduced
				Storage.Fnd:=New shared object  // Storage Object system introduced
				Fnd_Init
				
				Fnd_Wnd_Cancel
				
				Fnd_Art_About
				Fnd_Art_SetAboutForm
				Fnd_Art_SetStartupDialogForm
				
		End case 
		
	: (Year of($ModDate_d)=2018)
		//MARK:- 2018
		Case of 
				//MARK: 05 May
				
			: ($ModDate_d=!2018-05-18!) & ($Developer_t="WBS")
				Fnd_Gen_RequiredHookMethod  // WBS - added Walt's fix for menus being greyed out
				
				//MARK: 04 April
				
			: ($ModDate_d=!2018-04-18!) & ($Developer_t="DN")
				Fnd_Menu_BuildMenuBar  // Dave Nasralla
				
			: ($ModDate_d=!2018-04-16!) & ($Developer_t="WBS")
				Fnd_Gen_ComponentCheck  // Wayne Stewart - Removed all calls
				Fnd_Sort_Display  // Incorporated fix for text fields in v15
				
			: ($ModDate_d=!2018-04-10!) & ($Developer_t="DN")
				Fnd_IO_DisplayTable2  // Dave Nasralla
				
		End case 
		
	: (Year of($ModDate_d)=2017)
		//MARK:- 2017
		Case of 
				//MARK: 05 May
				
			: ($ModDate_d=!2017-05-30!) & ($Developer_t="WN")  // Walt - Added Dave Nasralla's fix for memory allocation errors
				// when sorting on a text field
				Fnd_Sort_Display
			: ($ModDate_d=!2017-05-02!) & ($Developer_t="WBS")  // Wayne Stewart
				// Tidied up some of my code from development of this version
		End case 
		
	: (Year of($ModDate_d)=2016)
		//MARK:- 2016
		Case of 
				//MARK: 11 November
				
			: ($ModDate_d=!2016-11-17!) & ($Developer_t="WBS")  // Mod by Wayne Stewart, 2016-11-17
				//  Toolbar mods
				//    Eliminated all icons from picture library
				
				Fnd_Bttn_CacheMaximumSize
				// New method to override the default 2 MB limit
				
				Fnd_Bttn_Init
				//  Declared path to Disk Cache
				
				Fnd_Bttn_Cache_Image_Add
				//  Added code to store created buttons within the resource folder
				//  This was commented out but has been left there for potential future usage
				
				Fnd_Bttn_MakeMenuIndicatorPic
				//  This now retreives the indicators from within the resource folder
				
				// Renamed Fnd_DoesMethodExist
				Fnd_Shell_DoesMethodExist
				//  To put it into a category
				
				// Deleted
				//  Fnd_CT_Get_FontHeight
				//  Fnd_CT_Get_TextHeight
				
				//  Added
				Fnd_File_DeleteEmptyFolder
				Fnd_File_DeleteFolder
				
				// Constants
				//  Fnd_Gen_DefaultStackSize
				//  This has been set to 0 now per 4D's recommendation
				//  http://doc.4d.com/4Dv16/4D/16/New-process.301-3036322.en.html
				
				Compiler_Fnd_Tlbr2
				
				Fnd_Bttn_AlternativePicturePath
				// A new method to allow the developer to specify an alternative location
				//  for button images
				
		End case 
		
	: (Year of($ModDate_d)=2015)
		//MARK:- 2015
		Case of 
				//MARK: 12 December
				
			: ($ModDate_d=!2015-12-28!)
				
				// Modifications to Form: Fnd_Art_StartupDialog for Windows font issues
				//Fnd_Find_UpdateOperators // added check for 64-bit integer type
				
				//MARK: 10 October
				
			: ($ModDate_d=!2015-10-27!)  // Removed 4D Pack plugin
				
		End case 
		
	: (Year of($ModDate_d)=2014)
		//MARK:- 2014
		Case of 
				//MARK: 07 July
				
			: ($ModDate_d=!2014-07-17!)  // Create new method called Fnd_DoesMethodExist
				// 4D Pack no longer has AP Does method exist
				// AP Create method was deprecated, too
				// Fnd_Gen_RequiredHostMethod & Fnd_Gen_RequiredHookMethod
				
				//MARK: 04 April
				
			: ($ModDate_d=!2014-04-07!)
				// April 7, 2014:
				//C_BOOLEAN(Fnd_Rec_NewRecord ;$0) in Compiler_Fnd_Rec.
				
				//MARK: 02 February
				
			: ($ModDate_d=!2014-02-07!) & ($Developer_t="JC")  //  [1] John Craig, 02/07/2014, Changed | picture operator to COMBINE PICTURES with Superimposition method -->
				//Fnd_Bttn_MakeTextPicture
				//Fnd_Bttn_MakeMenuIndicatorPic
				//Fnd_Bttn_MakeIconPicture
				//Fnd_Bttn_MakeCrntBackground
				//Fnd_Bttn_MakeButton
				//Fnd_Bttn_MakeBackground
				//Fnd_Bttn_LibraryToResource
				// Modified: [1] John Craig, 02/07/2014, Changed | picture operator to COMBINE PICTURES with Superimposition method <--
				
				// Modified: [2] John Craig, 02/07/2014, 14:04:43 Layout "Fnd_List_ChoiceList" - Made it resizable
				// Modified: [3] Fnd_IO_InputDrawButtons John Craig, 02/07/2014, 14:09:00 Changed the button height to match standard user interface guidelines
				
		End case 
		
	: (Year of($ModDate_d)=2012)
		//MARK:- 2012
		Case of 
				//MARK: 04 April
				
			: ($ModDate_d=!2012-04-14!) & ($Developer_t="GBA")
				Fnd_Gen_SetLocalizationStrings  // Now loads the english strings when the requested list is unavailable. This became necessary after
				//   the switch to 4D's DB Localization commands
				
		End case 
		
	: (Year of($ModDate_d)=2011)
		//MARK:- 2011
		Case of 
				//MARK: 12 December
				
			: ($ModDate_d=!2011-12-17!) & ($Developer_t="VT")
				Fnd_VS_NbrValidFields  // New method
				
			: ($ModDate_d=!2011-12-14!) & ($Developer_t="VT")
				Fnd_VS_UseNameLists  // $hostTableNumber_i and added
				
			: ($ModDate_d=!2011-12-09!) & ($Developer_t="VT")
				Fnd_Gen_QuitNow
				Fnd_Loc_Editor_LoadModules
				Fnd_VS_CreateNameLists  // to use interprocess arrays instead of local arrays
				
			: ($ModDate_d=!2011-12-08!) & ($Developer_t="VT")
				Fnd_Gen_IsRunning  // New method
				Fnd_Gen_Quitting  // New method
				
				//MARK: 09 September
				
			: ($ModDate_d=!2011-09-12!) & ($Developer_t="VT")
				// Compiler_Fnd_VS
				Fnd_Loc_Editor_Export
				Fnd_VS_CreateNameLists
				
				//MARK: 06 June
				
			: ($ModDate_d=!2011-06-22!) & ($Developer_t="WN")
				Fnd_IO_InputFormClose  // added Ken Spence and Guy Algot's changes for On Close action
				Fnd_IO_InputFormMethod  // added Ken Spence and Guy Algot's changes for On Close action
				
			: ($ModDate_d=!2011-06-17!) & ($Developer_t="VT")
				// Compiler_Fnd_Loc
				Fnd_Loc_DuplicateList
				Fnd_Loc_Editor_ArrayToList
				Fnd_Loc_Editor_SaveList
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorAddModuleButton_i
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorDeleteModButton_i
				
			: ($ModDate_d=!2011-06-16!) & ($Developer_t="VT")
				//  Fnd_Gen_Reg_Startup - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				Fnd_Loc_Editor_EditorClosed
				Fnd_Loc_Init
				Fnd_Loc_LanguageCode
				
				//MARK: 05 May
				
			: ($ModDate_d=!2011-05-25!) & ($Developer_t="WBS")
				Fnd_VS_ReplaceString  // will no longer try to place an initial space in a field or table name
				
			: ($ModDate_d=!2011-05-14!) & ($Developer_t="WN")
				Fnd_Shell_Quitter  // v12.2 returns the SET MENU BAR to v11 behavior
				
			: ($ModDate_d=!2011-05-07!) & ($Developer_t="VT")
				Fnd_Gen_Reset
				
				//MARK: 03 March
				
			: ($ModDate_d=!2011-03-04!) & ($Developer_t="WN")
				Fnd_Date_Calendar  // return bOK
				
				//MARK: 02 February
				
			: ($ModDate_d=!2011-02-03!) & ($Developer_t="WN")
				Fnd_Gen_RequiredHostMethod  // added 1 method - Fnd_Host_SaveList - for proper updating of 4D Lists
				Fnd_List_UpdateStructureLists  // now calls Fnd_Host_SaveList, lists weren't updated at all
				Fnd_Shell_OnStartup  // for proper updating of 4D Lists
				
			: ($ModDate_d=!2011-02-02!) & ($Developer_t="WN")
				Fnd_IO_InputFormClose  // When user clicked close box, OK variable was set from 2 to 1 when EXECUTE METHOD ran
				//   Fnd_Hook_IO_InputFormButton, cannot rely on value in OK variable
				
				//MARK: 01 January
				
			: ($ModDate_d=!2011-01-22!) & ($Developer_t="WN")
				Fnd_Shell_Quitter  // don't call this from v12.1 or SET MENU BAR will crash
				
			: ($ModDate_d=!2011-01-21!) & ($Developer_t="WN")
				Fnd_Bttn_MakeTextPicture  // replace with Wayne's way
				
			: ($ModDate_d=!2011-01-07!) & ($Developer_t="ME")
				Fnd_IO_DisplayTable2  // to add support for PT Table View Modifed by:
				
		End case 
		
	: (Year of($ModDate_d)=2010)
		//MARK:- 2010
		Case of 
				//MARK: 12 December
				
			: ($ModDate_d=!2010-12-30!) & ($Developer_t="WN")
				Fnd_Shell_Quitter  // commented out SET MENU BAR (1;1) This command CANNOT be called from a component in v12.1 or less
				
			: ($ModDate_d=!2010-12-17!) & ($Developer_t="WN")
				Fnd_Shell_SpecialFunctions  // added Fnd_Gen_MenuBar to Fnd_Shell_Administration to fix bug with grayed out Menu after calling
				//   File->Special Functions on Win XP - Paul Norwood
				
				//MARK: 11 November
				
			: ($ModDate_d=!2010-11-20!) & ($Developer_t="WN")
				Fnd_Bttn_MakeTextPicture
				Fnd_Gen_GetArrayWidth
				
			: ($ModDate_d=!2010-11-08!) & ($Developer_t="WN")
				Fnd_Gen_PlugInAvailable  // Extras has been replaced with 4D code : ($plugIn_t="Foundation Extras")
				//   `$code_t:="Fnd_Gen_Result_i:=Get String Width (\"Test\";\"Helvetica\";12;0)"
				//   $code_t:="Fnd_Gen_Result_i:=Fnd_Gen_ExtrasVersion "  ` Just get the value of a constant in the plug-
				//   in. DB060207: Updated to look at a new constant. EXECUTE FORMULA($code_t)  ` If the plug-in isn't
				//   there, 4D will set the Error variable. If (Fnd_Gen_Result_i<Num(Fnd_Gen_Info
				//   ("minimum_extras_version"))) Error:=1  ` An older version is installed.
				
				//MARK: 10 October
				
			: ($ModDate_d=!2010-10-27!) & ($Developer_t="WN")
				// Compiler_Fnd_Ext  // New method
				Fnd_Ext_TextLines  // New method - 120125: wwn modified to do away with 4D Chart which is deprecated in v13 2021-05-22 WBS
				//   : Remove call to Fnd_SVG_GetStringWidth which doesn't account for embedded carraiage returns
				
			: ($ModDate_d=!2010-10-26!) & ($Developer_t="WN")
				Fnd_Ext_TextWidth  // New method
				
				//MARK: 06 June
				
			: ($ModDate_d=!2010-06-24!) & ($Developer_t="WN")
				Fnd_Gen_RequiredHookMethod  // now there are 7 properties, docs are wrong...
				Fnd_Gen_RequiredHostMethod  // added Barclay's Fnd_Host_IO_DisplayDialog
				Fnd_IO_DisplayTable2  // to add check for Barclay's iLBListMagic component
				
				//MARK: 03 March
				
			: ($ModDate_d=!2010-03-17!) & ($Developer_t="WN")
				Fnd_Art_About  // per Darwin Caverly to check for a custom About form
				
			: ($ModDate_d=!2010-03-16!) & ($Developer_t="WN")
				Fnd_Reg_SaveRecord  // per Barclay Berry mac string(!1/1/2010!) will return 1/1/10 and on windows it will return 1/1/2010
				Fnd_Reg_VerifyRecord  // per Barclay Berry mac string(!1/1/2010!) will return 1/1/10 and on windows it will return 1/1/2010
				
			: ($ModDate_d=!2010-03-10!) & ($Developer_t="WN")
				Fnd_Tlbr_Button_OnShortcut  // Guy Algot fixed shortcuts after Dave Nasralla's fix for Windows user's intermittent failure to
				//   resolve the "Self" pointer
				// Form: Fnd_List_Editor/Fnd_List_DeleteButton_i  // to fix delete button
				
			: ($ModDate_d=!2010-03-03!) & ($Developer_t="WN")
				Fnd_Menu_EnableDisableItems  // Enable all menu items of the Window Menu
				
			: ($ModDate_d=!2010-03-02!) & ($Developer_t="WN")
				Fnd_Wnd_OpenWindow  // Moved Guy's code to bottom of Count parameters=2 end-if
				
			: ($ModDate_d=!2010-03-01!) & ($Developer_t="WN")
				Compiler_Fnd_IO2  // per DGN
				Compiler_Fnd_MethodParameters  // per DGN
				Compiler_Fnd_Tlbr2  // added second text parameter to Fnd_Tlbr_Button_OnClicked
				Fnd_Gen_RequiredHostMethod  // per Dave Nasralla added a host method to resolve pointer for Toolbar button click
				Fnd_IO_InputFormObjectMethod  // fails to resolve the "Self" pointer to get the variable name for some Windows users - on occasion
				//   per Dave Nasralla
				Fnd_Shell_OnStartup  // added Fnd_Host_Tlbr_ButtonClck
				Fnd_Tlbr_Button_OnClicked  // per Dave Nasralla toolbar fails to resolve the "Self" pointer to get the variable name for some
				//   Windows users - on occasion
				// Form: Fnd_IO_InputForm/Fnd_IO_CancelButton_i
				// Form: Fnd_IO_InputForm/Fnd_IO_CloseButton_i
				// Form: Fnd_IO_InputForm/Fnd_IO_EscButton_i
				// Form: Fnd_IO_InputForm/Fnd_IO_FirstButton_i
				// Form: Fnd_IO_InputForm/Fnd_IO_LastButton_i
				// Form: Fnd_IO_InputForm/Fnd_IO_NextButton_i
				// Form: Fnd_IO_InputForm/Fnd_IO_OKButton_i
				// Form: Fnd_IO_InputForm/Fnd_IO_PrevButton_i
				
				//MARK: 02 February
				
			: ($ModDate_d=!2010-02-23!) & ($Developer_t="WN")
				Fnd_Find_Display  // to use preserve automatic relations status 2021-05-04 WBS - Remove Fnd_Gen_ComponentAvailable call
				//   before Fnd_VS
				Fnd_Find_Now  // to use preserve automatic relations status
				Fnd_Menu_QueryEditor  // to use preserve automatic relations status
				Fnd_Menu_SortOrderEditor  // to use preserve automatic relations status
				Fnd_Prnt_LabelEditor  // to use preserve automatic relations status
				Fnd_Prnt_QuickReportEditor  // to use preserve automatic relations status
				Fnd_Rec_Modify  // to use preserve automatic relations status
				Fnd_Sort_Display  // to use preserve automatic relations status
				Fnd_Sort_OrderByEditor  // to use preserve automatic relations status
				
			: ($ModDate_d=!2010-02-19!) & ($Developer_t="WN")
				// Compiler_Fnd_Gen  // per Wayne Stewart
				Compiler_Fnd_List
				Compiler_Fnd_MethodParameters  // per Wayne Stewart
				// Compiler_Fnd_Pref
				Fnd_Art_StartupDialog  // fixed when component is compiled and host is intrepreted
				Fnd_Bttn_GetIcon
				Fnd_List_ListToRecord  // fixed when component is compiled and host is intrepreted
				Fnd_List_XML_FilePath  // added * to put the list in the resource folder next to the host
				Fnd_Pref_Display  // fixed when component is compiled and host is intrepreted
				
			: ($ModDate_d=!2010-02-18!) & ($Developer_t="WN")
				Fnd_Gen_RequiredHookMethod  // Fnd_Hook_Shell_QueryEditor
				Fnd_Menu_QueryEditor  // added Fnd_Hook_Shell_QueryEditor check per Michael Check moved Mike E's check for QueryPack to
				//   Fnd_Hook_Shell_QueryEditor
				
			: ($ModDate_d=!2010-02-16!) & ($Developer_t="WN")
				Fnd_Log_Path  // added parameter *
				Fnd_Pref_Path  // added parameter *
				
			: ($ModDate_d=!2010-02-11!) & ($Developer_t="WN")
				Fnd_Bttn_LibraryToResource  // to match Foundation naming convention Modified:
				Fnd_Bttn_TextToPict  // added to parameters to line 48 to render labels correctly with v11.6 MC1
				Fnd_VS_Init  // added * to SET TABLE TITLES & SET FIELD TITLES Modification : Vincent TOURNIER(12/9/11) to check for
				//   valid last field number
				Fnd_VS_ReplaceString  // added * to SET TABLE TITLES & SET FIELD TITLES
				Fnd_VS_SetFieldTitle  // added * to SET FIELD TITLES
				Fnd_VS_SetTableTitle  // added * to SET TABLE TITLES
				Fnd_VS_SetTableTitles  // added * to SET TABLE TITLES
				Fnd_VS_ShowTable  // added * to SET TABLE TITLES & SET FIELD TITLES Modification : Vincent TOURNIER(12/9/11)
				Fnd_VS_UseNameLists  // added * to SET TABLE TITLES & SET FIELD TITLES Modification : Vincent TOURNIER(12/9/11) changed
				//   local arrays to interprocess
				// Form: Fnd_List_EditOne/Fnd_List_DeleteButton_i  // to fix delete button
				
			: ($ModDate_d=!2010-02-04!) & ($Developer_t="WN")
				Fnd_Shell_Administration  // added Fnd_Gen_MenuBar to Fnd_Shell_Administration to fix bug with grayed out Menu after calling
				//   File->Administration on Win XP - Paul Norwood
				
				//MARK: 01 January
				
			: ($ModDate_d=!2010-01-07!) & ($Developer_t="JC")
				Fnd_Pref_Alert  // changed Fnd_Wnd_SetPosition to Fnd_Wnd_Position
				Fnd_Prnt_Alert  // changed Fnd_Wnd_SetPosition to Fnd_Wnd_Position
				
		End case 
		
	: (Year of($ModDate_d)=2009)
		//MARK:- 2009
		Case of 
				//MARK: 12 December
				
			: ($ModDate_d=!2009-12-23!) & ($Developer_t="WN")
				Compiler_Fnd_Cmpt  // added gCenterWind, gSafetyOn, gUpperWind
				
			: ($ModDate_d=!2009-12-14!) & ($Developer_t="JC")
				// Compiler_Fnd_IO
				Compiler_Fnd_IO2
				Fnd_IO_DisplayRecord  // ShowLockedMessage
				Fnd_IO_DisplayRecord2
				Fnd_IO_GetWindowTitle
				Fnd_IO_Init
				
			: ($ModDate_d=!2009-12-13!) & ($Developer_t="JC")
				Fnd_IO_InputFormMethod  // added process name to locked alert
				
			: ($ModDate_d=!2009-12-10!) & ($Developer_t="JC")
				Fnd_Bttn_LibraryToResource  // New method
				// Compiler_Fnd_Bttn
				Fnd_Bttn_GetIcon  // replaced local variable with process variable
				Fnd_Bttn_Init  // to use external image library
				Fnd_Bttn_SetVariables  // >
				Fnd_Tlbr_Divider_GetPicture  // to use external image library
				// Form: Fnd_Dlg_OSX_Dialog/method  // to use external image library
				
			: ($ModDate_d=!2009-12-08!) & ($Developer_t="WN")
				Fnd_VS_CreateNameLists  // cannot use LIST TO ARRAY from component
				
				//MARK: 11 November
				
			: ($ModDate_d=!2009-11-16!) & ($Developer_t="WN")
				Fnd_Dlg_Request  // to actually return the text instead of the OK variable
				
				//MARK: 09 September
				
			: ($ModDate_d=!2009-09-30!) & ($Developer_t="WN")
				Fnd_Shell_OnStartup  // Added calls to Fnd_Gen_RequiredHostMethod.
				
			: ($ModDate_d=!2009-09-24!) & ($Developer_t="WBS")
				Fnd_List_XML_GetDateTime  // Checked for the existence of the Fnd_List.xml document prior to reading it
				
			: ($ModDate_d=!2009-09-11!) & ($Developer_t="WN")
				Fnd_Wnd_OpenFormWindow  // fixed when component is compiled and host is interpreted
				
			: ($ModDate_d=!2009-09-10!) & ($Developer_t="WN")
				Fnd_Tlbr_Object_Draw  // to fix problem of passing an array of pointers to host variables in compiled apps
				
				//MARK: 08 August
				
			: ($ModDate_d=!2009-08-24!) & ($Developer_t="JC")
				// Compiler_Fnd_IO
				Fnd_IO_OutputFormMethod  // The status message is only updated if it needs to be changed fixed recurring problem since 4D v2004,
				//   especially in compiled apps, where the header would update constantly dragging 4D Server to it's
				//   knees - Many Thanks, John
				
			: ($ModDate_d=!2009-08-17!) & ($Developer_t="JC")
				Fnd_Gen_RequiredHostMethod
				Fnd_Tlbr_Object_Draw
				Fnd_Tlbr_StatusMessage
				
				//MARK: 07 July
				
			: ($ModDate_d=!2009-07-26!) & ($Developer_t="WN")
				Fnd_Find_Engine3  // Fnd_Gen_BugAlert ("Fnd_Find_Engine2";"An unexpected operator ("+$operator_t+") was encountered.")
				//   Engine2 should be Engine3
				
			: ($ModDate_d=!2009-07-03!) & ($Developer_t="JC")
				Fnd_Bttn_SetVariables  // was mistakenly set to 40 and caused a one pixel line issue
				
			: ($ModDate_d=!2009-07-02!) & ($Developer_t="WN")
				Fnd_Dlg_Alert  // v11 DIALOG cannot be executed during the draw of a list. DIALOG is called by Fnd_Dlg_FormAlert
				//   further down the chain4 Foundation 6 version by Wayne Stewart on 2021-03-26
				
			: ($ModDate_d=!2009-07-02!) & ($Developer_t="JC")
				Fnd_VS_AddTable  // This prevents blank entries from being added to the array which 4D does not like in the SET FIELD
				//   TITLES method Modification : Vincent TOURNIER (12/9/11)
				Fnd_VS_SetFieldTitles  // moved $tableNumber_i:=Table($table_ptr) outside the If (Is table number valid($tableNumber_i)) call
				//   so it would actually get set. Modification : Vincent TOURNIER(12/9/11)
				// Form: Fnd_Dlg_OSX_Dialog/method  // Added this to check if the picture is in the host database's library.
				
			: ($ModDate_d=!2009-07-02!) & ($Developer_t="GA")
				Fnd_Shell_SelectTable  // Allow the choice list window to be resized.
				Fnd_Wnd_OpenWindow  // See ` //
				
				//MARK: 06 June
				
			: ($ModDate_d=!2009-06-18!) & ($Developer_t="WBS")
				Fnd_Gen_WaitToContinue  // New method
				
				//MARK: 05 May
				
			: ($ModDate_d=!2009-05-13!) & ($Developer_t="JC")
				Fnd_VS_AddTable  // Modifications to avoid issues with deleted tables and fields
				Fnd_VS_ReplaceString  // Modifications to avoid issues with deleted tables and fields
				
			: ($ModDate_d=!2009-05-12!) & ($Developer_t="WN")
				Fnd_Gen_RequiredHostMethod  // commented out the Fnd_Dlg_Alert to say the methods were created to avoid a nasty endless loop 2 new
				//   Host methods required to fix problem of passing an array of pointers to host variables does not work
				//   compiled
				
				//MARK: 04 April
				
			: ($ModDate_d=!2009-04-25!) & ($Developer_t="WN")
				Fnd_Gen_RequiredHookMethod  // New method - based on Fnd_Gen_RequiredHostMethod Called from: Fnd_Gen_Init be sure to update
				//   Fnd_Gen_Init when you add a new item here
				
				//MARK: 03 March
				
			: ($ModDate_d=!2009-03-02!) & ($Developer_t="WBS")
				// Compiler_Fnd_Gen
				Compiler_Fnd_MethodParameters
				//  Fnd_Gen_Reg_GetValueForElement - retired 2026-10-23, Foundation's own licensing removed (FND-61)
				
			: ($ModDate_d=!2009-03-02!) & ($Developer_t="GB")
				Fnd_SqNo_IsInDesignGroup  // Use localized Lists to check for Designer Add entry to 3 Lists: Fnd_SqNo, Fnd_SqNo_EN, Fnd_SqNo_FR
				//   to define the words for Designer
				
			: ($ModDate_d=!2009-03-01!) & ($Developer_t="GB")
				Fnd_Gen_RequiredHostMethod  // set Shared property by setting 5th element in call to AP Create method (was 6th element)
				
				//MARK: 02 February
				
			: ($ModDate_d=!2009-02-27!) & ($Developer_t="WBS")
				Fnd_List_CreateTable  // New method - Wayne Stewart (Jun 18, 2009) Added code to delay until table is created Moved table
				//   detection to same process, previously this created a new process every time
				Fnd_Pref_CreateTable  // New method - Wayne Stewart (Jun 18, 2009) Added code to delay until table is created Moved table
				//   detection to same process, previously this created a new process every time
				Fnd_SqNo_CreateTable  // New method - Wayne Stewart (Jun 18, 2009) Added code to delay until table is created Moved table
				//   detection to same process, previously this created a new process every time
				Fnd_List_Init
				Fnd_Pref_Init
				Fnd_SqNo_Init
				Fnd_VS_GetTables  // Now excludes tables starting with Fnd_ if they are invisible or not
				
			: ($ModDate_d=!2009-02-23!) & ($Developer_t="GB")
				Fnd_Gen_RequiredHostMethod  // Added $2 parameter to Fnd_Host_ExecuteFormula
				
			: ($Developer_t="WBS")  // 2009, month and day not recorded
				Fnd_Gen_RunningInHost  // New method - 03-02T00:00:00
				
		End case 
		
	: (Year of($ModDate_d)=2008)
		//MARK:- 2008
		Case of 
				//MARK: 12 December
				
			: ($ModDate_d=!2008-12-22!) & ($Developer_t="GB")
				Fnd_Dict_GetValue  // Corrected description of data type of $0 in header
				Fnd_Dict_Info  // Enhanced parameter description in header
				Fnd_Dict_ItemCount  // Corrected description of $1 in header
				Fnd_Dict_Key  // Corrected description of data type of $0 and data type and description of $2 in header Added
				//   assignment of $2 to $index_i before it is used
				Fnd_Dict_Remove  // Corrected labeling of $2 in header
				Fnd_Dict_SaveToFile  // Corrected description of data type of $2 in header
				Fnd_Dict_SetText  // Corrected description of data type of $3 in header
				Fnd_Dict_SetTime  // Corrected description of data type of $3 in header
				Fnd_Dict_SetValue  // Added description of $4 in header
				Fnd_Pref_UserName  // Enhanced parameter description to reflect optional aspect in header info
				Fnd_Reg_DemoMessage  // Modified header info to reflect optional aspect of $1
				Fnd_Reg_Info  // Enhanced parameter description in header info
				Fnd_Reg_SetHostVars  // Added parameter descriptions and added 7th parameter to line 1 in header info
				Fnd_Reg_VerifyRecord  // Removed extraneous description of $1 in header info NOTE: does this method need to check for deleted
				//   fields?
				
			: ($ModDate_d=!2008-12-21!) & ($Developer_t="GB")
				Fnd_Art_Info
				Fnd_Art_SetAboutForm  // Corrected parameter list in first line of header
				Fnd_Art_SetStartupDialogForm  // Corrected parameter list in header
				Fnd_Art_StartupDialog  // Corrected return parameter definition in header
				Fnd_Bttn_CreateButton  // Corrected parameter list in header
				Fnd_Bttn_Info  // Enhanced parameter description in header
				Fnd_Cmpt_Info  // Enhanced parameter description in header
				Fnd_Data_EmailAddressError  // Explained return value description in header
				Fnd_Data_FormatPhone  // Added note about $2 parameter in header
				Fnd_Data_FormatPostalCode  // Added explanation to $2 description in header
				Fnd_Data_Info  // Enhanced parameter description in header
				Fnd_Data_ParseName  // Removed extraneous return parameter description in header Corrected method name in first line of
				//   header
				Fnd_Date_Info  // Enhanced parameter description in header
				Fnd_Dlg_Info  // Enhanced parameter description in header
				Fnd_Dlg_MessageClose  // Corrected method name in header
				Fnd_Dlg_SetCancelable  // Removed extraneous return description in header
				Fnd_Dlg_SetProgress  // Removed extraneous "[" in header
				Fnd_Find_AddTable  // Added checks to omit deleted tables and fields Used new $table_ptr variable (instead of $field_ptr)
				//   to properly reflect usage of table pointer Corrected header comments to accurately describe table to
				//   use
				Fnd_Find_Info  // Enhanced parameter description in header
				Fnd_Gen_GetString  // Enhanced parameter description in header to reflect actual maximum number of optional parameters
				//   NOTE: Even though 6 parameters are defined, only 5 are handled by the code 2021-05-04 WBS - Remove
				//   Fnd_Gen_ComponentAvailable call
				Fnd_Gen_MenuBar  // Corrected parameter list in header
				Fnd_IO_AddMultipleRecords  // Enhanced parameter descriptions in header
				Fnd_IO_DisplayNavButtons  // Enhanced parameter descriptions in header
				Fnd_IO_Info  // Enhanced parameter description in header
				Fnd_IO_InputFormObjectMethod  // NOTE: This method is called in the object methods of the inherited input form. Should this NOT be
				//   used directly in our forms?
				Fnd_List_AddToListEditor  // Added parameter name to first line and corrected description in header
				Fnd_Loc_Info  // Enhanced parameter description in header
				Fnd_Log_Info  // Enhanced parameter description in header
				Fnd_Menu_Info  // Enhanced parameter description in header
				Fnd_Msg_Info  // Enhanced parameter description in header
				Fnd_Nav_Info  // Enhanced parameter description in header
				Fnd_Pref_Info  // Enhanced parameter description in header
				Fnd_Prnt_Info  // Enhanced parameter description in header
				Fnd_Pswd_Info  // Enhanced parameter description in header
				Fnd_Rec_Info  // Enhanced parameter description in header
				Fnd_RegG_Info  // Enhanced parameter description in header
				Fnd_Shell_Info  // Enhanced parameter description in header
				Fnd_Sort_AddTable  // Added checks to omit deleted tables and fields Used new $table_ptr variable (instead of $field_ptr)
				//   to properly reflect usage of table pointer Corrected header comments to accurately describe table to
				//   use
				Fnd_Sort_Info  // Enhanced parameter description in header
				Fnd_Sort_OrderByEditor  // Removed description of extraneous parameter in header
				Fnd_SqNo_Info  // Enhanced parameter description in header
				Fnd_Text_Info  // Enhanced parameter description in header
				Fnd_Text_PadSpaces  // Corrected notation of parameter $2 in header
				Fnd_Text_StripSpaces  // Corrected spelling in description of return value in header
				Fnd_Tlbr_Button_Method  // Enhanced parameter description in header
				Fnd_Tlbr_CurrentButton  // Enhanced parameter description in header
				Fnd_Tlbr_Info  // Enhanced parameter description in header
				Fnd_Tlbr_SetHostVars  // Enhanced parameter description in header
				Fnd_VS_Info  // Enhanced parameter description in header
				Fnd_VS_ShowTable  // Added comment below to question whether an If test is correct
				Fnd_Wnd_Info  // Enhanced parameter description in header
				Fnd_Wnd_Type  // Enhanced parameter description in header
				SelfStart  // Corrected parameter list in header
				
			: ($ModDate_d=!2008-12-08!) & ($Developer_t="GB")
				Fnd_Rec_AddTable  // Added check for valid field numbers so that deleted fields are excluded
				Fnd_VS_SetFieldTitle  // Initialized $tableNumber_i and tested for valid $fieldNumber_i
				
			: ($ModDate_d=!2008-12-02!) & ($Developer_t="GB")
				Fnd_VS_GetFields  // Corrected typing of $indexed_b and $unique_b
				
				//MARK: 07 July
				
			: ($ModDate_d=!2008-07-21!) & ($Developer_t="DB")
				Fnd_Shell_Find  // New method
				Fnd_Shell_ShowAll  // New method
				Fnd_Shell_Sort  // New method
				
				//MARK: 03 March
				
			: ($ModDate_d=!2008-03-31!) & ($Developer_t="DB")
				Fnd_Bttn_TextToPict  // Completely rewritten to use SVG. Contains none of the original code.
				
				//MARK: 01 January
				
			: ($ModDate_d=!2008-01-08!) & ($Developer_t="DB")
				Fnd_Dict_Save  // Changed all of the hard-coded 4D commands in EXECUTE statements to use "Command name" instead.
				
		End case 
		
	: (Year of($ModDate_d)=2007)
		//MARK:- 2007
		Case of 
				//MARK: 11 November
				
			: ($ModDate_d=!2007-11-06!) & ($Developer_t="DB")
				Fnd_IO_InputFormMethod  // When checking to see if the record is locked, 'Current form table' is now used instead of
				//   Fnd_Gen_CurrentTable. This allows this form method to work properly when drilling down.
				
				//MARK: 10 October
				
			: ($ModDate_d=!2007-10-30!) & ($Developer_t="DB")
				// Compiler_Fnd_IO  // New method
				
			: ($ModDate_d=!2007-10-24!) & ($Developer_t="DB")
				Fnd_Menu_DisableAllMenuItems  // New method
				Fnd_Menu_EnableAllMenuItems  // New method
				Fnd_Shell_MenuBar  // New method
				
			: ($ModDate_d=!2007-10-16!) & ($Developer_t="DB")
				// Form: Fnd_List_ChoiceList/Fnd_List_OffscreenButton_i5  // New method
				// Form: Fnd_List_Editor/Fnd_List_OffscreenButton_i5  // New method
				
			: ($ModDate_d=!2007-10-15!) & ($Developer_t="DB")
				Fnd_IO_InputFormObjectMethod  // New method
				
			: ($ModDate_d=!2007-10-13!) & ($Developer_t="DB")
				Fnd_Prnt_Alert  // New method
				
			: ($ModDate_d=!2007-10-11!) & ($Developer_t="DB")
				Fnd_Gen_RequiredHostMethod  // New method
				
			: ($ModDate_d=!2007-10-08!) & ($Developer_t="DB")
				Fnd_Reg_SetHostVars  // New method
				Fnd_Tlbr_SetHostVars  // New method
				
			: ($ModDate_d=!2007-10-05!) & ($Developer_t="DB")
				Fnd_List_XML_FilePath  // New method
				Fnd_List_XML_GetDateTime  // New method
				Fnd_List_XML_SetDateTime  // New method
				
			: ($ModDate_d=!2007-10-04!) & ($Developer_t="DB")
				Fnd_Dlg_Localize  // New method
				Fnd_Find_Localize  // New method
				Fnd_Gen_Localize  // New method
				Fnd_Gen_SetLocalizationStrings  // New method
				Fnd_IO_Localize  // New method
				Fnd_List_Localize  // New method
				Fnd_Menu_Localize  // New method
				Fnd_Pref_Localize  // New method
				Fnd_Pswd_Localize  // New method
				Fnd_Rec_Localize  // New method
				Fnd_Reg_Localize  // New method
				Fnd_Shell_Localize  // New method
				Fnd_Sort_Localize  // New method
				Fnd_SqNo_Localize  // New method
				
			: ($ModDate_d=!2007-10-02!) & ($Developer_t="DB")
				//  Fnd_Gen_Reg_GetValueForElement  // New method
				//  Fnd_Gen_Reg_LicenseFilePath  // New method
				
				//MARK: 09 September
				
			: ($ModDate_d=!2007-09-27!) & ($Developer_t="DB")
				Fnd_SqNo_Distributor  // Added support for the new Fnd_SqNo_GetMany command.
				
			: ($ModDate_d=!2007-09-26!) & ($Developer_t="DB")
				Fnd_Menu_BuildMenuBar  // New method - wwn (07/02/09) uncommented this line because ◊Fnd_Menu_WindowMenu_s was blank wwn
				//   10/20/09 uncommented line 81 to call Foundation Preferences instead of 4D's SET MENU ITEM
				//   METHOD(◊Fnd_Menu_EditMenu_s;-1;"Fnd_Menu_Preferences") Uncommented line 49 to put Quit command under
				//   the Application menu instead of File menu - Barclay Barry SET MENU ITEM
				//   PROPERTY(◊Fnd_Menu_FileMenu_s;-1;Associated Standard Action ;Quit Action )
				Fnd_SqNo_LoadGroupRecord  // New method
				
			: ($ModDate_d=!2007-09-25!) & ($Developer_t="DB")
				Fnd_Loc_SetLocalizationStrings  // New method
				
			: ($ModDate_d=!2007-09-24!) & ($Developer_t="DB")
				Fnd_SqNo_GetMany  // New method
				Fnd_SqNo_GetMany2  // New method
				Fnd_Dict_Save  // Wrapped the XML commands in EXECUTE statements so the method can be compiled with 4D 2003. Also
				//   added an error message in case it gets run in 4D 2003.
				Fnd_SqNo_Get  // Changed the $seqNoName_t variable name to $groupName_t.
				Fnd_SqNo_Get2  // Moved some code from this method to the new Fnd_SqNo_LoadGroupRecord method. Reamed $aNumbersToReuse
				//   to $numbersToReuse_ai.
				Fnd_SqNo_Set  // Changed the $seqNoName_t variable name to $groupName_t.
				Fnd_SqNo_SetRecordID  // Changed the $seqNoName_t variable name to $groupName_t.
				
			: ($ModDate_d=!2007-09-23!) & ($Developer_t="DB")
				Fnd_Dict_ID  // New method
				Fnd_Dict_Info  // New method
				Fnd_Dict_RetainCount  // Added a default retain count to be returned if the reference is not valid.
				Fnd_Dict_SetValue  // Changed the APPEND TO ARRAY calls to 4D 2003 compatible code.
				
			: ($ModDate_d=!2007-09-21!) & ($Developer_t="DB")
				Fnd_Dict_IsValid  // Removed second parameter. No longer displays error message if not valid.
				Fnd_Dict_LockInternalState  // Replaced the Assert_IsTrue command with a Fnd_Gen_BugAlert call.
				
			: ($ModDate_d=!2007-09-15!) & ($Developer_t="DB")
				Fnd_Art_About  // Updated for 4D v11 SQL.
				Fnd_Art_SetAboutForm  // Updated for 4D v11 SQL.
				Fnd_Dlg_Display  // Updated for 4D v11 SQL.
				Fnd_Dlg_FormAlert  // Updated for 4D v11 SQL.
				Fnd_Dlg_MessageOpen2  // Updated for 4D v11 SQL,
				
				//MARK: 08 August
				
			: ($ModDate_d=!2007-08-24!) & ($Developer_t="DB")
				Fnd_Pref_Display  // Rewritten for 4D v11 SQL.
				
				//MARK: 06 June
				
			: ($ModDate_d=!2007-06-30!) & ($Developer_t="DB")
				Fnd_SqNo_SetRecordID  // Fixed an incorrect parameter that was being passed to the Fnd_SqNo_TableSeqNoName method.
				
				//MARK: 03 March
				
			: ($ModDate_d=!2007-03-26!) & ($Developer_t="DB")
				Fnd_Menu_About  // Modified so the Fnd_Art component is no longer required.
				Fnd_Menu_Administration  // Modified so the Fnd_Shell component is no longer required.
				Fnd_Menu_Delete  // Modified so the Fnd_Rec component is no longer required.
				Fnd_Menu_EnableDisableItems  // Changed the <>Fnd_Menu_WindowMenu_i IP variables to process variables.
				Fnd_Menu_Find  // Modified so the Fnd_Shell component is no longer required.
				Fnd_Menu_Init  // Removed the component check for the Foundation Windows component.
				Fnd_Menu_MenuBarName  // This method now accepts an optional second parameter that lets you specify the number of the Window
				//   menu.
				Fnd_Menu_ModifyRecords  // Modified so the Fnd_Shell component is no longer required.
				Fnd_Menu_NavPalette  // Modified so the Fnd_Shell component is no longer required.
				Fnd_Menu_NewRecord  // Modified so the Fnd_Rec component is no longer required.
				Fnd_Menu_OmitSubset  // Modified so the Fnd_Rec component is no longer required.
				Fnd_Menu_OpenTable  // Modified so the Fnd_Shell component is no longer required.
				Fnd_Menu_Preferences  // Modified so the Fnd_Pref component is no longer required.
				Fnd_Menu_Print  // Modified so the Fnd_Print component is no longer required.
				Fnd_Menu_ShowAll  // Modified so the Fnd_Rec component is no longer required.
				Fnd_Menu_ShowSubset  // Modified so the Fnd_Rec component is no longer required.
				Fnd_Menu_Sort  // Modified so the Fnd_Shell component is no longer required.
				Fnd_Menu_SpecialFunctions  // Modified so the Fnd_Shell component is no longer required.
				Fnd_Menu_Window_Update  // Renamed this method to Fnd_Menu_Window_Update and changed it from Private to Protected. It was
				//   previously named Fnd_Menu_UpdateWindowsMenu. Changed all of the <>Fnd_Menu_WindowMenu_i IP variables
				//   to process variables. Modified the test to make sure the Window menu exists before trying to use it.
				
				//MARK: 02 February
				
			: ($ModDate_d=!2007-02-27!) & ($Developer_t="DB")
				Fnd_Tlbr_FormMethod  // Now we call Fnd_Tlbr_StatusMessage to hide the status line in case it was previously set to blank.
				Fnd_Tlbr_StatusMessage  // The status text object is now hidden if it contains no text. Modified 9/10/09 to fix passing
				//   pointers to host variables in compiled apps
				
			: ($ModDate_d=!2007-02-19!) & ($Developer_t="DB")
				// Form: Fnd_Find_Dialog/method  // Fixed a bug that caused the Find button to be sized incorrectly.
				
			: ($ModDate_d=!2007-02-07!) & ($Developer_t="DB")
				Fnd_IO_Init  // Now initializes the  new Fnd_IO_AddTableNumber_i variable.
				Fnd_IO_RecordEdited  // The table number is now passed to the calling process. The added/modified record number is now
				//   returned only if it is a record from the current table. This way we won't try loading a record for
				//   the wrong table.
				
				//MARK: 01 January
				
			: ($ModDate_d=!2007-01-29!) & ($Developer_t="DB")
				Fnd_IO_OutputFormMethod  // The status message is now set only if it's not already blank.
				Fnd_IO_SetupToolbar  // We now set the status message to a non-blank value.
				
			: ($ModDate_d=!2007-01-11!) & ($Developer_t="DB")
				Fnd_Date_EntryFilter  // With 4D 2003.8 and 4D 2004.x, 'Get edited text' no longer returns the edited text with date fields
				//   (but it works fine with date variables). Added a work-around.
				Fnd_Date_Init  // Now calls the compiler method for each new process.
				
		End case 
		
	: (Year of($ModDate_d)=2006)
		//MARK:- 2006
		Case of 
				//MARK: 09 September
				
			: ($ModDate_d=!2006-09-30!) & ($Developer_t="ME")
				Fnd_Gen_SelectionChanged  // Added a call to AL_TBL_SetupSelection before Fnd_aa_IO_SelectionChanged.
				
			: ($ModDate_d=!2006-09-30!) & ($Developer_t="DB")
				//  Fnd_Gen_Reg_Validate  // Fixed an error caused by Mac OS X 10.4.8 on Intel Macs.
				
			: ($ModDate_d=!2006-09-14!) & ($Developer_t="WBS")
				Fnd_Wnd_OpenWindow  // No longer ignores attempts to set the window type to Resizable sheet window.
				
			: ($ModDate_d=!2006-09-14!) & ($Developer_t="ME")
				Fnd_Gen_SelectionChanged  // Added a call to Fnd_aa_IO_SelectionChanged before the AL_TBL_UpdateArea call.
				
				//MARK: 05 May
				
			: ($ModDate_d=!2006-05-17!) & ($Developer_t="DB")
				// Form: Fnd_Find_Dialog/method  // Fixed the OK and Cancel buttons so they resize properly when localized.
				
			: ($ModDate_d=!2006-05-14!) & ($Developer_t="DB")
				Fnd_Find_Display  // Set manipulation is now done for the "Search Selection" option. It isn't needed for Foundation's
				//   search routines, but I realized it should be done for custom searches, since the other set
				//   manipulations are being done for custom searches.
				
				//MARK: 03 March
				
			: ($ModDate_d=!2006-03-23!) & ($Developer_t="DB")
				Fnd_Pref_GetBoolean  // Changed the semaphore timeout to a variable. Now displays a BugAlert if the semaphore times-out.
				//   Added the scope parameter.
				Fnd_Pref_GetLongInt  // Changed the semaphore timeout to a variable. Now displays a BugAlert if the semaphore times-out.
				//   Added the scope parameter.
				Fnd_Pref_GetText  // Changed the semaphore timeout to a variable. Now displays a BugAlert if the semaphore times-out.
				//   Added the scope parameter.
				Fnd_Pref_GetWindow  // Changed the semaphore timeout to a variable. Now displays a BugAlert if the semaphore times-out.
				Fnd_Pref_Init  // Added a semaphore timeout variable. Added support for storing preferences in the data file.
				Fnd_Pref_SetBoolean  // Changed the semaphore timeout to a variable. Now displays a BugAlert if the semaphore times-out.
				//   Added the scope parameter.
				Fnd_Pref_SetLongInt  // Changed the semaphore timeout to a variable. Now displays a BugAlert if the semaphore times-out.
				//   Added the scope parameter.
				Fnd_Pref_SetText  // Changed the semaphore timeout to a variable. Added the scope parameter. Now displays a BugAlert if
				//   the semaphore times-out.
				Fnd_Pref_SetWindow  // Changed the semaphore timeout to a variable. Now displays a BugAlert if the semaphore times-out.
				Fnd_SqNo_EditGroup  // This routine now references tables and fields using pointers.
				Fnd_SqNo_Editor  // This routine now references tables and fields using pointers. Changed the call to Fnd_VS_TableName
				//   to Fnd_SqNo_TableName.
				Fnd_SqNo_Enable  // This routine now references tables and fields using pointers.
				Fnd_SqNo_Get2  // This routine now references tables and fields using pointers.
				Fnd_SqNo_Put2  // This routine now references tables and fields using pointers.
				Fnd_SqNo_Set  // This routine now references tables and fields using pointers.
				Fnd_Wnd_GetNextStackElement  // Changed the semaphore timeout to a variable. Now displays a BugAlert if the semaphore times-out.
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_AddNumButton_i  // This routine now references tables and fields using pointers.
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_AutoFixButton_i  // This routine now references tables and fields using pointers.
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_DesignerOnlyCheckbox_  // This routine now references tables and fields using pointers.
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_DisableField  // This routine now references tables and fields using pointers.
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_EditNextNumber_i  // This routine now references tables and fields using pointers.
				// Form: Fnd_SqNo_EditGroup/method  // This routine now references tables and fields using pointers.
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_AddGroupButton_i  // This routine now references tables and fields using pointers.
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_DeleteGroupButton_i  // This routine now references tables and fields using pointers.
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_EditGroupButton_i  // This routine now references tables and fields using pointers.
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_NamesList_i  // This routine now references tables and fields using pointers.
				
			: ($ModDate_d=!2006-03-16!) & ($Developer_t="DB")
				Fnd_Menu_Init  // Added a semaphore timeout variable. Wrapped the IP initialization code in the semaphore.
				Fnd_Menu_WindowItem  // I was calling some other menu routines that used semaphores from within the semaphore that's used
				//   here. Bad thing! Moved these so they happen outside of the semaphore. Changed the timeout value to
				//   use the new variable rather than being hard-coded.
				Fnd_Menu_Window_Add  // Changed the timeout value to use the new variable rather than being hard-coded.
				Fnd_Menu_Window_Remove  // Changed the timeout value to use the new variable rather than being hard-coded.
				Fnd_Menu_Window_Update  // Changed the timeout value to use the new variable rather than being hard-coded.
				
			: ($ModDate_d=!2006-03-03!) & ($Developer_t="DB")
				Fnd_Find_Display  // Added support for the Fnd_Out component.
				Fnd_Gen_SelectionChanged  // Added a call to Fnd_Out_Update if the Fnd_Out component is installed.
				Fnd_Prnt_LabelEditor  // Added support for the Fnd_Out component.
				Fnd_Prnt_QuickReportEditor  // Added support for the Fnd_Out component.
				Fnd_Sort_Display  // Added support for the Fnd_Out component.
				
			: ($ModDate_d=!2006-03-02!) & ($Developer_t="DB")
				Fnd_Out_AddToSelection  // New method
				Fnd_Rec_AddToSelection  // Added support for the Fnd_Out component.
				Fnd_Rec_Modify  // Added support for the Fnd_Out component.
				Fnd_Wnd_Init  // Now we set the window coordinates to 0. See Fnd_Wnd_Position. Added a semaphore timeout variable.
				//   Wrapped the IP initialization code in the semaphore.
				
			: ($ModDate_d=!2006-03-01!) & ($Developer_t="DB")
				Fnd_Wnd_Position  // Added a new option that allows you to pass all four coordinates to this routine.
				
				//MARK: 02 February
				
			: ($ModDate_d=!2006-02-28!) & ($Developer_t="DB")
				Fnd_SqNo_TableName  // New method
				Fnd_SqNo_Fix  // Replaced an unnecessary call to Fnd_VS_TableName with a call to Table name.
				Fnd_SqNo_Init  // Fixed the two calls to Fnd_Gen_ComponentCheck where the component was identifying itself as
				//   "Fnd_Reg" instead of "Fnd_SqNo". Added table and field pointer variables so the table can be removed
				//   from the component. Increased the semaphore time-out to 15 seconds.
				// Form: Fnd_SqNo_EditGroup/method  // Changed the call to Fnd_VS_TableName to Fnd_SqNo_TableName. Changed the Fnd_Gen_GetString calls to
				//   Fnd_Gen_GetString and wrapped the Fnd_Loc_FixButtonWidths call in an EXECUTE so the Localization
				//   component isn't required.
				
			: ($ModDate_d=!2006-02-26!) & ($Developer_t="DB")
				// Fnd_Nav_DummyMethod  // New method
				// Fnd_Pref_DummyMethod  // New method
				Fnd_Wnd_CloseBoxMethod  // New method
				Fnd_Gen_QuitNow  // Changed the "Fnd_Shell_Quitter" process from a local to a server process to support the new features
				//   in the Preferences component.
				Fnd_Nav_Display  // Changed the error handler from Fnd_Gen_DummyMethod to Fnd_Wnd_DummyMethod.
				Fnd_Rec_DeleteUserSet  // Change the Fnd_Wnd_Set calls to use the new method names. Added support for the Fnd_Out component.
				
			: ($ModDate_d=!2006-02-24!) & ($Developer_t="DB")
				Fnd_Pref_Display  // The process name has been changed so that the window is displayed in a server process rather than in
				//   a local process. Updated the "Fnd_Wnd_Set@" calls to use the new method names.
				
			: ($ModDate_d=!2006-02-18!) & ($Developer_t="DB")
				Fnd_List_UpdateStructureLists  // Removed an unused parameter.
				Fnd_Tlbr_UpdateButtons  // Removed two unused parameters.
				// Form: Fnd_Sort_Dialog/method  // Removed an extra unused parameter.
				ProgOpen  // Removed an extra unused parameter from the call to Fnd_Cmpt_GetBooleanValue.
				
			: ($ModDate_d=!2006-02-07!) & ($Developer_t="DB")
				Fnd_Gen_VerifyStructureItem  // New method
				Fnd_Gen_Info  // Added the new "minimum_extras_version" option. This routine no longer calls Fnd_Pref_Init.
				Fnd_Gen_Init  // Now mentions the version number of the Foundation Extras component that's required. Changed the line
				//   where <>Fnd_Gen_Initialized_b gets set to True.
				Fnd_Gen_PlugInAvailable  // Now checks specifically for version 4.2 of the Foundation Extras component.
				Fnd_Pref_Info  // This routine no longer calls Fnd_Pref_Init.
				Fnd_Pref_SaveLocalPrefs  // Added support for real number variables. Changed the error handler from Fnd_Gen_DummyMethod to
				//   Fnd_Pref_DummyMethod.
				Fnd_Pref_XmlParse  // Added support for real number variables.
				
			: ($ModDate_d=!2006-02-06!) & ($Developer_t="DB")
				Fnd_Pref_GetSharedValue  // New method
				Fnd_Pref_LoadLocalPrefs  // New method
				Fnd_Pref_LoadServerPrefs  // New method
				Fnd_Pref_SavePrefs  // New method - Renamed the original Fnd_Pref_SavePrefs routine to Fnd_Pref_SaveLocalPrefs.
				Fnd_Pref_SaveServerPreference  // New method
				Fnd_Pref_SaveServerPrefs  // New method
				Fnd_Pref_UserName  // New method
				Fnd_Pref_GetReal  // Added the scope parameter.
				
				//MARK: 01 January
				
			: ($ModDate_d=!2006-01-29!) & ($Developer_t="DB")
				Fnd_Reg_Reset  // New method
				
			: ($ModDate_d=!2006-01-04!) & ($Developer_t="DB")
				// Fnd_Reg_FeatureCodeIndex  // New method
				
			: ($ModDate_d=!2006-01-03!) & ($Developer_t="DB")
				Fnd_Loc_Editor_Export  // Now exports the developer override lists (they end with the * character) if they exist.
				
			: ($ModDate_d=!2006-01-02!) & ($Developer_t="DB")
				Fnd_Reg_DemoMessage  // New method
				Fnd_Reg_FeatureName  // New method
				Fnd_Wnd_OpenWindow  // Added the option to pass l,t,r,b coordinates instead of just height and width. Changed the error
				//   handler from Fnd_Gen_DummyMethod to Fnd_Wnd_DummyMethod. Now won't try to set the window position if
				//   Fnd_Wnd_Position has been called with an exact position. Changed the semaphore timeout to a
				//   variable. Now displays a BugAlert if the semaphore times-out.
				
		End case 
		
	: (Year of($ModDate_d)=2005)
		//MARK:- 2005
		Case of 
				//MARK: 12 December
				
			: ($ModDate_d=!2005-12-29!) & ($Developer_t="DB")
				Fnd_IO_DisplayRecord  // We no longer bother setting up a named selection if the input form is already open.
				Fnd_Text_CapitalizeExclude  // Dereferenced the array pointer that wasn't previously getting dereferenced (dumb bug).
				
			: ($ModDate_d=!2005-12-26!) & ($Developer_t="DB")
				Fnd_Date_Calendar  // Added a work-around for a bug with the pop-up window type on Windows.
				
			: ($ModDate_d=!2005-12-24!) & ($Developer_t="RL")
				Fnd_Tlbr_Button_Count  // New method
				Fnd_Tlbr_Button_Insert  // New method
				Fnd_Tlbr_Button_Name  // New method
				
			: ($ModDate_d=!2005-12-16!) & ($Developer_t="DB")
				Fnd_Dlg_FormAlert  // Removed some code that would change the window type on Windows.
				Fnd_Wnd_OpenWindow  // Added some extra protection to make sure a non-modal window isn't displayed over a modal window on
				//   Windows.
				
			: ($ModDate_d=!2005-12-14!) & ($Developer_t="DB")
				Fnd_Find_PrefsPut  // Quote characters in the value are now encoded so they'll get past the EXECUTE statement.
				Fnd_Nav_Display  // Made an adjustment to account for the lack of Fnd_Wnd_MoveOnScreen getting called with multiple
				//   monitors.
				Fnd_Pref_XmlParse  // Now decodes reserved XML characters.
				
			: ($ModDate_d=!2005-12-13!) & ($Developer_t="DB")
				Fnd_Pref_XmlDecode  // New method
				Fnd_Pref_XmlEncode  // New method
				Fnd_Pref_SaveLocalPrefs  // Now calls the new Fnd_Pref_Iso2Utf8 routine to create valid UTF-8 files. Renamed this method from
				//   Fnd_Pref_SavePrefs to Fnd_Pref_SaveLocalPrefs. Removed the ALERT at the end.
				
			: ($ModDate_d=!2005-12-11!) & ($Developer_t="DB")
				Fnd_Menu_UpdateResources  // Removed the 'Open resource' call to fix an error some users were reporting.
				
			: ($ModDate_d=!2005-12-08!) & ($Developer_t="DB")
				Fnd_Menu_ModifyRecords  // New method
				// Form: Fnd_Rec_ModFormula/method  // New method
				Fnd_Find_BestPopupSize  // Replaced the call to Fnd_Find_GetArrayWidth with a call to Fnd_Gen_GetArrayWidth..
				Fnd_Menu_EnableDisableItems  // Added support for the new Modify Records menu item.
				// Fnd_Menu_LoadMenuTitles  // Added support for the new Modify Records menu item.
				Fnd_Rec_DeleteUserSet  // Fixed a problem with the locked records alert. It wasn't displaying the number properly. Replaced
				//   the Fnd_Rec_Alert and Fnd_Rec_Confirm calls with matching calls to the Dialog component.
				
			: ($ModDate_d=!2005-12-06!) & ($Developer_t="DB")
				// Fnd_Rec_ModifyErrorHandler  // New method
				Fnd_Wnd_MoveOnScreen  // This code is now skipped on Mac if there are multiple monitors. Modified on March 2, 2006 by Jack
				//   Delay Setup handling for multi-screen Mac systems (see also Fnd_Wnd_Init & Compiler_Fnd_Wnd)
				//   Modified on Sept 2, 2006 by Jack Delay Added a minor fix.
				
			: ($ModDate_d=!2005-12-05!) & ($Developer_t="DB")
				Fnd_Rec_BestPopupSize  // New method
				Fnd_Rec_SizeArrayObject  // New method
				Fnd_Rec_Init  // Added support for the new Modify routines. Added a test for the Dialogs component.
				
			: ($ModDate_d=!2005-12-04!) & ($Developer_t="DB")
				Fnd_Rec_GetExtraWidth  // New method
				Fnd_Rec_Modify  // New method
				// Form: Fnd_Rec_Modify/Fnd_Rec_FieldNames_at  // New method
				// Form: Fnd_Rec_Modify/method  // New method
				Fnd_Gen_GetArrayWidth  // Moved this from the Find component to the General component and changed it from Private to
				//   Protected.
				
				//MARK: 11 November
				
			: ($ModDate_d=!2005-11-21!) & ($Developer_t="DB")
				Fnd_Out_FormMethod  // New method
				
			: ($ModDate_d=!2005-11-20!) & ($Developer_t="DB")
				Fnd_Out_Active  // New method
				Fnd_Out_OpenDialog  // New method
				
			: ($ModDate_d=!2005-11-19!) & ($Developer_t="DB")
				Fnd_Out_Info  // New method
				
			: ($ModDate_d=!2005-11-18!) & ($Developer_t="DB")
				Fnd_Bttn_GetPictureWidth  // Added the new variation parameter.
				Fnd_Bttn_MakeBackground  // Generated backgrounds are now added to the image cache. Modified:
				Fnd_Bttn_MakeButton  // Added support for the menu indicator graphic. Modified:
				Fnd_Bttn_MakeCrntBackground  // Generated backgrounds are now added to the image cache. Modified:
				Fnd_Bttn_SetVariables  // Added support for the menu indicator graphic.
				Fnd_Tlbr_Button_Add  // Added support for menu buttons.
				Fnd_Tlbr_Button_OnClicked  // Added support for menu buttons.
				Fnd_Tlbr_FormMethod  // Added code to move the invisible "offscreen" buttons offscreen.
				Fnd_Tlbr_Init  // Added support for menu buttons.
				Fnd_Tlbr_Object_Draw  // Added support for the new variation parameter.
				Fnd_Tlbr_SetVariables  // Added support for menu buttons.
				Fnd_Tlbr_UpdateButtons  // Added support for menu buttons.
				
			: ($ModDate_d=!2005-11-16!) & ($Developer_t="DB")
				Fnd_Bttn_MakeMenuIndicatorPic  // New method - Modified:
				
			: ($ModDate_d=!2005-11-07!) & ($Developer_t="DB")
				Fnd_Tlbr_Button_Menu  // New method
				
				//MARK: 10 October
				
			: ($ModDate_d=!2005-10-04!) & ($Developer_t="ME")
				Fnd_Find_Display  // Added a hook for ASG's QueryPack component.
				Fnd_Sort_Display  // Added a hook for ASG's QueryPack component. Fixed the dumb parameter declaration problem.
				
			: ($ModDate_d=!2005-10-04!) & ($Developer_t="DB")
				// Form: Fnd_Find_Dialog/method  // More tweaking to get the resized objects to play well with 4D 2004.x.
				
			: ($ModDate_d=!2005-10-03!) & ($Developer_t="DB")
				Fnd_IO_DisplayRecord2  // Added support for the Wayne Stewart's LBSF component.
				
				//MARK: 09 September
				
			: ($ModDate_d=!2005-09-30!) & ($Developer_t="ME")
				Fnd_Menu_SortOrderEditor  // Added a hook for ASG's QueryPack component.
				
			: ($ModDate_d=!2005-09-28!) & ($Developer_t="ME")
				Fnd_Gen_SelectionChanged  // Added a call to AL_TBL_UpdateArea if the AL_TBL component is installed.
				Fnd_IO_DisplayTable2  // Updated to use the new AL_TBL and PowerTools components from Automated Solutions Group.
				
			: ($ModDate_d=!2005-09-23!) & ($Developer_t="DB")
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_DeleteGroupButton_i  // Restored the confirm dialog message that seems to have disappeared after the previous update.
				
			: ($ModDate_d=!2005-09-08!) & ($Developer_t="DB")
				// Fnd_Out_ConfigureList  // New method
				
			: ($ModDate_d=!2005-09-04!) & ($Developer_t="DB")
				Fnd_Out_SynchroniseSelection  // New method
				
			: ($ModDate_d=!2005-09-03!) & ($Developer_t="DB")
				Fnd_Out_ListBoxMethod  // New method
				
				//MARK: 08 August
				
			: ($ModDate_d=!2005-08-13!) & ($Developer_t="DB")
				Fnd_Menu_Init  // Added a call to the new Fnd_Menu_LoadMenuTitles routine.
				
			: ($ModDate_d=!2005-08-12!) & ($Developer_t="DB")
				Fnd_Date_EntryFilter  // Fixed a minor bug. Was assigning the start date to the real date.
				
				//MARK: 07 July
				
			: ($ModDate_d=!2005-07-31!) & ($Developer_t="DB")
				// Fnd_Menu_LoadMenuTitles  // New method
				
			: ($ModDate_d=!2005-07-22!) & ($Developer_t="DB")
				Fnd_IO_InputFormMethod  // Added a call to the new Fnd_aa_IO_InputFormMethod hook.
				Fnd_IO_OutputFormMethod  // Added a call to the new Fnd_aa_IO_OutputFormMethod hook.
				
			: ($ModDate_d=!2005-07-21!) & ($Developer_t="DB")
				// Form: Fnd_Dlg_OSX_Dialog/method  // Added code to move the static text objects out of the way if the entry field is visible.
				
			: ($ModDate_d=!2005-07-09!) & ($Developer_t="DB")
				Fnd_IO_UpdateToolbar  // Added some code to re-enable some buttons in case they were disabled by displaying the input form in
				//   the same process as the output form.
				// Form: Fnd_Find_Dialog/method  // More tweaking to get the resized objects to play well with 4D 2004.x.
				
				//MARK: 06 June
				
			: ($ModDate_d=!2005-06-22!) & ($Developer_t="DB")
				Fnd_Find_Display  // Moved the initialization of Fnd_Find_SearchString_t into the Find dialog's On Load phase.
				// Form: Fnd_Find_Dialog/method  // Moved the initialization of the Fnd_Find_SearchString_t here.
				
			: ($ModDate_d=!2005-06-02!) & ($Developer_t="DB")
				Fnd_Find_BestPopupSize  // Added a fix so that calculating the size for the Operators pop-up won't mess up the current element
				//   in the Field Names array.
				
			: ($ModDate_d=!2005-06-01!) & ($Developer_t="DB")
				Fnd_Find_Engine2  // Fixed a bad case test value. It was unable to search the selection for a Boolean set to False.
				Fnd_Find_Engine3  // Fixed a bad case test value. It was unable to search the selection for a Boolean set to False.
				
				//MARK: 05 May
				
			: ($ModDate_d=!2005-05-28!) & ($Developer_t="DB")
				Fnd_Dlg_FormAlert  // Updated to use the new Fnd_Wnd methods.
				Fnd_Find_Init  // Updated to use the new Fnd_Wnd methods.
				Fnd_IO_DisplayTable2  // Updated to use the new Fnd_Wnd methods.
				Fnd_IO_InputFormClose  // Updated to use the new Fnd_Wnd methods.
				Fnd_List_Editor  // Updated to use the new Fnd_Wnd methods.
				Fnd_Shell_SelectTable  // Updated to use the new Fnd_Wnd methods.
				Fnd_SqNo_EditGroup  // Updated to use the new Fnd_Wnd methods.
				Fnd_SqNo_Editor  // Updated to use the new Fnd_Wnd methods.
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_AddNumButton_i  // Updated to use the new Fnd_Wnd methods.
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_AutoFixButton_i  // Updated to use the new Fnd_Wnd methods.
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_AddGroupButton_i  // Updated to use the new Fnd_Wnd methods.
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_DeleteGroupButton_i  // Updated to use the new Fnd_Wnd methods.
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_EditGroupButton_i  // Updated to use the new Fnd_Wnd methods.
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_NamesList_i  // Updated to use the new Fnd_Wnd methods.
				
			: ($ModDate_d=!2005-05-19!) & ($Developer_t="DB")
				Fnd_Menu_DisableAll  // New method
				
			: ($ModDate_d=!2005-05-15!) & ($Developer_t="DB")
				Compiler_Fnd_Out  // New method
				Fnd_Dlg_CustomIcon  // New method
				Fnd_Out_Update  // New method
				Fnd_Dlg_Alert  // Removed the setting of the icon. It will now default to the icon set in Fnd_Dlg_Init.
				Fnd_Dlg_Confirm  // Removed the setting of the icon. It will now default to the icon set in Fnd_Dlg_Init.
				Fnd_Dlg_SetIcon  // Rewritten to save the Picture Library icon name rather than the number.
				// Form: Fnd_Dlg_OSX_Dialog/method  // Removed some unused assignments to the $maxWidth_i variable. Rewrote to use the icon picture library
				//   name rather than an icon number.
				
			: ($ModDate_d=!2005-05-13!) & ($Developer_t="DB")
				Fnd_Find_BestPopupSize  // New method
				Fnd_Find_Display  // Moved a few lines of code aorund to fix a problem with resetting the previously used field name.
				Fnd_Find_GetExtraWidth  // Now calls the new Fnd_Find_BestPopupSize method to figure out the best object sizes.
				Fnd_Find_SizeArrayObject  // Rewrite to call the new Fnd_Find_BestPopupSize instead of BEST OBJECT SIZE.
				// Form: Fnd_Find_Dialog/method  // Some of the MOVE OBJECT calls are no longer called when using 4D 2004.1.
				
			: ($ModDate_d=!2005-05-12!) & ($Developer_t="DB")
				Fnd_Dlg_Init  // Fixed some font information that didn't match the style sheets being used. Removed the
				//   Fnd_Dlg_IconNumber_i variable and replaced it with the new Fnd_Dlg_IconPictureName_t variable.
				Fnd_SqNo_Put2  // No longer displays an error message if the group name doesn't exist.
				
			: ($ModDate_d=!2005-05-10!) & ($Developer_t="DB")
				Fnd_Tlbr_Button_Add  // Changed the Fnd_Tlbr_ObjectStates_at array to a Boolean array named Fnd_Tlbr_ObjectEnabled_ab.
				Fnd_Tlbr_Button_Enabled  // Changed the Fnd_Tlbr_ObjectStates_at array to a Boolean array named Fnd_Tlbr_ObjectEnabled_ab.
				Fnd_Tlbr_Button_OnClicked  // Removed the unused If statement after the EXECUTE.
				Fnd_Tlbr_Button_OnShortcut  // Changed the Fnd_Tlbr_ObjectStates_at array to a Boolean array named Fnd_Tlbr_ObjectEnabled_ab.
				Fnd_Tlbr_Button_Remove  // Changed the Fnd_Tlbr_ObjectStates_at array to a Boolean array named Fnd_Tlbr_ObjectEnabled_ab.
				Fnd_Tlbr_FormMethod  // Changed the Fnd_Tlbr_ObjectStates_at array to a Boolean array named Fnd_Tlbr_ObjectEnabled_ab.
				Fnd_Tlbr_Init  // Changed the Fnd_Tlbr_ObjectStates_at array to a Boolean array named Fnd_Tlbr_ObjectEnabled_ab.
				Fnd_Tlbr_Object_Draw  // Changed the Fnd_Tlbr_ObjectStates_at array to a Boolean array named Fnd_Tlbr_ObjectEnabled_ab.
				Fnd_Tlbr_UpdateButtons  // Removed the references to the unused references to the Fnd_Tlbr_ObjectStates_at array.
				
				//MARK: 04 April
				
			: ($ModDate_d=!2005-04-27!) & ($Developer_t="DB")
				Fnd_Reg_BuyNowURL  // New method
				Fnd_Reg_GetUserName  // New method
				Fnd_Reg_LoadRegistrationRecord  // New method
				Fnd_Reg_RegistrationDialog  // New method - Should not use Fnd_Host_ExecuteFormula since the form Fnd_Reg_RegisterDialog in the
				//   component now - fix by - Barclay Barry on Nov 18, 2009
				Fnd_List_Editor  // Changed the Fnd_Pref_SetWindow call to Fnd_Wnd_SavePosition so the List component remains optional.
				
			: ($ModDate_d=!2005-04-25!) & ($Developer_t="DB")
				Fnd_Out_Init  // New method
				Fnd_Out_UpdateToolbar  // New method
				
			: ($ModDate_d=!2005-04-24!) & ($Developer_t="DB")
				Fnd_Reg_DemoDays  // New method
				Fnd_Reg_SaveRecord  // New method - Note by Gary Boudreaux on Dec 22, 2008 NOTE: does this method need to check for deleted
				//   fields?
				Fnd_Reg_VerifyRecord  // New method
				
			: ($ModDate_d=!2005-04-23!) & ($Developer_t="DB")
				Fnd_Reg_SetSecretKey  // New method
				Fnd_Wnd_CloseBox  // New method
				Fnd_Wnd_Position  // New method
				Fnd_Wnd_Title  // New method
				Fnd_Wnd_Type  // New method
				Fnd_List_CommandDialog  // Updated to use the new Fnd_Wnd_Type method.
				Fnd_List_EditOne2  // Updated to use the new Fnd_Wnd methods.
				Fnd_Wnd_Init  // Sets the default window title, type, and position to values that can be tested  ` for in other
				//   components. Modified on March 2, 2006 by Jack Delay Setup handling for multi-screen Mac systems (see
				//   also Fnd_Wnd_MoveOnScreen & Compiler_Fnd_Wnd)
				Fnd_Wnd_OpenFormWindow  // Now detects if the window type hasn't been set, and sets default value.
				Fnd_Wnd_OpenWindow  // Now detects if the title, type, or position hasn't been set, and sets default values.
				
			: ($ModDate_d=!2005-04-22!) & ($Developer_t="DB")
				Fnd_IO_DisplayRecord2  // This method will now display the record even if it's in read-only mode. Updated to use the new
				//   Fnd_Wnd methods.
				Fnd_IO_DisplayRecord3  // This method will now display the record even if it's in read-only mode.
				
			: ($ModDate_d=!2005-04-14!) & ($Developer_t="DB")
				Fnd_Tlbr_SetVariables  // Added support for the new Prefs style toolbar.
				
			: ($ModDate_d=!2005-04-13!) & ($Developer_t="DB")
				Fnd_Bttn_MakeCrntBackground  // New method
				Fnd_Bttn_GetPicture  // Added the new "variation" parameter to support Pref buttons.
				Fnd_Bttn_GetPictureName
				Fnd_Bttn_GetSizedIconName  // Added support for the Pref style toolbar button.
				Fnd_Bttn_MakeBackground  // Removed the call to Fnd_Bttn_CreateBackgrounds. It's being done elsewhere.
				Fnd_Bttn_MakeButton  // Added the new "variation" parameter to support "Prefs" buttons.
				Fnd_Bttn_SetBackgroundPict
				Fnd_Bttn_SetVariables  // Added support for setting the "current" background images.
				Fnd_Bttn_Style  // Added support for the new "Prefs" button style.
				Fnd_Date_CalendarSetDate
				Fnd_Date_EntryFilter
				Fnd_Tlbr_Style  // Supports the new Prefs toolbar style.
				Fnd_Tlbr_UpdateBackground  // Added support for the new "Prefs" toolbar style. v5.2 091023 - Barclay Berry fix for resizing window
				//   losing display
				
			: ($ModDate_d=!2005-04-12!) & ($Developer_t="DB")
				Fnd_Tlbr_CurrentButton  // New method
				
			: ($ModDate_d=!2005-04-10!) & ($Developer_t="DB")
				Fnd_Text_Base64ToText  // New method
				Fnd_Text_DecodeBase64Blob  // New method - Based on code submitted to 4DToday.com by Peter Bozek.
				Fnd_Text_EncodeBase64Blob  // New method - Based on code submitted to 4DToday.com by Peter Bozek.
				Fnd_Text_TextToBase64  // New method
				Fnd_Text_DecodeBase64Blob
				Fnd_Text_EncodeBase64Blob
				
			: ($ModDate_d=!2005-04-05!) & ($Developer_t="DB")
				Fnd_List_AddButton  // New method
				Fnd_List_Init  // Initializes the new Choice List button variable.
				// Form: Fnd_List_ChoiceList/method  // Added support for the optional New button.
				
				//MARK: 03 March
				
			: ($ModDate_d=!2005-03-30!) & ($Developer_t="DB")
				Fnd_Date_ISOtoTime  // Now this routine can handle a time-only value too: hh:mm:ss
				
			: ($ModDate_d=!2005-03-27!) & ($Developer_t="DB")
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_CalendarNextButtonMac  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_CalendarNextButtonWin  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_CalendarPrevButtonMac  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_CalendarPrevButtonWin  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_CalendarTodayButton_i  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton5_i1  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton6_i1  // New method
				// Form: Fnd_Date_CalendarPopup/method
				
			: ($ModDate_d=!2005-03-26!) & ($Developer_t="DB")
				Fnd_Date_Calendar
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_CalendarDayCell
				
			: ($ModDate_d=!2005-03-22!) & ($Developer_t="DB")
				Fnd_Tlbr_FormMethod  // The toolbar background now gets redrawn on all resizes with 4D 2004.
				
			: ($ModDate_d=!2005-03-21!) & ($Developer_t="DB")
				// Form: Fnd_Dlg_MessageDialog/method  // Now calls the Fnd_Gen_QuitNow function to see if we're trying to quit 4D.
				
			: ($ModDate_d=!2005-03-13!) & ($Developer_t="DB")
				Fnd_Tlbr_Button_Position  // New method
				
			: ($ModDate_d=!2005-03-07!) & ($Developer_t="DB")
				Fnd_Tlbr_UpdateButtons  // I was passing the button type as the third parameter to two routines that didn't expect a third
				//   parameter. This has been fixed.
				
			: ($ModDate_d=!2005-03-06!) & ($Developer_t="DB")
				Fnd_RegG_Format  // New method
				Fnd_RegG_Info  // New method
				Fnd_RegG_Init  // New method
				Fnd_Reg_BuyNowButton  // New method
				Fnd_Reg_Format  // New method
				Fnd_Reg_Info  // New method
				Fnd_Text_TextToMD5  // New method
				
				//MARK: 02 February
				
			: ($ModDate_d=!2005-02-27!) & ($Developer_t="DB")
				Fnd_Find_GetExtraWidth  // New method
				Fnd_Gen_GetArrayWidth  // New method
				Fnd_IO_DisplayRecord  // We now must always create a set containing the current selection since we don't know whether or not
				//   the receiving process will want it. New records are now given a unique name so we can create more
				//   than one at a time.
				Fnd_IO_DisplayRecord2  // Made a change to fix a problem with the named selection we pass from the calling process. We no
				//   longer use the output form's selection if we're adding a new record.
				// Form: Fnd_Find_Dialog/method  // Removed the call to Fnd_Find_ResizeWindow. Changed the Fnd_Gen_SizeArrayObject calls to
				//   Fnd_Find_SizeArrayObject calls.
				
			: ($ModDate_d=!2005-02-23!) & ($Developer_t="DB")
				Fnd_IO_DisplayRecord2  // Added additional support for the Grid component.
				Fnd_IO_DisplayRecord3  // Added additional support for the Grid component. Now updates the Window menu after returning from
				//   the input form.
				Fnd_IO_MultiWindow  // Changed the IP var to a process var so this setting is now for the current process, not for all
				//   processes.
				Fnd_Loc_Info  // Updated the version number to 4.1.
				Fnd_Prnt_Info  // Updated the version number to 4.1.
				Fnd_Sort_Info  // Updated the version number to 4.1.
				Fnd_VS_Info  // Updated the version number to 4.1.
				
			: ($ModDate_d=!2005-02-22!) & ($Developer_t="DB")
				Fnd_IO_DisplayTable2  // We now setup the toolbar here rather than in the output form's On Load phase.
				
			: ($ModDate_d=!2005-02-20!) & ($Developer_t="DB")
				Fnd_Bttn_CreateButton  // New method
				
			: ($ModDate_d=!2005-02-19!) & ($Developer_t="DB")
				Fnd_Wnd_GetNextStackElement  // Now uses a semaphore when accessing the IP arrays.
				Fnd_Wnd_Init  // Added a variable to hold a new semaphore name.
				
			: ($ModDate_d=!2005-02-15!) & ($Developer_t="DB")
				Fnd_SqNo_IDFieldPtr  // We no longer bother calling the Virtual Structure component to display the BugAlert.
				
			: ($ModDate_d=!2005-02-14!) & ($Developer_t="DB")
				Fnd_Dlg_FormAlert  // Now clears the Window component's "use saved position" attribute before displaying the dialog.
				
			: ($ModDate_d=!2005-02-13!) & ($Developer_t="DB")
				Fnd_VS_HandleError  // New method
				Fnd_VS_AddTable  // Added some code to deal with problem characters in the names of deleted tables.
				Fnd_VS_Init  // Added error handling to present a better error message for 4D 2004's strict naming rules.
				
			: ($ModDate_d=!2005-02-08!) & ($Developer_t="DB")
				Fnd_Out_AddField  // New method
				Fnd_Out_PickOutputColumns  // New method
				
				//MARK: 01 January
				
			: ($ModDate_d=!2005-01-30!) & ($Developer_t="DB")
				Fnd_Art_About  // Tweaked the window title behavior a little more.
				Fnd_Gen_ComponentAvailable  // This routine no longer changes the value of 4D's Error variable.
				Fnd_Gen_ComponentData  // Now also returns an array of the latest know version numbers.
				Fnd_Gen_ComponentInfo  // This routine no longer changes the value of 4D's Error variable.
				Fnd_Gen_PlugInAvailable  // This routine no longer changes the value of 4D's Error variable.
				Fnd_IO_UpdateToolbar  // Removed some code here that's now handled by the Fnd_Tlbr_FormMethod routine. Changed the
				//   Fnd_Tlbr_Button_Enabled_Set calls to use the new Fnd_Tlbr_Button_Enabled name.
				Fnd_Menu_Window_Add  // Now calls the Fnd_Wnd_SendCloseRequests if the Fnd_Wnd component is available.
				Fnd_Pref_LoadPrefs  // This routine no longer changes the value of 4D's Error variable.
				
			: ($ModDate_d=!2005-01-28!) & ($Developer_t="DB")
				Fnd_FCS_ResizeDesignWindows  // New method
				
			: ($ModDate_d=!2005-01-27!) & ($Developer_t="DB")
				Fnd_Tlbr_Clear  // New method
				Fnd_Tlbr_Redraw  // New method
				
			: ($ModDate_d=!2005-01-26!) & ($Developer_t="DB")
				Fnd_Tlbr_UpdateBackground  // New method
				
			: ($ModDate_d=!2005-01-25!) & ($Developer_t="DB")
				Fnd_IO_AddMultipleRecords  // New method
				Fnd_IO_DisplayRecord3  // Modified so multiple new records will be added if Fnd_IO_AddMultipleRecords_b is True.
				
			: ($ModDate_d=!2005-01-24!) & ($Developer_t="DB")
				Fnd_Bttn_GetSizedIconName  // New method
				
			: ($ModDate_d=!2005-01-16!) & ($Developer_t="DB")
				Fnd_Bttn_Platform  // New method
				Fnd_Bttn_Style  // New method
				Fnd_Tlbr_Platform  // New method
				Fnd_Tlbr_SetVariables  // New method
				Fnd_Tlbr_Style  // New method
				
			: ($ModDate_d=!2005-01-15!) & ($Developer_t="DB")
				Fnd_Dlg_Display  // This routine new gets the window position from the Fnd_Wnd component rather than from a Fnd_Dlg
				//   process variable.
				Fnd_Dlg_FormAlert  // Now calls Fnd_Wnd_OpenWindow rather than Fnd_Gen_CenterWindow.
				Fnd_Dlg_MessageOpen  // Removed the window title related variables.  Now passes the window title as a parameter.  Gets the
				//   window title from the Fnd_Wnd component.
				Fnd_Dlg_MessageOpen2  // Now expects the window title to be passed as a parameter.
				Fnd_Find_Display  // Moved the window setting commands into the Fnd_Init method so they can be overridden by the
				//   developer before calling this command.
				Fnd_Find_Init  // Moved the window setting commands from the Fnd_Find_Display method to here so they can be overridden
				//   by the developer.
				Fnd_IO_InputFormClose  // Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition.
				Fnd_List_Editor  // Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition when displaying alerts and confirms.
				Fnd_List_UpdateStructureLists  // Displays the Updating Lists message only if there are lists to update. Displays the message for an
				//   addtional 2 seconds so it can be read.
				Fnd_Pref_Alert  // Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition.
				Fnd_SqNo_EditGroup  // Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition when displaying alerts and confirms.
				Fnd_Wnd_Info  // Added an option to get the window position and title variable values.
				Fnd_Wnd_OpenWindow  // If the position has been set to Fnd_Wnd_MacOSXSheet, and we're using 4D 2004, then we'll change the
				//   window type to 33, which is 4D 2004's Sheet form window constant value. Now uses a semaphore when
				//   accessing the IP arrays.
				// Form: Fnd_Art_StartupDialog/method  // Now truncates the copyright date at the first carriage return.
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_AddNumButton_i  // Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition.
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_AutoFixButton_i  // Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition when displaying alerts and confirms.
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_DeleteGroupButton_i  // Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition when displaying alerts and confirms.
				
			: ($ModDate_d=!2005-01-09!) & ($Developer_t="DB")
				Fnd_Bttn_MakeBackground  // Now gets the width of the endcaps here dynamically rather than from variables.
				Fnd_Bttn_SetVariables  // Changed the possible style names to Auto, Windows, Macintosh, and Small.
				Fnd_Tlbr_Init  // Changed the default toolbar style name to "Default". Moved the initialization of the
				//   Fnd_Tlbr_PlatformName_t variable to the Fnd_Tlbr_StyleName method.
				
			: ($ModDate_d=!2005-01-08!) & ($Developer_t="DB")
				Fnd_IO_ToolbarIconGroup  // New method
				Fnd_Bttn_GetIcon  // Added the second parameter to specify the icon state to return.
				Fnd_Bttn_MakeIconPicture
				Fnd_IO_SetupToolbar  // Now sets the toolbar icon group.
				// Fnd_Out_SetupToolbar  // Now sets the toolbar icon group.
				
			: ($ModDate_d=!2005-01-07!) & ($Developer_t="DB")
				Fnd_Date_DateAndTimeToISO  // New method
				Fnd_Date_ISOtoDate  // New method
				Fnd_Date_ISOtoTime  // New method
				
			: ($ModDate_d=!2005-01-06!) & ($Developer_t="DB")
				Fnd_IO_DisplayNavButtons  // New method
				Fnd_Tlbr_Button_Method  // New method
				Fnd_Tlbr_Button_Remove  // New method - Toolbar Component - © mitchenall.com 2002
				Fnd_IO_DisplayRecord  // Changed <>Fnd_IO_DisplayNavButtons_b to Fnd_IO_DisplayNavButtons_b. Changed <>Fnd_IO_MultiWindow_b
				//   to a process variable.
				Fnd_IO_DisplayRecord2  // Changed <>Fnd_IO_DisplayNavButtons_b to Fnd_IO_DisplayNavButtons_b. Modified so multiple new records
				//   will be added if Fnd_IO_AddMultipleRecords_b is True. Changed a call to Fnd_Rec_Alert to
				//   Fnd_Dlg_Alert.
				Fnd_IO_Init  // Changed <>Fnd_IO_DisplayNavButtons_b to Fnd_IO_DisplayNavButtons_b. Added the new
				//   Fnd_IO_ToolbarStyleName_t variable. Added initialization of the new Fnd_IO_AddMultipleRecords_b
				//   variable. Changed <>Fnd_IO_MultiWindow_b to a process variable.
				Fnd_IO_InputDrawButtons  // Changed <>Fnd_IO_DisplayNavButtons_b to Fnd_IO_DisplayNavButtons_b. Modified:
				Fnd_IO_InputFormResize  // Changed <>Fnd_IO_DisplayNavButtons_b to Fnd_IO_DisplayNavButtons_b. Modification : Vincent
				//   TOURNIER(12/14/11) use BEST OBJECT SIZE to size the renamed buttons properly Modification by John
				//   Craig November 27, 2012: to set minimum size of Cancel and Save buttons
				Fnd_Tlbr_Button_Icon  // Changed the method name from Fnd_Tlbr_Button_Icon_Set. Added a call to Fnd_Tlbr_Init and updated the
				//   variable names. Now returns the icon name, and made the second parameter optional. No longer
				//   complains if the button name isn't found. Modifies the icon name to include the proper size for the
				//   current toolbar style.
				Fnd_Tlbr_Button_Shortcut
				
			: ($ModDate_d=!2005-01-03!) & ($Developer_t="DB")
				Fnd_Nav_Display  // Now uses the window reference returned by the 'Open window' function instead of using the 'Frontmost
				//   window' function.
				
			: ($ModDate_d=!2005-01-01!) & ($Developer_t="DB")
				Fnd_Shell_SelectTable  // The list of tables is now sorted alphabetically.
				
		End case 
		
	: (Year of($ModDate_d)=2004)
		//MARK:- 2004
		Case of 
				//MARK: 12 December
				
			: ($ModDate_d=!2004-12-28!) & ($Developer_t="DB")
				Fnd_Data_Info  // Updated the version number to 4.0.5.
				Fnd_Loc_Info  // Updated the version number to 4.0.5.
				Fnd_Text_Info  // Updated the version number to 4.0.5.
				
			: ($ModDate_d=!2004-12-27!) & ($Developer_t="DB")
				Fnd_Art_Info  // New method
				Fnd_Bttn_Info  // New method
				Fnd_Cmpt_Info  // New method
				Fnd_Date_Info  // New method
				Fnd_Dlg_Info  // New method
				Fnd_Find_Info  // New method
				Fnd_Gen_Info  // New method
				Fnd_IO_Info  // New method
				Fnd_List_Info  // New method
				Fnd_Log_Enable  // New method
				Fnd_Log_Info  // New method
				Fnd_Menu_Info  // New method
				Fnd_Nav_Info  // New method
				Fnd_Pref_Info  // New method
				Fnd_Prnt_Info  // New method
				Fnd_Pswd_Info  // New method
				Fnd_Rec_Info  // New method
				Fnd_Shell_Info  // New method
				Fnd_Sort_Info  // New method
				Fnd_SqNo_Info  // New method
				Fnd_Tlbr_Info  // New method
				Fnd_VS_Info  // New method
				Fnd_Wnd_Info  // New method
				Fnd_Art_Init  // Moved the version number to the new Fnd_Art_Info method.
				Fnd_Bttn_Init  // Moved the version number to the new Fnd_Bttn_Info method.
				Fnd_Cmpt_Init  // Moved the version number to the new Fnd_Cmpt_Info method.
				Fnd_Data_Init  // Moved the version number to the Fnd_Data_Info method.
				Fnd_Date_Init  // Moved the version number to the new Fnd_Date_Info method.
				Fnd_Find_Init  // Moved the version number to the new Fnd_Find_Info method.
				Fnd_Gen_Init  // Moved the version number to the new Fnd_Gen_Info method.
				Fnd_IO_Init  // Moved the version number to the new Fnd_IO_Info method.
				Fnd_Loc_Init  // Removed the version number, since it's handled by the Fnd_Loc_Info method.
				Fnd_Menu_Init  // Moved the version number to the new Fnd_Menu_Info method.
				Fnd_Nav_Init  // Moved the version number to the new Fnd_Nav_Info method.
				Fnd_Pref_Init  // Moved the version number to the new Fnd_Pref_Info method.
				Fnd_Prnt_Init  // Moved the version number to the new Fnd_Prnt_Info method.
				Fnd_Pswd_Init  // Moved the version number to the new Fnd_Pswd_Info method.
				Fnd_Rec_Init  // Moved the version number to the new Fnd_Rec_Info method.
				Fnd_Shell_Init  // Moved the version number to the new Fnd_Shell_Info method.
				Fnd_Sort_Init  // Moved the version number to the new Fnd_Sort_Info method.
				Fnd_SqNo_Init  // Moved the version number to the new Fnd_SqNo_Info method.
				Fnd_Text_Init
				Fnd_Tlbr_Init  // Moved the version number to the new Fnd_Tlbr_Info method.
				Fnd_VS_Init  // Moved the version number to the new Fnd_VS_Info method.
				Fnd_Wnd_Init  // Moved the version number to the new Fnd_Wnd_Info method.
				
			: ($ModDate_d=!2004-12-26!) & ($Developer_t="DB")
				Fnd_Dlg_Init  // Updated the version number to 4.0.5 (skipped 4.0.4). Changed the font style for Mac OS X dialogs
				//   from bold to plain. Moved the version number to the new Fnd_Dlg_Info method.
				Fnd_Dlg_MessageOpen  // Now sets <>Fnd_Dlg_ProgAborted_b to False before launching the new process.
				Fnd_Menu_Window_Update  // The "Close All Windows" menu item no longer disappears when more windows are open than the menu
				//   supports.
				
			: ($ModDate_d=!2004-12-16!) & ($Developer_t="DB")
				Fnd_Prnt_LabelEditor  // Added a call to AUTOMATIC RELATIONS before displaying the label editor.
				Fnd_Prnt_QuickReportEditor  // Added a call to AUTOMATIC RELATIONS before displaying the report editor.
				
			: ($ModDate_d=!2004-12-12!) & ($Developer_t="DB")
				Fnd_Gen_ComponentData  // Now tries to use each component's _Info method if it exists.
				Fnd_Gen_ComponentInfo  // Now returns Component Did Not Respond if the component doesn't have an _Info method.
				
			: ($ModDate_d=!2004-12-11!) & ($Developer_t="DB")
				Fnd_IO_DisplayRecord2  // The input window now remembers its position.
				Fnd_Shell_Quitter  // Now calls QUIT 4D if we're using 4D Runtime or 4D Runtime Classic.
				Fnd_Wnd_OpenWindow  // When opening a window based on a preference position, the window will be stacked if there's already
				//   a window in that position. This component should now compile without the presense of the Fnd_Pref
				//   component.
				
			: ($ModDate_d=!2004-12-10!) & ($Developer_t="DB")
				Fnd_IO_DisplayRecord3  // We now save and restore the output window title here. The last record viewed by the user is now
				//   highlighted in the output list.
				Fnd_IO_OutputFormMethod  // We no mess with the window title. This is now handled in the Fnd_IO_DisplayRecord3 method.
				
			: ($ModDate_d=!2004-12-05!) & ($Developer_t="DB")
				Fnd_Pref_Display  // Moved the call to Fnd_Pref_Init into the new process. Now compiles without the Windows component.
				Fnd_Wnd_OpenWindow  // Opening a window from preferences now works properly with a fixed size window.
				
				//MARK: 11 November
				
			: ($ModDate_d=!2004-11-27!) & ($Developer_t="DB")
				Fnd_Msg_BackgroundProcess  // New method
				Fnd_Msg_Broadcast  // New method
				Fnd_Msg_Get  // New method
				Fnd_Msg_GetParameter  // New method
				Fnd_Msg_Init  // New method
				Fnd_Msg_PackParameters  // New method
				Fnd_Msg_QuitBackgroundProcess  // New method
				Fnd_Msg_Send  // New method
				
			: ($ModDate_d=!2004-11-23!) & ($Developer_t="DB")
				Fnd_Loc_Editor  // Now compiles without the Fnd_Shell component.
				
			: ($ModDate_d=!2004-11-22!) & ($Developer_t="DB")
				// Form: Fnd_Sort_Dialog/method  // The Fnd_Loc component is no longer required.
				
			: ($ModDate_d=!2004-11-19!) & ($Developer_t="DB")
				Fnd_Sort_Display  // Fixed a problem (4D bug I think) that causes 4D to crash when sorting on a text field.
				
			: ($ModDate_d=!2004-11-09!) & ($Developer_t="DB")
				Fnd_IO_DisplayTable2  // Updated the window position preference name to include "Fnd_IO:". We no longer save the window
				//   title. This is now handled in the Fnd_IO_DisplayRecord3 method.
				Fnd_Nav_Display  // Modified the preference name slightly. Didn't release an update just for this.
				Fnd_Pref_GetText  // Fixed a bug that caused this routine to set the value to the default value if it was already
				//   existed, rather than if it didn't exist.
				Fnd_Sort_Display  // The Fnd_VS component is now optional.
				Fnd_SqNo_Editor  // Updated the window position preference name to include "Fnd_SqNo:".
				
			: ($ModDate_d=!2004-11-08!) & ($Developer_t="DB")
				Fnd_Sort_PrefsGet  // New method
				Fnd_Pref_SaveLocalPrefs  // Fixed a bug that could cause a preference item with no name to be saved to the file.
				// Form: Fnd_Sort_Dialog/method  // Uses the sort field stored to the user's preferences file if another field wasn't specified. The
				//   Fnd_VS component is now optional.
				
			: ($ModDate_d=!2004-11-06!) & ($Developer_t="DB")
				Fnd_Find_PrefsGet  // New method
				Fnd_Find_PrefsPut  // New method
				Fnd_Sort_PrefsPut  // New method
				Fnd_Find_Display  // Now saves and retrieves information from preferences if possible.
				Fnd_Pref_SetValue  // Added a test so we'll ignore preferences with blank names.
				// Form: Fnd_Find_Dialog/method  // Now tries to use the last operator value stored in the prefs file.
				
			: ($ModDate_d=!2004-11-03!) & ($Developer_t="DB")
				Fnd_IO_InputFormClose  // Added support for the new Fnd_aa_IO_InputFormButton hook.
				
				//MARK: 10 October
				
			: ($ModDate_d=!2004-10-01!) & ($Developer_t="DB")
				Fnd_Data_EmailAddressError  // Changed the variable names to follow the Foundation naming conventions. No longer returns an error
				//   if the email address is blank. Now checks to make sure there's a period in the domain name.
				Fnd_Data_FormatWebURL  // Fixed some dumb bugs. Now formats FTP and other non-http URLs properly.
				
				//MARK: 09 September
				
			: ($ModDate_d=!2004-09-27!) & ($Developer_t="DB")
				Fnd_Date_MonthName  // Fixed a stupid error that caused this routine to always return "Error."
				
			: ($ModDate_d=!2004-09-22!) & ($Developer_t="DB")
				Fnd_IO_GetWindowTitle  // Added a space after the window title so we can check for it in the Fnd_IO_InputFormMethod method.
				
			: ($ModDate_d=!2004-09-21!) & ($Developer_t="DB")
				Fnd_IO_DisplayRecord  // Made a bunch of modifications so we can pass a named selection to the new process that displays the
				//   input form.
				
			: ($ModDate_d=!2004-09-20!) & ($Developer_t="DB")
				Fnd_IO_InputDrawButtons  // New method
				Fnd_IO_InputFormResize  // New method
				Fnd_IO_InputFormMethod  // Broke the resize code into another method so it can also be called in the On Load event for 4D 2004.
				Fnd_IO_SetupToolbar
				// Fnd_Out_SetupToolbar
				
			: ($ModDate_d=!2004-09-16!) & ($Developer_t="DB")
				Fnd_VS_Init  // Updated the version number to 4.0.4.
				Fnd_VS_UseNameLists  // Fixed a minor bug in the code. Cannot call LIST TO ARRAY to get info from the Host database lists
				//   wwn - (10/16/09) Fixed problems with deleted Tables/Fields wwn - (12/07/09) and (12/09/09)
				
			: ($ModDate_d=!2004-09-10!) & ($Developer_t="DB")
				Fnd_IO_DisplayTable2  // Now we stick the window title into a process variable, so we can use it again (and again, and again)
				//   from Fnd_IO_OutputFormMethod.
				Fnd_IO_OutputFormMethod  // Now we set the window title in the On Header event, since we may be coming back from an input form
				//   in this same menu. This method now moves two invisible buttons offscreen. They trap the Enter key
				//   and Command-Period to prevent these keys from closing the output window. This is so cheating. We
				//   shouldn't mess with Fnd_Tlbr variables like this. But it's just not worth writing a protected method
				//   to do this properly. I may end
				
			: ($ModDate_d=!2004-09-09!) & ($Developer_t="DB")
				Fnd_IO_MultiWindow  // New method
				Fnd_IO_Init  // Added initialization of the new <>Fnd_IO_MultiWindow_b variable. Added initialization of the new
				//   <>Fnd_IO_DisplayNavButtons_b variable.
				Fnd_IO_InputFormMethod  // Added code to place the navigation buttons. Now we always set the window title in the On Load phase
				//   if we're in single-window mode.
				
			: ($ModDate_d=!2004-09-04!) & ($Developer_t="DB")
				Fnd_Dlg_MessageOpen2  // The <>Fnd_Dlg_ProgFrom_i and <>Fnd_Dlg_ProgTo_i variables are now reset to 0 after closing the
				//   window.
				
				//MARK: 08 August
				
			: ($ModDate_d=!2004-08-23!) & ($Developer_t="DB")
				Fnd_IO_InputFormClose  // No longer checks to make sure the Fnd_Wnd component is installed before calling
				//   Fnd_Wnd_CancelCloseAll, since the component is required.
				
			: ($ModDate_d=!2004-08-20!) & ($Developer_t="DB")
				Fnd_List_OnExit  // Fixed a bug. Now the Text without length constant is passed when calling TEXT TO BLOB.
				
			: ($ModDate_d=!2004-08-02!) & ($Developer_t="DB")
				Fnd_Gen_ButtonText  // Parameters 4-N are now used to pass pointers to other form objects that should be moved if the
				//   button is resized. Deleted the Fnd_Loc version of this routine.
				Fnd_IO_InputFormMethod  // Changed the Fnd_Loc_ButtonText calls to Fnd_Gen_ButtonText calls, since the Fnd_Loc_ButtonText
				//   method no longer exists.
				Fnd_Shell_OnStartup  // Added the missing call to Fnd_List_OnStartup.
				// Form: Fnd_Dlg_OSX_Dialog/method  // The Fnd_Gen_ButtonText calls now moves the Cancel button directly.
				// Form: Fnd_Find_Dialog/method  // The Fnd_Gen_ButtonText calls now moves the Cancel button directly.
				// Form: Fnd_List_ChoiceList/method  // The Fnd_Gen_ButtonText calls now moves the Cancel button directly.
				// Form: Fnd_List_EditOne/method  // The Fnd_Gen_ButtonText calls now moves the Cancel button directly.
				// Form: Fnd_List_Editor/method  // The Fnd_Gen_ButtonText calls now moves the Delete and Sort buttons directly.
				// Form: Fnd_Sort_Dialog/method  // Now lets the Fnd_Gen_ButtonText handle moving the Cancel button.
				// Form: Fnd_SqNo_EditGroup/method  // The Fnd_Gen_ButtonText calls now moves the Cancel button directly.
				
				//MARK: 07 July
				
			: ($ModDate_d=!2004-07-01!) & ($Developer_t="DB")
				Fnd_Nav_Add  // New method
				Fnd_Nav_Delete  // New method
				Fnd_Nav_UpdateColors  // New method
				Fnd_Nav_WindowHeight  // New method
				Fnd_Nav_WindowWidth  // New method
				Fnd_Art_About  // The window title is now set only if it's shorter than 20 characters.
				Fnd_Nav_AddButtonMethod  // This method can now be called to update the palette while it's displayed.
				Fnd_Nav_AddButtonTable  // This method can now be called to update the palette while it's displayed. The Virtual Structure
				//   component is now called only if it's availble.
				Fnd_Nav_ButtonMethod  // Fnd_IO_DisplayTable is now called via EXECUTE so this component will compile even if the IO
				//   component isn't available.
				// Form: Fnd_Nav_Palette/method  // Added the On Outside Call test to check for updates. Added support for colors.
				
				//MARK: 06 June
				
			: ($ModDate_d=!2004-06-29!) & ($Developer_t="DB")
				Fnd_Gen_ComponentInfo  // If "Fnd_Loc" and "language" are passed, this routine now returns "EN" if the Localization component
				//   isn't installed.
				
			: ($ModDate_d=!2004-06-26!) & ($Developer_t="DB")
				Fnd_IO_UpdateToolbar  // Made a change to support the Grid component. Changed from a Private to a Protected method for the
				//   Grid component.
				
			: ($ModDate_d=!2004-06-25!) & ($Developer_t="DB")
				Fnd_Bttn_Init  // Updated to version 4.0.3.
				
			: ($ModDate_d=!2004-06-16!) & ($Developer_t="DB")
				Fnd_IO_InputFormMethod  // Localized the Save can Cancel buttons. Now tests to see if the record is locked, and if it is an
				//   alert is displayed.
				Fnd_List_EditOne  // Localized the error message.
				Fnd_List_ListToRecord  // Localized the error message.
				Fnd_List_RecordLoaded  // Localized the Waiting for Record message.
				Fnd_Prnt_Init  // Updated the version number to version 4.0.3.
				Fnd_Prnt_LabelEditor  // Localized the error message.
				Fnd_Prnt_QuickReportEditor  // Localized the error message.
				Fnd_SqNo_IsInDesignGroup  // Localized the "Designer" current user name. Simplified the Case statement by using wildcards.
				
			: ($ModDate_d=!2004-06-13!) & ($Developer_t="DB")
				Fnd_Loc_Editor_ArrayToList  // New method
				Fnd_Loc_ListToArray  // New method
				Fnd_Shell_ExcludeFromQuit  // Removed the call to Fnd_Shell_Init.
				
			: ($ModDate_d=!2004-06-12!) & ($Developer_t="DB")
				Fnd_Loc_Editor_LoadModules  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorImportButton_i  // New method
				
			: ($ModDate_d=!2004-06-11!) & ($Developer_t="DB")
				Fnd_Loc_Editor  // New method
				Fnd_Loc_Editor_ClickOnCodesList  // New method
				Fnd_Loc_Editor_ClickOnGroupList  // New method
				Fnd_Loc_Editor_ClickOnModsList  // New method
				Fnd_Loc_Editor_EditorClosed  // New method
				Fnd_Loc_Editor_SaveList  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorAddCodeButton_i  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorAddGroupButton_i  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorAddModuleButton_i  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorCodes_at  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorDeleteCodeButton_  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorDeleteGroupButton  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorDeleteModButton_i  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorGroupName_t  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorGroups_at  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorLookupCode_t  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorModuleName_t  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorModules_at  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorStringEN_t  // New method
				// Form: Fnd_Loc_Editor/Fnd_Loc_EditorStringXX_t  // New method
				// Form: Fnd_Loc_Editor/method  // New method
				// Form: Fnd_Loc_Editor/◊Fnd_Loc_EditorExportButton_i  // New method
				
			: ($ModDate_d=!2004-06-07!) & ($Developer_t="DB")
				Fnd_VS_CreateNameLists  // New method
				Fnd_VS_UseNameLists  // New method
				Fnd_Shell_Init  // Updated to version 4.0.3. Added special handling for the <>Fnd_Shell_NoQuitProcessNames_at array.
				
			: ($ModDate_d=!2004-06-02!) & ($Developer_t="DB")
				Fnd_Menu_UpdateResources  // New method
				// Form: Fnd_Dlg_OSX_Dialog/method  // Fixed a bug that caused the Cancel button to move the wrong way if the OK button was resized due to
				//   localization.
				// Form: Fnd_List_ChoiceList/method  // Fixed a bug that caused the Cancel button to move the wrong way if the OK button was resized due to
				//   localization.
				// Form: Fnd_List_Editor/method  // Localized the dialog.
				
				//MARK: 05 May
				
			: ($ModDate_d=!2004-05-30!) & ($Developer_t="DB")
				Fnd_Dlg_Init  // Updated the version number to 4.0.3.
				Fnd_Find_Display  // Changed the Fnd_Loc_GetString calls to Fnd_Gen_GetString calls.
				Fnd_Find_Init  // Updated the version to 4.0.3. Removed the component check for "Fnd_Loc".
				Fnd_Gen_GetString  // Now handles the same optional parameters handled by Fnd_Loc_GetString.
				Fnd_IO_InputFormName  // Now this method also returns the input form name.
				Fnd_IO_OutputFormName  // Now this method also returns the input form name.
				Fnd_List_UpdateStructureLists  // Changed the Fnd_Loc_GetString calls to Fnd_Gen_GetString calls.
				Fnd_Pref_ErrorHandler  // replaced the Fnd_Loc_GetString call with a Fnd_Gen_GetString call.
				Fnd_Pref_Init  // Updated to version 4.0.3.
				Fnd_Pswd_Init  // Updated the version number to 4.0.3.
				Fnd_Rec_DeleteUserSet  // Changed the Fnd_Loc_GetString calls to Fnd_Gen_GetString calls.
				Fnd_Rec_Init  // Updated the version number to 4.0.3. Removed the check for the Localization component.
				Fnd_Sort_Display  // Changed the Fnd_Loc_GetString calls to Fnd_Gen_GetString calls.
				// Form: Fnd_Find_Dialog/method  // Changed some Fnd_Loc calls to Fnd_Gen calls so the Localization component is now optional.
				// Form: Fnd_SqNo_Editor/method  // Changed the Fnd_Gen_GetString calls to Fnd_Gen_GetString and wrapped the Fnd_Loc_FixButtonWidths
				//   call in an EXECUTE so the Localization component isn't required.
				
			: ($ModDate_d=!2004-05-25!) & ($Developer_t="DB")
				Fnd_Log_AddEntry  // New method
				Fnd_Log_Init  // New method
				Fnd_Log_Path  // New method
				
			: ($ModDate_d=!2004-05-23!) & ($Developer_t="DB")
				//  Fnd_Gen_Reg_RegButtonMethod  // New method
				Fnd_Loc_FixButtonWidths  // New method
				Fnd_Loc_FixLabelWidths  // New method
				Fnd_Gen_ButtonText  // Moved this method from the General component to the Localization component and changed it from
				//   Private to Protected. Removed the optional 4th parameter for 2003.1 compatibility.
				Fnd_Gen_Init  // Updated the version number to 4.0.3. Added the <>Fnd_Gen_GetStrSemaphore_t semaphore initialization.
				//  Fnd_Gen_Reg_CheckTimout  // Updated the localization technique.
				Fnd_IO_Init  // Updated the version number to 4.0.3.
				Fnd_IO_RecordEdited  // This routine now also returns the added record number. Made the parameters optional so this can be
				//   called just to get the number. Removed the Fnd_Grid specific code. Changed the method type from
				//   Private to Protected. Changed the method name from Fnd_IO_RecordAdded to Fnd_IO_RecordEdited. Now it
				//   is called for edited records as well as new records.
				Fnd_Menu_EnableDisableItems  // Added code to enable and disable the Window menu title.
				Fnd_Menu_Window_Add  // Moved the Fnd_Menu_MenuBar and now pass the optional * parameter.
				Fnd_Menu_Window_Remove  // Moved the Fnd_Menu_MenuBar and now pass the optional * parameter.
				Fnd_Rec_AddToSelection  // It's now safe to pass 4D's No Current Record constant to this method. Now checks to make sure the
				//   record isn't already in the selection.
				// Form: Fnd_Gen_Reg_RegisterDialog/method
				
			: ($ModDate_d=!2004-05-22!) & ($Developer_t="DB")
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button21_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button22_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button23_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button24_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button25_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button26_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button27_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button28_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button29_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button30_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button31_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button32_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button33_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button34_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button35_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button36_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button37_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button38_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button39_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button40_i  // New method
				Fnd_Dlg_Init  // Updated the version number to 4.0.3. The localization component is no longer required.
				Fnd_IO_OutputFormMethod  // Removed the Fnd_Gen_MenuBar from the On Activate event. It was redundant.
				Fnd_Menu_Init  // Updated the version number to 4.0.3. Removed the <>Fnd_Menu_FileMenu_i initialization and replaced
				//   it with a <>Fnd_Menu_MenuNumbersLoaded_b initialization. Now initializes Fnd_Menu_LastMenuBarName_t.
				//   Now requires the Localization component.
				Fnd_Menu_MenuBar  // We no longer load the menu bar and localize it each time this method is called.  Instead, if the
				//   same menu bar name is passed as last time, we just update the existing menu. Added the optional "*"
				//   parameter to force a full update.
				Fnd_Menu_SetMenuItem  // Now tests to make sure the menu number > 0.
				Fnd_Nav_ButtonMethod  // Added a test for Form event=On Clicked.
				Fnd_Nav_Display  // I was using 4D's "Palette window" constant in an EXECUTE statement, but that didn't work with non-
				//   English versions of 4D. Now "1984" is used instead. Changed the maximum number of buttons from 20 to
				//   40.
				Fnd_Nav_Init  // Updated the version number to 4.0.3. Added initialization of the new <>Fnd_Nav_NeedsRedraw_b,
				//   <>Fnd_Nav_Semaphore_t, and <>Fnd_Nav_MaxButtons_i variables.
				Fnd_Pref_Display  // Changed the complex call to Fnd_Loc_GetString to a simpler call to Fnd_Gen_GetString.
				
			: ($ModDate_d=!2004-05-21!) & ($Developer_t="DB")
				Fnd_Sort_AddField  // New method
				Fnd_Sort_AddSeparator  // New method
				Fnd_Sort_Direction  // New method
				Fnd_Sort_SelectedField  // New method
				Fnd_Text_PadSpaces  // New method
				Fnd_Loc_GetString  // Now checks for a semaphore before working with the IP arrays.
				Fnd_Sort_AddTable  // Changed the method from Private to Protected.
				Fnd_Sort_Init  // Updated the version number to 4.0.3. Added initialization for the new Fnd_Sort_Direction_i setting.
				//   Removed the check for the Localization component.
				// Form: Fnd_Sort_Dialog/method  // Now sets the default field based on the value of Fnd_Sort_SelectedField_ptr and sets the sort
				//   direction based on the Fnd_Sort_SelectedDirection_i value. Localized the form objects.
				
			: ($ModDate_d=!2004-05-20!) & ($Developer_t="DB")
				Fnd_Wnd_SavePosition  // New method
				Fnd_Art_Init  // Updated the version number to 4.0.3.
				Fnd_List_Editor  // Now tests for the Menus component before calling menu routines. Changed the Fnd_Loc_GetString calls
				//   to Fnd_Gen_GetString calls.
				Fnd_List_Init  // Updated the version number to 4.0.3. Removed the check for the Localization component. Moved the
				//   version number to the new Fnd_List_Info method.
				Fnd_Loc_LoadStringList  // Now load the English list if current language list isn't available.
				Fnd_SqNo_Editor  // Removed an ORDER BY call and added a SORT LIST call. Now even the record number based sequence
				//   numbers are sorted properly. Now tests for the Menus component before calling menu routines.
				Fnd_SqNo_Get  // Modified the name of the process created on 4D Server. It was too long. Changed it from
				//   "Fnd_SqNo_Distributor svr process" to "Fnd_SqNo_Distributor server".
				Fnd_SqNo_Init  // Updated the version number to 4.0.3. Removed the check for the Localization component.
				
			: ($ModDate_d=!2004-05-19!) & ($Developer_t="DB")
				Fnd_Loc_Init  // Updated to version 4.0.3. Enabled the tests for French and German. Added initialization of the
				//   <>Fnd_Loc_Semaphore_t variable.
				
			: ($ModDate_d=!2004-05-17!) & ($Developer_t="DB")
				Fnd_Data_FormatBypassKey  // New method
				
			: ($ModDate_d=!2004-05-15!) & ($Developer_t="DB")
				Fnd_Tlbr_FormMethod  // Now the Fnd_Tlbr_Redraw method is called when the window is resized, regardless of the toolbar
				//   style.
				Fnd_Tlbr_Init  // This method now initializes the Fnd_Tlbr_PlatformName_t variable. Updated the version number to
				//   4.0.3.
				Fnd_Tlbr_UpdateButtons  // Added some code to resize the background objects when the window is resized.
				
			: ($ModDate_d=!2004-05-13!) & ($Developer_t="DB")
				Fnd_Data_FormatBypass  // New method
				Fnd_Data_FormatError  // New method
				// Form: Fnd_Art_About/method  // No longer puts the word "Version" before the version number.
				// Form: Fnd_Art_StartupDialog/method  // No longer puts the word "Version" before the version number.
				
			: ($ModDate_d=!2004-05-12!) & ($Developer_t="DB")
				Fnd_Data_FormatPostalCode  // New method
				Fnd_Data_FormatWebURL  // New method
				Fnd_Data_Info  // New method
				Fnd_Data_ParseName  // New method
				Fnd_Date_RoundTime  // New method
				Fnd_Date_RoundTimeDown  // New method
				Fnd_Date_RoundTimeNear  // New method
				Fnd_Loc_Info  // New method
				Fnd_Msg_Info  // New method
				Fnd_Text_CapitalizeExclude  // New method
				Fnd_Text_Info  // New method
				
			: ($ModDate_d=!2004-05-11!) & ($Developer_t="DB")
				Fnd_Data_FormatPhone  // New method
				Fnd_Data_FormatText  // New method
				Fnd_Text_FormatNumber  // New method
				
			: ($ModDate_d=!2004-05-02!) & ($Developer_t="DB")
				Fnd_Date_MonthName  // New method
				Fnd_Date_SystemDateFormat  // New method
				Fnd_Date_YearMonthDayToDate  // New method
				
				//MARK: 04 April
				
			: ($ModDate_d=!2004-04-28!) & ($Developer_t="DB")
				// Compiler_Fnd_Date  // New method
				Fnd_Data_EmailAddressError  // New method
				Fnd_Date_DateToString  // New method
				Fnd_Date_EndOfMonth  // New method
				Fnd_Date_Init  // New method
				Fnd_Date_EntryFilter
				Fnd_Date_StringToDate  // Changed the variable names. Added support for different date formats.
				
			: ($ModDate_d=!2004-04-27!) & ($Developer_t="DB")
				// Compiler_Fnd_Data  // New method
				// Compiler_Fnd_Text  // New method
				Fnd_Data_Init  // New method
				Fnd_Text_Init  // New method
				Fnd_Text_Wrap  // New method
				
			: ($ModDate_d=!2004-04-26!) & ($Developer_t="DB")
				Fnd_Text_Capitalize  // New method
				Fnd_Text_StripSpaces  // New method
				
			: ($ModDate_d=!2004-04-13!) & ($Developer_t="DB")
				Fnd_Gen_ButtonText  // We now test for the 4D version so we don't apply a workaround to the new version of 4D that doesn't
				//   need the workaround.
				
				//MARK: 03 March
				
			: ($ModDate_d=!2004-03-30!) & ($Developer_t="DB")
				Fnd_Menu_QueryEditor  // Now uses Fnd_Gen_CurrentTable rather than Current form table. No longer does anything (including
				//   cause errors) if the pointer is nil.
				Fnd_Menu_SortOrderEditor  // Now uses Fnd_Gen_CurrentTable rather than Current form table. No longer does anything(including
				//   cause errors) if the pointer is nil.
				Fnd_Rec_ShowAll  // No longer does anything (including cause errors) if the pointer is nil.
				Fnd_Sort_Display  // Now uses the optional parameter the documentation says it uses. No longer does anything (including
				//   cause errors) if the pointer is nil.
				
			: ($ModDate_d=!2004-03-27!) & ($Developer_t="DB")
				Fnd_Pswd_CustomCharacters  // New method
				Fnd_Pswd_ExcludeCharacters  // New method
				Fnd_Pswd_MaxLength  // New method
				Fnd_Pswd_MinLength  // New method
				Fnd_Pswd_UseLowercase  // New method
				Fnd_Pswd_UseNumbers  // New method
				Fnd_Pswd_UseSymbols  // New method
				Fnd_Pswd_UseUppercase  // New method
				
			: ($ModDate_d=!2004-03-25!) & ($Developer_t="DB")
				// Form: Fnd_List_EditOne/Fnd_List_AddButton_i  // New method
				// Form: Fnd_List_EditOne/Fnd_List_DeleteButton_i  // New method
				// Form: Fnd_List_EditOne/Fnd_List_SortButton_i  // New method
				// Form: Fnd_List_Editor/Fnd_List_AddButton_i  // New method
				// Form: Fnd_List_Editor/Fnd_List_DeleteButton_i  // New method
				// Form: Fnd_List_Editor/Fnd_List_SortButton_i  // New method
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_DeleteNumButton_i  // New method
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_DesignerOnlyCheckbox_  // New method
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_DisableField  // New method
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_EditNextNumber_i  // New method
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_EditGroupButton_i  // New method
				Fnd_Shell_QuitAllProcesses  // Localized the alert message.
				// Form: Fnd_List_Editor/Fnd_List_AddButton_i  // Localized the default new item text.
				
			: ($ModDate_d=!2004-03-23!) & ($Developer_t="DB")
				Fnd_Shell_OpenTableAdd  // New method
				Fnd_Menu_OpenTable  // Now calls the Open Table hook rather than Fnd_Shell_OpenTableDialog.
				Fnd_Wnd_OpenFormWindow  // The call to GET FORM PROPERTIES was using $1 and $2 directly, instead of using the local variables.
				//   This was fixed.
				
			: ($ModDate_d=!2004-03-20!) & ($Developer_t="DB")
				Fnd_Wnd_GetProcessWindowRef  // New method
				Fnd_IO_InputFormClose  // Localized the Save Changes dialog. Removed the Boolean value returned by this method. It wasn't used
				//   anyway. This method now calls the Fnd_Gen_CancelQuit and Fnd_Wnd_CancelCloseAll if the user clicks
				//   Cancel.
				Fnd_List_Init  // Added a variable for the semaphore name. Updated the version.
				Fnd_List_OnExit  // Removed the If(False) to enable this method.
				Fnd_List_UpdateStructureLists  // The semaphores now use IP variables. Localized the "Updating Lists" message. Now properly restores
				//   the read/write state of the ◊Fnd_List_Table_ptr-> table.
				
			: ($ModDate_d=!2004-03-18!) & ($Developer_t="DB")
				Fnd_IO_RecordEdited  // Added support for the Fnd_Grid component.
				
			: ($ModDate_d=!2004-03-17!) & ($Developer_t="DB")
				Fnd_Pref_SetWindow  // Is Window Coordinates
				Fnd_Wnd_UseSavedPosition  // Now the preference name is optional.
				
			: ($ModDate_d=!2004-03-16!) & ($Developer_t="DB")
				Compiler_Fnd_Pswd  // New method
				Fnd_Pswd_BulletEntry  // New method
				Fnd_Pswd_GeneratePassword  // New method
				Fnd_Pswd_GeneratorDialog  // New method
				Fnd_Pswd_GetValidCharacters  // New method
				Fnd_Pswd_Init  // New method
				// Form: Fnd_Pswd_Generator/btn_generate  // New method
				// Form: Fnd_Pswd_Generator/check_custom  // New method
				// Form: Fnd_Pswd_Generator/check_exclude  // New method
				// Form: Fnd_Pswd_Generator/check_lowercase  // New method
				// Form: Fnd_Pswd_Generator/check_numbers  // New method
				// Form: Fnd_Pswd_Generator/check_symbols  // New method
				// Form: Fnd_Pswd_Generator/check_uppercase  // New method
				// Form: Fnd_Pswd_Generator/input_custom  // New method
				// Form: Fnd_Pswd_Generator/input_exclude  // New method
				
			: ($ModDate_d=!2004-03-14!) & ($Developer_t="DB")
				// Form: Fnd_Pswd_Generator/method  // New method
				
			: ($ModDate_d=!2004-03-10!) & ($Developer_t="DB")
				OutputSort  // New method
				SelfStart  // New method
				
			: ($ModDate_d=!2004-03-04!) & ($Developer_t="DB")
				ChoiceList  // New method
				Fnd_VS_AddTable  // New method
				Fnd_VS_ShowTable  // New method
				SetMenuBar  // New method
				Fnd_List_ChoiceList  // Added support for the Fnd_Grid component.
				
			: ($ModDate_d=!2004-03-03!) & ($Developer_t="DB")
				CenterWindow  // New method
				
				//MARK: 02 February
				
			: ($ModDate_d=!2004-02-26!) & ($Developer_t="DB")
				Fnd_Menu_MenuBarName  // The method name was changed from Fnd_Menu_SetMenuBarName to Fnd_Menu_MenuBarName.  Now this routine
				//   also returns the name of the current menu bar.  If an empty string is passed, the default menu bar
				//   is restored the next time Fnd_Menu_MenuBar is called.
				
			: ($ModDate_d=!2004-02-22!) & ($Developer_t="DB")
				BugAlert  // New method
				Fnd_Cmpt_GetBooleanValue  // New method - Foundation 6 version by Wayne Stewart on 2021-03-26
				Fnd_Cmpt_GetLongintValue  // New method - Foundation 6 version by Wayne Stewart on 2021-03-26
				Fnd_Cmpt_SetBooleanValue  // New method - Foundation 6 version by Wayne Stewart on 2021-03-27
				Fnd_Cmpt_SetLongintValue  // New method - Foundation 6 version by Wayne Stewart on 2021-03-26
				PrefsGet  // New method
				PrefsPut  // New method
				ProgReset  // New method
				Fnd_Menu_MenuBar  // We're now calling the Foundation menu bar by its name rather than by its number.
				
			: ($ModDate_d=!2004-02-21!) & ($Developer_t="DB")
				Fnd_Tlbr_StatusMessage  // New method
				
			: ($ModDate_d=!2004-02-20!) & ($Developer_t="DB")
				Fnd_Gen_ComponentInfo  // New method
				Fnd_IO_DisplayRecord3  // New method
				// Compiler_Fnd_Bttn  // Updated specifically for use by the Foundation Shell.
				Fnd_Bttn_Cache_GarbageCollec  // Updated specifically for use by the Foundation Shell.
				Fnd_Bttn_Cache_Image_Add  // Updated specifically for use by the Foundation Shell.
				Fnd_Bttn_Cache_Image_Delete  // Updated specifically for use by the Foundation Shell.
				Fnd_Bttn_Cache_Image_Get
				Fnd_Bttn_Cache_Startup  // Updated specifically for use by the Foundation Shell.
				Fnd_Bttn_CreateBackgrounds
				Fnd_Bttn_GetIcon  // Updated specifically for use by the Foundation Shell.
				Fnd_Bttn_GetPicture  // Updated specifically for use by the Foundation Shell.
				Fnd_Bttn_GetPictureName
				Fnd_Bttn_GetPictureWidth  // Updated specifically for use by the Foundation Shell.
				Fnd_Bttn_MakeBackground  // Updated specifically for use by the Foundation Shell.
				Fnd_Bttn_MakeButton  // Updated specifically for use by the Foundation Shell.
				Fnd_Bttn_MakeIconPicture
				Fnd_Bttn_MakeTextPicture  // Updated specifically for use by the Foundation Shell.
				Fnd_Bttn_SetBackgroundPict
				Fnd_Bttn_SetTextProperties
				Fnd_Gen_SelectionChanged  // Added a call to Fnd_Grid_Update_Display if the Grid component is installed.
				Fnd_Rec_AddToSelection  // Switched from using Current form table to Fnd_Gen_CurrentTable.
				Fnd_Rec_DeleteUserSet  // Define the UserSet by calling Fnd_Grid_MakeSetFromSelection if it's available.
				Fnd_Rec_OmitSubset  // Added a call to Fnd_Grid_OmitSubset if the Grid component is available.
				Fnd_Rec_ShowSubset  // Added a call to Fnd_Grid_ShowSubset if the Grid component is available.
				
			: ($ModDate_d=!2004-02-17!) & ($Developer_t="DB")
				Fnd_IO_SetupToolbar  // New method
				Fnd_IO_UpdateToolbar  // New method
				// Fnd_Out_SetupToolbar  // New method
				Fnd_Tlbr_Button_OnClicked  // New method - Based on a routine from Mark Mitchenall's Toolbar Component.
				Fnd_Tlbr_Button_OnShortcut  // New method - Based on a routine from Mark Mitchenall's Toolbar Component.
				Fnd_IO_DisplayRecord2  // Moved the INPUT FORM command so it gets called after the developer hook.
				
			: ($ModDate_d=!2004-02-16!) & ($Developer_t="DB")
				Fnd_Gen_BugAlert  // Took out an unused Else statement on line 27.
				
			: ($ModDate_d=!2004-02-15!) & ($Developer_t="DB")
				Fnd_Bttn_SetVariables  // New method - Based on code by Mark Mitchenall.
				Fnd_Tlbr_Divider_GetPicture  // New method
				Fnd_Tlbr_FormMethod  // New method - Based on code by Mark Mitchenall.
				Fnd_Tlbr_Object_Draw  // New method - Based on the Mark Mitchenall's toolbar drawing routines.
				
			: ($ModDate_d=!2004-02-13!) & ($Developer_t="DB")
				Fnd_IO_DisplayTable2  // Moved the OUTPUT FORM command so it gets called after the developer hook. Added a call to INPUT FORM
				//   for the retro style toolbar. Now saves and restores the window position. Added support for the
				//   Fnd_Grid component.
				
			: ($ModDate_d=!2004-02-05!) & ($Developer_t="DB")
				// Compiler_Fnd_Prnt  // New method
				Fnd_Gen_Reset  // New method
				Fnd_Prnt_Init  // New method
				Fnd_Art_Init  // Removed the Fnd_Art_Initialized_b variable, since it's not used.
				Fnd_Dlg_Alert  // Removed the redundant call to Fnd_Dlg_Reset.
				Fnd_Dlg_Confirm  // Removed the redundant call to Fnd_Dlg_Reset.
				Fnd_Dlg_Display  // Changed the call to Fnd_Dlg_Reset to just setting the Fnd_Dlg_Initialized_b variable to False.
				Fnd_Dlg_Init  // Updated the version to 4.0.2 (skipped 4.0.1).
				Fnd_Dlg_MessageClose  // Changed the call to Fnd_Dlg_Reset to just setting the Fnd_Dlg_Initialized_b variable to False.
				Fnd_Dlg_Request  // Removed the call to Fnd_Dlg_Reset.  It was redundant.
				Fnd_Gen_ComponentData  // This method now returns Foundation components that aren't installed if version information is
				//   requested.
				Fnd_Gen_QuitNow  // We no longer call Fnd_Gen_Init when we're just checking to see if it's time to quit.
				Fnd_IO_OutputFormMethod  // If the developer has set a width other than 450 pixels wide for the form that inherits this form, we
				//   need to resize some objects to the new size. Moved the Toolbar handling routines into the new
				//   Fnd_IO_SetupToolbar method.
				Fnd_Menu_Init  // Updated to version 4.0.2. Removed the line that set Fnd_Menu_MenuName_t. It's no longer needed
				//   because of the way the Fnd_Menu_MenuBarName method is structured.
				Fnd_Menu_Window_Update  // We now test to make sure Count menu items is passed a valid value.
				Fnd_Nav_Display  // We now clear the arrays that held the setup info as soon as the palette is closed. The window is no
				//   longer opened larger than the number of available buttons.
				Fnd_Prnt_LabelEditor  // Added a call to the new Fnd_Prnt_Init command.
				Fnd_Prnt_QuickReportEditor  // Added a call to the new Fnd_Prnt_Init command.
				Fnd_Shell_Quitter  // Reworked this method so Fnd_Gen_QuitNow isn't called if we actually get to the part where we set
				//   <>Fnd_Shell_Running_b to False.
				Fnd_Wnd_Init  // Updated to version 4.0.2 (skipped 4.0.1). Moved the variable default settings from the old
				//   Fnd_Wnd_ResetProcess method into this method. Updated the version number to 4.0.3.
				Fnd_Wnd_OpenWindow  // Replaced the call to Fnd_Wnd_ResetProcess with just setting the Fnd_Wnd_Initialized_b variable to
				//   False. Now we use the window ref of the frontmost window of the current process to center windows
				//   over windows, rather than just the frontmost window of any process.
				
			: ($ModDate_d=!2004-02-04!) & ($Developer_t="DB")
				Fnd_Nav_Init  // Updated to version 4.0.2 (skipped 4.0.1).
				Fnd_Pref_Init  // Updated to version 4.0.2.
				Fnd_Rec_Init  // Updated to version 4.0.2.
				Fnd_Sort_Init  // Updated to version 4.0.2 (skipped 4.0.1).
				
				//MARK: 01 January
				
			: ($ModDate_d=!2004-01-31!) & ($Developer_t="DB")
				Fnd_Shell_Show4DSplashScreen  // New method
				
			: ($ModDate_d=!2004-01-30!) & ($Developer_t="DB")
				Fnd_SqNo_Get2  // Fixed the sort order of the reuse array so it returns the smallest number first.
				Fnd_SqNo_Init  // Updated the version number. Removed the unused Fnd_SqNo_Initialized_b references.
				Fnd_SqNo_Put2  // No longer displays an alert on 4D Server if the timeout is reached. Ignores an attempt to return
				//   zero to the list. No longer adds duplicate numbers to the reuse list.
				
			: ($ModDate_d=!2004-01-29!) & ($Developer_t="DB")
				//  Fnd_Gen_Reg_CheckTimout  // To avoid problems, the timeout is no longer checked on 4D Server.
				Fnd_IO_Init  // Updated to version 4.0.2 (skipped 4.0.1). This routine now recognizes if it's being run on 4D
				//   Server, and doesn't do things that aren't needed for that environment.
				Fnd_Menu_WindowItem  // Fixed the bug I introduced in the Jan 16 fix.  None of the Window items worked.
				Fnd_SqNo_Get  // If this method is running on 4D Server, it now uses a Distributor process with a different name than
				//   the ones used by the clients.
				// Form: Fnd_Gen_Reg_DemoDialog/method  // If run on 4D Server, the dialog now Continues on it's own after the seven second countdown delay.
				
			: ($ModDate_d=!2004-01-24!) & ($Developer_t="DB")
				Fnd_Loc_LanguageCode  // New method
				Fnd_VS_ReplaceString  // New method
				Fnd_VS_SetFieldTitle  // New method
				Fnd_VS_SetFieldTitles  // New method
				Fnd_VS_SetTableTitle  // New method
				Fnd_VS_SetTableTitles  // New method
				Fnd_Find_Display  // Now uses Fnd_VS_TableName if the VS component is available. No longer does anything (including cause
				//   errors) if the pointer is nil.
				Fnd_Find_Init  // Updated to version 4.0.2 (skipped 4.0.1).
				Fnd_Gen_CurrentTable  // Now returns a pointer to the current form table or the current trigger table if no other table has
				//   been specified.
				Fnd_Gen_Init  // Updated to version 4.0.2. Doesn't change the timeout value if it already has a value.
				Fnd_Loc_Init  // Updated to version 4.0.2.
				Fnd_Shell_Init  // Updated to version 4.0.2.
				Fnd_Shell_OnStartup  // Added a call to the new virtual structure hook.
				Fnd_VS_FieldName  // Now returns virtual field names.
				Fnd_VS_GetFields  // Now returns virtual table names.
				Fnd_VS_GetTables  // Now returns virtual table names.
				Fnd_VS_Init  // Updated to version 4.0.2 (skipped 4.0.1). Initializes the new table and field arrays.
				Fnd_VS_TableName  // Now returns virtual table names.
				
			: ($ModDate_d=!2004-01-23!) & ($Developer_t="DB")
				Fnd_Rec_NewRecord  // Rather than just calling Fnd_Hook_Rec_New, we now use the result.
				
			: ($ModDate_d=!2004-01-22!) & ($Developer_t="DB")
				Fnd_Menu_EnableDisableItems  // Removed the attempt to disable the non-existant <>Fnd_Menu_EnterModifySelItem_i.
				
			: ($ModDate_d=!2004-01-21!) & ($Developer_t="DB")
				Fnd_Rec_NewRecord  // This method now calls the Fnd_Hook_Rec_New as documented.
				
			: ($ModDate_d=!2004-01-20!) & ($Developer_t="DB")
				Fnd_Gen_Init  // Updated to version 4.0.1.
				
			: ($ModDate_d=!2004-01-19!) & ($Developer_t="DB")
				Fnd_Loc_Init  // Updated to version 4.0.1. No longer changes the value of <>Fnd_Loc_CurrentLanguage_t for the French
				//   version of 4D.  This fixes some runtime bugs until we get it fully localized for French.
				
			: ($ModDate_d=!2004-01-16!) & ($Developer_t="DB")
				Fnd_List_Editor  // Moved the Fnd_Menu_Window_Remove method to after the CLOSE WINDOW call.
				Fnd_Menu_WindowItem  // Now tests to make sure we don't try to access an array element larger than the array size.
				Fnd_Pref_Display  // Moved the CLOSE WINDOW command to after the Fnd_Menu_Window_Remove call.
				Fnd_SqNo_Editor  // Moved the CLOSE WINDOW command to after the Fnd_Menu_Window_Remove call.
				
			: ($ModDate_d=!2004-01-13!) & ($Developer_t="DB")
				Fnd_Gen_ComponentData  // New method
				Fnd_Art_About  // The Fnd_Loc and Fnd_Menu components are now optional.
				
			: ($ModDate_d=!2004-01-08!) & ($Developer_t="DB")
				// Form: Fnd_Art_About/Fnd_Art_4DURLButton_i  // New method
				// Form: Fnd_Art_About/Fnd_Art_URLButton_i  // New method
				
			: ($ModDate_d=!2004-01-01!) & ($Developer_t="DB")
				//  Fnd_Gen_Reg_BuyNowButtonMethod  // New method
				//  Fnd_Gen_Reg_CheckTimout  // New method
				
		End case 
		
	: (Year of($ModDate_d)=2003)
		//MARK:- 2003
		Case of 
				//MARK: 12 December
				
			: ($ModDate_d=!2003-12-30!) & ($Developer_t="DB")
				Fnd_Gen_GetString  // New method
				//  Fnd_Gen_Reg_Alert  // New method
				
			: ($ModDate_d=!2003-12-27!) & ($Developer_t="DB")
				Fnd_Log_FileName  // New method
				
			: ($ModDate_d=!2003-12-23!) & ($Developer_t="DB")
				// Form: Fnd_Sort_Dialog/method  // New method
				
			: ($ModDate_d=!2003-12-21!) & ($Developer_t="DB")
				Fnd_Art_StartupDialogFormMethod  // New method
				Fnd_List_UpdateItemsList  // New method
				
			: ($ModDate_d=!2003-12-15!) & ($Developer_t="DB")
				Fnd_Art_SetAboutForm  // New method
				Fnd_Art_SetStartupDialogForm  // New method
				Fnd_List_Editor  // New method
				Fnd_List_SaveListItems  // New method
				Fnd_RegG_GenerateUnlockCode  // New method
				Fnd_SqNo_Enable  // New method
				
			: ($ModDate_d=!2003-12-12!) & ($Developer_t="DB")
				Fnd_Pref_SetValue  // New method
				
			: ($ModDate_d=!2003-12-08!) & ($Developer_t="DB")
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_AddGroupButton_i  // New method
				
			: ($ModDate_d=!2003-12-06!) & ($Developer_t="DB")
				Fnd_Find_SetEditorButton  // New method
				
			: ($ModDate_d=!2003-12-01!) & ($Developer_t="DB")
				Fnd_Menu_OmitSubset  // New method
				Fnd_Menu_ShowSubset  // New method
				Fnd_Prnt_LabelEditor  // New method
				Fnd_Prnt_QuickReportEditor  // New method
				Fnd_Rec_OmitSubset  // New method
				Fnd_Rec_ShowSubset  // New method
				
				//MARK: 11 November
				
			: ($ModDate_d=!2003-11-30!) & ($Developer_t="DB")
				Fnd_Gen_SelectionChanged  // New method
				Fnd_Menu_QueryEditor  // New method
				Fnd_Menu_SortOrderEditor  // New method
				Fnd_Shell_Print  // New method
				
			: ($ModDate_d=!2003-11-29!) & ($Developer_t="DB")
				Fnd_Art_About  // New method
				Fnd_Gen_CurrentFormType  // New method
				Fnd_Menu_Print  // New method
				Fnd_Shell_NavigationPalette  // New method
				Fnd_Shell_SpecialFunctions  // New method
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_DeleteGroupButton_i  // New method
				Compiler_Fnd_Tlbr2  // Updated specifically for use by the Foundation Shell. wwn 9/14/09 added declaration for picture_ptr
				
			: ($ModDate_d=!2003-11-28!) & ($Developer_t="DB")
				Fnd_Gen_CurrentTable  // New method
				Fnd_Menu_EnableDisableItems  // New method
				Fnd_Menu_Find  // New method
				Fnd_Rec_NewRecord  // New method
				Fnd_Rec_ShowAll  // New method
				Fnd_Sort_Display  // New method
				Fnd_Sort_OrderByEditor  // New method
				
			: ($ModDate_d=!2003-11-27!) & ($Developer_t="DB")
				// Compiler_Fnd_Msg  // New method
				Fnd_Gen_FormMethod  // New method - 2021-05-04 WBS - Remove Fnd_Gen_ComponentAvailable calls
				Fnd_List_AddToListEditor  // New method
				// Form: Fnd_List_Editor/Fnd_List_ListItems_i  // New method
				// Form: Fnd_List_Editor/Fnd_List_ListOfLists_i  // New method
				// Form: Fnd_List_Editor/method  // New method
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_AddNumButton_i  // New method
				// Form: Fnd_SqNo_EditGroup/Fnd_SqNo_AutoFixButton_i  // New method
				// Form: Fnd_SqNo_EditGroup/method  // New method
				// Form: Fnd_SqNo_Editor/Fnd_SqNo_NamesList_i  // New method
				// Form: Fnd_SqNo_Editor/method  // New method
				
			: ($ModDate_d=!2003-11-20!) & ($Developer_t="DB")
				Fnd_Pref_ErrorHandler  // New method
				
			: ($ModDate_d=!2003-11-19!) & ($Developer_t="DB")
				Fnd_Gen_LaunchAsNewProcess  // New method
				Fnd_SqNo_EditGroup  // New method
				Fnd_SqNo_Editor  // New method
				Fnd_SqNo_Fix  // New method
				Fnd_SqNo_IDFieldPtr  // New method
				Fnd_SqNo_IsInDesignGroup  // New method
				Fnd_SqNo_Put  // New method
				Fnd_SqNo_Put2  // New method
				Fnd_SqNo_SetRecordID  // New method
				Fnd_SqNo_TableSeqNoName  // New method
				
			: ($ModDate_d=!2003-11-05!) & ($Developer_t="DB")
				// Compiler_Fnd_SqNo  // New method
				Fnd_SqNo_Distributor  // New method
				Fnd_SqNo_Get  // New method
				Fnd_SqNo_Get2  // New method
				Fnd_SqNo_Init  // New method
				Fnd_SqNo_Set  // New method
				
				//MARK: 10 October
				
			: ($ModDate_d=!2003-10-30!) & ($Developer_t="DB")
				Fnd_Pref_SetLongInt  // New method
				Fnd_Pref_SetReal  // New method
				
			: ($ModDate_d=!2003-10-21!) & ($Developer_t="DB")
				Fnd_Menu_WindowItem  // New method
				Fnd_Menu_Window_Update  // New method
				
			: ($ModDate_d=!2003-10-11!) & ($Developer_t="DB")
				Fnd_List_EditOne  // New method
				Fnd_List_EditOne2  // New method
				Fnd_List_ListToRecord  // New method
				Fnd_List_OnExit  // New method
				Fnd_List_OnStartup  // New method
				Fnd_List_RecordLoaded  // New method
				Fnd_List_UpdateStructureLists  // New method
				
			: ($ModDate_d=!2003-10-10!) & ($Developer_t="DB")
				// Form: Fnd_List_EditOne/Fnd_List_EditOneListItems_i  // New method
				
			: ($ModDate_d=!2003-10-04!) & ($Developer_t="DB")
				// Form: Fnd_List_EditOne/method  // New method
				
			: ($ModDate_d=!2003-10-01!) & ($Developer_t="DB")
				Fnd_List_Clear  // New method
				
				//MARK: 09 September
				
			: ($ModDate_d=!2003-09-30!) & ($Developer_t="DB")
				Fnd_List_AddItem  // New method
				Fnd_Menu_SpecialFunctions  // New method
				
			: ($ModDate_d=!2003-09-29!) & ($Developer_t="DB")
				Fnd_Menu_NavPalette  // New method
				Fnd_Menu_Preferences  // New method
				Fnd_Menu_SetMenuItem  // New method
				Fnd_Shell_IsRunning  // New method
				
			: ($ModDate_d=!2003-09-21!) & ($Developer_t="DB")
				Fnd_Pref_Display  // New method
				
			: ($ModDate_d=!2003-09-19!) & ($Developer_t="DB")
				Fnd_List_CommandDialog  // New method
				Fnd_Menu_About  // New method
				Fnd_Menu_Administration  // New method
				Fnd_Shell_Administration  // New method
				
			: ($ModDate_d=!2003-09-17!) & ($Developer_t="DB")
				Fnd_Gen_CancelQuit  // New method
				Fnd_Shell_ExcludeFromQuit  // New method
				Fnd_Shell_OnExit  // New method
				Fnd_Wnd_CancelCloseAll  // New method
				Fnd_Wnd_UseSavedPosition  // New method
				
			: ($ModDate_d=!2003-09-16!) & ($Developer_t="DB")
				Fnd_Gen_FileName  // New method
				Fnd_Gen_PositionR  // New method
				Fnd_Nav_AutoConfigure  // New method
				Fnd_Pref_GetBoolean  // New method
				Fnd_Pref_GetLongInt  // New method
				Fnd_Pref_GetReal  // New method
				Fnd_Pref_GetText  // New method
				Fnd_Pref_GetWindow  // New method
				Fnd_Pref_LoadPrefs  // New method
				Fnd_Pref_Path  // New method
				Fnd_Pref_SaveLocalPrefs  // New method
				Fnd_Pref_SetBoolean  // New method
				Fnd_Pref_SetText  // New method
				Fnd_Pref_SetWindow  // New method
				Fnd_Shell_OnStartup  // New method
				
			: ($ModDate_d=!2003-09-15!) & ($Developer_t="DB")
				// Compiler_Fnd_Shell  // New method
				// Fnd_Gen_DummyMethod  // New method
				Fnd_Menu_Window_Add  // New method
				Fnd_Menu_Window_Remove  // New method
				Fnd_Shell_Init  // New method
				
			: ($ModDate_d=!2003-09-12!) & ($Developer_t="DB")
				Fnd_Shell_QuitAllProcesses  // New method
				Fnd_Wnd_SendCloseRequests  // New method
				
			: ($ModDate_d=!2003-09-11!) & ($Developer_t="DB")
				Fnd_Nav_AddButtonMethod  // New method
				Fnd_Wnd_CloseNow  // New method
				
			: ($ModDate_d=!2003-09-09!) & ($Developer_t="DB")
				Fnd_Wnd_GetNextStackElement  // New method
				
			: ($ModDate_d=!2003-09-08!) & ($Developer_t="DB")
				Fnd_Gen_QuitNow  // New method
				Fnd_IO_InputFormClose  // New method
				Fnd_Menu_Quit  // New method
				Fnd_Shell_Quitter  // New method
				Fnd_VS_FieldName  // New method
				Fnd_VS_TableName  // New method
				Fnd_Wnd_CloseAllWindows  // New method
				Fnd_Wnd_CloseAllWindows2  // New method
				// Form: Fnd_Nav_Palette/method  // New method
				
			: ($ModDate_d=!2003-09-05!) & ($Developer_t="DB")
				Fnd_Nav_AddButtonTable  // New method
				Fnd_Nav_Display  // New method
				Fnd_Nav_Init  // New method
				
			: ($ModDate_d=!2003-09-03!) & ($Developer_t="DB")
				Fnd_Art_SetBestFontSize  // New method
				Fnd_Nav_ButtonMethod  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button10_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button11_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button12_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button13_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button14_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button15_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button16_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button17_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button18_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button19_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button1_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button20_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button2_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button3_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button4_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button5_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button6_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button7_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button8_i  // New method
				// Form: Fnd_Nav_Palette/Fnd_Nav_Button9_i  // New method
				
			: ($ModDate_d=!2003-09-02!) & ($Developer_t="DB")
				Compiler_Fnd_List  // New method
				Fnd_Art_StartupDialog  // New method
				Fnd_Art_StartupDialogClose  // New method
				Fnd_List_ChoiceList  // New method
				Fnd_List_Init  // New method
				Fnd_Shell_OpenTableDialog  // New method
				Fnd_Shell_SelectTable  // New method
				Fnd_VS_GetFields  // New method
				Fnd_VS_GetTables  // New method
				Fnd_VS_Init  // New method
				// Form: Fnd_List_ChoiceList/Fnd_List_OffscreenButton_i2  // New method
				// Form: Fnd_List_ChoiceList/method  // New method
				// Form: Fnd_List_EditOne/Fnd_List_OffscreenButton_i2  // New method
				
				//MARK: 08 August
				
			: ($ModDate_d=!2003-08-31!) & ($Developer_t="DB")
				// Compiler_Fnd_Menu  // New method
				Fnd_Menu_Init  // New method
				Fnd_Menu_OpenTable  // New method
				
			: ($ModDate_d=!2003-08-29!) & ($Developer_t="DB")
				Fnd_Bttn_Init  // New method
				
			: ($ModDate_d=!2003-08-28!) & ($Developer_t="DB")
				Compiler_Fnd_Art  // New method
				// Compiler_Fnd_Nav  // New method
				// Compiler_Fnd_VS  // New method
				Fnd_Art_Init  // New method
				Fnd_IO_Init  // New method
				Fnd_IO_RecordEdited  // New method
				
			: ($ModDate_d=!2003-08-27!) & ($Developer_t="DB")
				Fnd_Gen_GetDatabaseInfo  // New method
				Fnd_Gen_SetDatabaseInfo  // New method
				
			: ($ModDate_d=!2003-08-20!) & ($Developer_t="DB")
				Compiler_Fnd_IO2  // New method
				// Compiler_Fnd_Rec  // New method
				Fnd_Gen_Alert  // New method - 2021-05-04 WBS - Remove Fnd_Gen_ComponentAvailable call
				Fnd_IO_InputFormName  // New method
				Fnd_IO_OutputFormName  // New method
				Fnd_Menu_MenuBarName  // New method
				Fnd_Pref_Alert  // New method
				Fnd_Rec_DeleteUserSet  // New method
				Fnd_Rec_Init  // New method
				
			: ($ModDate_d=!2003-08-16!) & ($Developer_t="DB")
				Fnd_Gen_MenuBar  // New method
				//  Fnd_Gen_Reg_GetActivationCode  // New method
				Fnd_Menu_MenuBar  // New method
				Fnd_Reg_DemoDialogFormMethod  // New method - ◊Fnd_Reg_FeatureName_t was not getting properly set fix by - Barclay Barry on Nov 18,
				//   2009
				Fnd_Reg_GetUnlockCode  // New method
				Fnd_Reg_RegDialogFormMethod  // New method
				Fnd_Reg_RegDialogOKButton  // New method
				// Form: Fnd_Gen_Reg_DemoDialog/method  // New method
				// Form: Fnd_Gen_Reg_RegisterDialog/method  // New method
				
			: ($ModDate_d=!2003-08-05!) & ($Developer_t="DB")
				// Fnd_Msg_BlobToPicture  // Changed the blob IP variable to a dereferenced pointer to the passed-in blob. Return the resulting
				//   picture.
				// Fnd_Msg_PictureToBlob  // Changed the blob IP variable to a dereferenced pointer to the passed-in blob. Changed the blob and
				//   picture variables to pointer parameters.
				
			: ($ModDate_d=!2003-08-03!) & ($Developer_t="DB")
				//  Fnd_Gen_Reg_DemoDialog  // New method
				Fnd_Reg_DemoDialog  // New method - Should not use Fnd_Host_ExecuteFormula since the form Fnd_Reg_DemoDialog in the
				//   component now - fix by - Barclay Barry on Nov 18, 2009
				
			: ($ModDate_d=!2003-08-01!) & ($Developer_t="DB")
				Fnd_Reg_GetDemoDaysRemaining  // New method
				// Form: Fnd_Gen_Reg_DemoDialog/Fnd_Gen_Reg_BuyNowButton_i  // New method
				// Form: Fnd_Gen_Reg_DemoDialog/Fnd_Gen_Reg_BuyNowButton_i1  // New method
				// Form: Fnd_Gen_Reg_RegisterDialog/Fnd_Gen_Reg_BuyNowButton_i  // New method
				// Form: Fnd_Gen_Reg_RegisterDialog/Fnd_Gen_Reg_BuyNowButton_i1  // New method
				// Form: Fnd_Reg_DemoDialog/Fnd_Reg_BuyNowButton_i  // New method
				// Form: Fnd_Reg_DemoDialog/method  // New method
				// Form: Fnd_Reg_RegisterDialog/Fnd_Reg_BuyNowButton_i  // New method
				
				//MARK: 07 July
				
			: ($ModDate_d=!2003-07-31!) & ($Developer_t="DB")
				//  Fnd_Gen_Reg_Startup  // New method
				Fnd_Reg_Alert  // New method
				Fnd_Reg_GetExpirationDate  // New method
				// Form: Fnd_Gen_Reg_RegisterDialog/Fnd_Gen_Reg_OKButton_i  // New method
				// Form: Fnd_Gen_Reg_RegisterDialog/Fnd_Gen_Reg_OKButton_i1  // New method
				// Form: Fnd_Reg_RegisterDialog/Fnd_Reg_OKButton_i  // New method
				
			: ($ModDate_d=!2003-07-28!) & ($Developer_t="DB")
				Fnd_Gen_ComponentAvailable  // New method
				Fnd_Gen_ComponentCheck  // New method
				
			: ($ModDate_d=!2003-07-27!) & ($Developer_t="DB")
				Fnd_Cmpt_Init  // New method
				Fnd_Gen_PlugInAvailable  // New method
				ProgClose  // New method
				ProgOpen  // New method
				ProgUpdate  // New method
				
			: ($ModDate_d=!2003-07-26!) & ($Developer_t="DB")
				// Compiler_Fnd_Loc  // New method
				// Compiler_Fnd_Log  // New method
				Fnd_Dlg_FixButtonTexts  // New method
				Fnd_Dlg_MessageCanceled  // New method
				Fnd_Dlg_SetCancelable  // New method
				Fnd_Dlg_SetProgress  // New method
				Fnd_Loc_Init  // New method
				Message2  // New method
				Message2Close  // New method
				
			: ($ModDate_d=!2003-07-25!) & ($Developer_t="DB")
				Fnd_Dlg_Message  // New method
				Fnd_Dlg_MessageClose  // New method
				Fnd_Dlg_MessageOpen  // New method
				Fnd_Dlg_MessageOpen2  // New method
				Fnd_Dlg_MessageUpdate  // New method
				Fnd_Dlg_PasswordEntry  // New method
				Fnd_Pref_Init  // New method
				Fnd_Reg_Init  // New method
				// Form: Fnd_Dlg_MessageDialog/method  // New method
				
			: ($ModDate_d=!2003-07-24!) & ($Developer_t="DB")
				Fnd_Gen_Platform  // New method
				
			: ($ModDate_d=!2003-07-21!) & ($Developer_t="DB")
				// Compiler_Fnd_Gen  // New method
				Fnd_Find_AddMultiField  // New method
				Fnd_Find_Engine2  // New method
				Fnd_Find_Engine3  // New method
				Fnd_Find_SizeArrayObject  // New method
				Fnd_Gen_Init  // New method
				
			: ($ModDate_d=!2003-07-20!) & ($Developer_t="DB")
				Fnd_Find_AddField  // New method
				Fnd_Find_AddItem  // New method
				Fnd_Find_AddSeparator  // New method
				Fnd_Find_AddSubfield  // New method
				Fnd_Rec_AddItem  // New method
				Fnd_Sort_AddItem  // New method
				
			: ($ModDate_d=!2003-07-19!) & ($Developer_t="DB")
				Fnd_Find_AddCustom  // New method
				
			: ($ModDate_d=!2003-07-17!) & ($Developer_t="DB")
				Fnd_Dlg_GetRequest  // New method
				
			: ($ModDate_d=!2003-07-16!) & ($Developer_t="DB")
				Compiler_Fnd_Cmpt  // New method
				// Compiler_Fnd_Find  // New method
				//  Compiler_Fnd_Gen_Reg  // New method
				// Compiler_Fnd_Pref  // New method
				Compiler_Fnd_Reg  // New method
				// Compiler_Fnd_RegG  // New method
				// Compiler_Fnd_Sort  // New method
				// Compiler_Fnd_Wnd  // New method
				Fnd_Loc_DuplicateList  // New method
				Fnd_Loc_Editor_Export  // New method
				Fnd_Loc_Editor_Import  // New method
				
			: ($ModDate_d=!2003-07-15!) & ($Developer_t="DB")
				Fnd_Find_Engine  // New method
				Fnd_Gen_BugAlert  // New method
				Fnd_Loc_GetString  // New method
				Fnd_Loc_LoadStringList  // New method
				
			: ($ModDate_d=!2003-07-14!) & ($Developer_t="DB")
				Fnd_Find_Init  // New method
				Fnd_Find_UpdateOperators  // New method
				Fnd_Sort_Init  // New method
				Fnd_Wnd_Init  // New method
				Fnd_Wnd_OpenFormWindow  // New method
				Fnd_Wnd_OpenWindow  // New method
				// Form: Fnd_Find_Dialog/Fnd_Find_FieldNames_at  // New method
				// Form: Fnd_Find_Dialog/Fnd_Find_OperatorStrs_at  // New method
				// Form: Fnd_Find_Dialog/method  // New method
				
			: ($ModDate_d=!2003-07-13!) & ($Developer_t="DB")
				Alert2  // New method
				Confirm2  // New method
				Fnd_Dlg_Alert  // New method
				Fnd_Dlg_Confirm  // New method
				Request2  // New method
				YesNoCancel  // New method
				
			: ($ModDate_d=!2003-07-11!) & ($Developer_t="DB")
				Fnd_Gen_ButtonText  // New method
				
			: ($ModDate_d=!2003-07-10!) & ($Developer_t="DB")
				Fnd_Dlg_Init  // New method
				Fnd_Dlg_Request  // New method
				Fnd_Dlg_SetRequest  // New method
				
			: ($ModDate_d=!2003-07-06!) & ($Developer_t="DB")
				Fnd_Gen_CenterWindow  // New method - 2021-05-04 WBS - Remove Fnd_Gen_ComponentAvailable call
				Fnd_Wnd_MoveOnScreen  // New method
				
			: ($ModDate_d=!2003-07-05!) & ($Developer_t="DB")
				Fnd_Dlg_FormAlert  // New method
				// Form: Fnd_Dlg_OSX_Dialog/method  // New method
				
			: ($ModDate_d=!2003-07-04!) & ($Developer_t="DB")
				Fnd_Dlg_Display  // New method
				Fnd_Dlg_SetButtons  // New method
				Fnd_Dlg_SetIcon  // New method
				Fnd_Dlg_SetText  // New method
				
			: ($ModDate_d=!2003-07-03!) & ($Developer_t="DB")
				Fnd_Pref_GetProcessWindowRef  // New method
				
				//MARK: 06 June
				
			: ($ModDate_d=!2003-06-25!) & ($Developer_t="DB")
				Fnd_Find_AddTable  // New method
				Fnd_Rec_AddTable  // New method
				Fnd_Sort_AddTable  // New method
				Fnd_Find_Display  // .
				Fnd_Find_Now  // .
				
			: ($ModDate_d=!2003-06-17!) & ($Developer_t="JDH")
				Fnd_Gen_TableIsVisible  // New method
				Fnd_Reltd_GetManyKeys  // New method
				Fnd_Reltd_GetOneKeys  // New method
				Fnd_Tbl_CreateAccessArray  // New method
				Fnd_Tbl_UserCanAccess  // New method
				
				//MARK: 05 May
				
			: ($ModDate_d=!2003-05-19!) & ($Developer_t="DB")
				Fnd_Pref_XmlParse  // New method
				
			: ($ModDate_d=!2003-05-02!) & ($Developer_t="DB")
				// Compiler_Fnd_Dlg  // New method (deleted 2026-11-01)
				Fnd_IO_DisplayRecord  // New method - No longer does anything (including cause errors) if the pointer is nil.
				Fnd_IO_DisplayRecord2  // New method
				Fnd_IO_DisplayTable  // New method
				Fnd_IO_DisplayTable2  // New method
				Fnd_IO_GetWindowTitle  // New method
				Fnd_IO_InputFormMethod  // New method
				Fnd_IO_OutputFormMethod  // New method
				Fnd_Menu_Delete  // New method
				Fnd_Menu_NewRecord  // New method
				Fnd_Menu_ShowAll  // New method
				Fnd_Menu_Sort  // New method
				Fnd_Rec_AddToSelection  // New method
				// Form: Fnd_Art_About/method  // New method
				// Form: Fnd_Art_StartupDialog/method  // New method
				
				//MARK: 03 March
				
			: ($ModDate_d=!2003-03-17!) & ($Developer_t="JDH")
				Fnd_Gen_TableOf  // New method
				Fnd_Menu_FindRelated  // New method
				Fnd_Reltd_FindRelated  // New method
				Fnd_Reltd_SetName  // New method
				Fnd_Reltd_ShowSet  // New method
				
			: ($ModDate_d=!2003-03-15!) & ($Developer_t="DB")
				// Form: Fnd_Reg_RegisterDialog/method  // New method
				
			: ($ModDate_d=!2003-03-14!) & ($Developer_t="DB")
				//  Fnd_Gen_Reg_GetUserName  // New method
				//  Fnd_Gen_Reg_Register  // New method
				//  Fnd_Gen_Reg_SaveRegInfo  // New method
				//  Fnd_Gen_Reg_UpdateState  // New method
				//  Fnd_Gen_Reg_Validate  // New method
				//  Fnd_Gen_RemoveActivationCode  // New method
				Fnd_Reg_GetLicenseInfo  // New method
				Fnd_Reg_Register  // New method
				Fnd_Reg_RegistrationState  // New method
				Fnd_Reg_SaveRegistrationInfo  // New method
				Fnd_Reg_StartDemoPeriod  // New method
				Fnd_Reg_ValidateUnlockCode  // New method
				
				//MARK: 02 February
				
			: ($ModDate_d=!2003-02-17!) & ($Developer_t="JDH")
				Fnd_Reltd_Init  // New method
				
		End case 
		
	: (Year of($ModDate_d)=2002)
		//MARK:- 2002
		Case of 
				//MARK: 12 December
				
			: ($ModDate_d=!2002-12-05!) & ($Developer_t="MM")
				Fnd_Bttn_SetTextProperties  // New method
				
				//MARK: 11 November
				
			: ($ModDate_d=!2002-11-03!) & ($Developer_t="MM")
				Fnd_Tlbr_Button_Enabled  // New method - Toolbar Component - © mitchenall.com 2002
				
			: ($ModDate_d=!2002-11-02!) & ($Developer_t="MM")
				Fnd_Bttn_GetPictureWidth  // New method - Original Method Name: rollover_GetIconDisabled Part of the toolbar_Component, ©2001
				//   mitchenall.com Used with permission.
				Fnd_Tlbr_Button_Icon  // New method - Toolbar Component - © mitchenall.com 2002
				Fnd_Tlbr_Button_Label  // New method - Toolbar Component - © mitchenall.com 2002
				Fnd_Tlbr_Button_Shortcut  // New method - Toolbar Component - © mitchenall.com 2002
				
				//MARK: 07 July
				
			: ($ModDate_d=!2002-07-08!) & ($Developer_t="MM")
				Fnd_Bttn_SetBackgroundPict  // New method
				
			: ($ModDate_d=!2002-07-02!) & ($Developer_t="MM")
				Fnd_Tlbr_Button_Add  // New method - Toolbar Component - © mitchenall.com 2002
				Fnd_Tlbr_Divider_Add  // New method
				Fnd_Tlbr_Init  // New method
				Fnd_Tlbr_UpdateButtons  // New method
				
				//MARK: 04 April
				
			: ($ModDate_d=!2002-04-20!) & ($Developer_t="MM")
				Fnd_Tlbr_Object_GetNumber  // New method - Oribinally named toolbar_Item_GetID. Toolbar Component - © mitchenall.com 2002
				
			: ($ModDate_d=!2002-04-02!) & ($Developer_t="EF")
				// Fnd_Msg_BlobToPicture  // JPR's code didn't work on Windows.  The fix consisted of inverting the 5th through 8th bytes.
				
		End case 
		
	: (Year of($ModDate_d)=2001)
		//MARK:- 2001
		Case of 
				//MARK: 11 November
				
			: ($ModDate_d=!2001-11-05!) & ($Developer_t="MM")
				// Compiler_Fnd_Bttn  // New method - Original Method Name: COMPILER_rollover Part of the toolbar_Component, ©2001
				//   mitchenall.com
				
				//MARK: 09 September
				
			: ($ModDate_d=!2001-09-20!) & ($Developer_t="MM")
				Fnd_Bttn_Cache_GarbageCollec  // New method - Original Method Name: rollover_Cache_GarbageCollect Part of the toolbar_Component,
				//   ©2001 mitchenall.com Used with permission.
				Fnd_Bttn_Cache_Image_Add  // New method - Original Method Name: rollover_Cache_Image_Add Part of the toolbar_Component, ©2001
				//   mitchenall.com Used with permission.
				Fnd_Bttn_GetIcon  // New method - Original Method Name: rollover_GetIcon Part of the toolbar_Component, ©2001
				//   mitchenall.com Used with permission.
				
			: ($ModDate_d=!2001-09-18!) & ($Developer_t="MM")
				Fnd_Bttn_CreateBackgrounds  // New method
				Fnd_Bttn_MakeBackground  // New method - Original Method Name: rollover_MakeBackground Part of the toolbar_Component, ©2001
				//   mitchenall.com Used with permission.
				Fnd_Bttn_MakeButton  // New method - Original Method Name: rollover_MakeButton Part of the toolbar_Component, ©2001
				//   mitchenall.com Used with permission.
				Fnd_Bttn_MakeTextPicture  // New method - Original Method Name: rollover_MakeTextPicture Part of the toolbar_Component, ©2001
				//   mitchenall.com Used with permission.
				
			: ($ModDate_d=!2001-09-17!) & ($Developer_t="MM")
				Fnd_Bttn_Cache_Image_Delete  // New method - Original Method Name: rollover_Cache_Image_Delete Part of the toolbar_Component, ©2001
				//   mitchenall.com Used with permission.
				Fnd_Bttn_Cache_Image_Get  // New method
				Fnd_Bttn_Cache_Startup  // New method - Original Method Name: rollover_Cache_Startup Part of the toolbar_Component, ©2001
				//   mitchenall.com Used with permission.
				Fnd_Bttn_GetPicture  // New method - Original Method Name: rollover_GetIconDisabled Part of the toolbar_Component, ©2001
				//   mitchenall.com Used with permission.
				Fnd_Bttn_GetPictureName  // New method
				Fnd_Bttn_MakeIconPicture  // New method
				
		End case 
		
	: (Year of($ModDate_d)=2000)
		//MARK:- 2000
		Case of 
			: ($Developer_t="JPR")  // 2000, month and day not recorded
				// Fnd_Msg_BlobToPicture  // New method
				// Fnd_Msg_PictureToBlob  // New method
				
		End case 
		
	: (Year of($ModDate_d)=0)  // Header carries a name but no date
		//MARK:- Undated
		Case of 
			: ($Developer_t="CS")
				// Compiler_Constants  // New method
				
			: ($Developer_t="DB")
				Fnd_Bttn_ColorToString  // New method
				Fnd_Pref_Iso2Utf8  // to match the Foundation naming conventions.
				
			: ($Developer_t="DR")
				Fnd_Find_Display  // New method - many years ago.
				Fnd_Find_Now  // New method - many years ago.
				
			: ($Developer_t="JPR")
				Fnd_Bttn_TextToPict  // New method - Original Method Name: JPR_TextToPict on 5/5/01
				
			: ($Developer_t="MM")
				Compiler_Fnd_Tlbr2  // New method - Created: 7/2/02 at 7:07 PM Part of the toolbar_Component, © mitchenall.com, 2001
				Fnd_Tlbr_ShortcutKeyName_Get  // New method - Created: 16/4/02 at 2:20 AM Toolbar Component - © mitchenall.com 2002
				
			: ($Developer_t="RL")
				Compiler_Fnd_Dict  // New method
				Fnd_Dict_DataType  // New method
				Fnd_Dict_GetArray  // New method
				Fnd_Dict_GetBoolean  // New method
				Fnd_Dict_GetDate  // New method
				Fnd_Dict_GetLongint  // New method
				Fnd_Dict_GetPointer  // New method
				Fnd_Dict_GetReal  // New method
				Fnd_Dict_GetText  // New method
				Fnd_Dict_GetTime  // New method
				Fnd_Dict_GetValue  // New method
				Fnd_Dict_HasKey  // New method
				Fnd_Dict_Init  // New method
				Fnd_Dict_IsValid  // New method
				Fnd_Dict_ItemCount  // New method
				Fnd_Dict_Key  // New method
				Fnd_Dict_Keys  // New method
				Fnd_Dict_Load  // New method
				Fnd_Dict_LoadFromBlob  // New method
				Fnd_Dict_LoadFromFile  // New method
				Fnd_Dict_LockInternalState  // New method
				Fnd_Dict_Name  // New method
				Fnd_Dict_New  // New method
				Fnd_Dict_Release  // New method
				Fnd_Dict_Remove  // New method
				Fnd_Dict_Retain  // New method
				Fnd_Dict_RetainCount  // New method
				Fnd_Dict_Save  // New method
				Fnd_Dict_SaveToBlob  // New method
				Fnd_Dict_SaveToFile  // New method
				Fnd_Dict_SetArray  // New method
				Fnd_Dict_SetBoolean  // New method
				Fnd_Dict_SetDate  // New method
				Fnd_Dict_SetLongint  // New method
				Fnd_Dict_SetPointer  // New method
				Fnd_Dict_SetReal  // New method
				Fnd_Dict_SetText  // New method
				Fnd_Dict_SetTime  // New method
				Fnd_Dict_SetValue  // New method
				Fnd_Dict_Values  // New method
				
			: ($Developer_t="TD")
				Fnd_Date_Calendar  // New method - Tom Dillon's Date Entry component. This method originally named DE_DisplayCalendar.
				Fnd_Date_CalendarSetDate  // New method - Modifed by Dave Batton on Mar 27, 2005
				Fnd_Date_EntryFilter  // New method - DataCraft
				Fnd_Date_StringToDate  // New method - DataCraft
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_CalendarDayCell  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton10_i  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton11_i  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton12_i  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton3_i  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton4_i  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton5_i  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton6_i  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton7_i  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton7_i1  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton8_i  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton8_i1  // New method
				// Form: Fnd_Date_CalendarPopup/Fnd_Date_OffscreenButton9_i  // New method
				// Form: Fnd_Date_CalendarPopup/method  // New method - Tom Dillon's Date Entry component.
				
			: ($Developer_t="VT")
				Fnd_Loc_ArrayToList  // New method - Date created : 06/17/11, 15:36:24
				
			: ($Developer_t="WBS")
				Compiler_Fnd_File  // New method
				Fnd_FCS_WriteDocumentation  // New method
				// Fnd_Log_SilentError  // New method
				Fnd_Shell_WriteComments  // New method
				// aaa_Test_Fnd  // New method
				
		End case 
		
		
End case 
