//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_BuildMenuBar

// Builds Foundation's menu bar and its six menus, and stores their references and the item numbers
//   the module enables and disables on Storage.Fnd.Menu. Returns the menu bar's reference.

// Access: Private

// Parameters: None

// Returns:
//   $theMenuReference_t : Text : The menu bar reference, also Storage.Fnd.Menu.menuBar

// Created by Dave Batton on Sep 26, 2007
// wwn (07/02/09) uncommented this line because ◊Fnd_Menu_WindowMenu_s was blank
// wwn 10/20/09 uncommented line 81 to call Foundation Preferences instead of 4D's
// SET MENU ITEM METHOD(◊Fnd_Menu_EditMenu_s;-1;"Fnd_Menu_Preferences")
// Uncommented line 49 to put Quit command under the Application menu instead of File menu - Barclay Barry
// SET MENU ITEM PROPERTY(◊Fnd_Menu_FileMenu_s;-1;Associated Standard Action ;Quit Action )
// Modified by Ed Heckman, October 27, 2015
// Modified by: Dave Nasralla (5/1/18) - SET MENU ITEM PROPERTY calls updated with new ak constants (Standard actions fail with old constants if method is modified)
// JDH 20230207 Find Related menu Item added
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-12 - View Options item only when Fnd_Out_ViewOptionsShow allows it
// ----------------------------------------------------

#DECLARE()->$theMenuReference_t : Text

var $fileMenu_t; $editMenu_t; $enterMenu_t; $selectMenu_t; $toolsMenu_t; $windowMenu_t; $menuBar_t : Text
var $items_o : Object

// Built into locals, then stored in one go, so no process sees a half-built menu bar.
$items_o:=New object  // The item numbers Fnd_Menu_EnableDisableItems and Fnd_Out_ViewOptionsFront use

$fileMenu_t:=Create menu
APPEND MENU ITEM($fileMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "FileOpenTable"))
SET MENU ITEM METHOD($fileMenu_t; -1; "Fnd_Menu_OpenTable")
APPEND MENU ITEM($fileMenu_t; "(-")  // Separator line
APPEND MENU ITEM($fileMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "FileAdministration"))
SET MENU ITEM METHOD($fileMenu_t; -1; "Fnd_Menu_Administration")
APPEND MENU ITEM($fileMenu_t; "(-")  // Separator line
APPEND MENU ITEM($fileMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "FilePrint"))
SET MENU ITEM METHOD($fileMenu_t; -1; "Fnd_Menu_Print")
$items_o.filePrint:=Count menu items($fileMenu_t)
APPEND MENU ITEM($fileMenu_t; "(-")  // Separator line
APPEND MENU ITEM($fileMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "FileQuit"))
SET MENU ITEM PROPERTY($fileMenu_t; -1; Associated standard action name; ak quit)
SET MENU ITEM METHOD($fileMenu_t; -1; "Fnd_Menu_Quit")

$editMenu_t:=Create menu
APPEND MENU ITEM($editMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "EditUndo"))
SET MENU ITEM PROPERTY($editMenu_t; -1; Associated standard action name; ak undo)
APPEND MENU ITEM($editMenu_t; "(-")  // Separator line
APPEND MENU ITEM($editMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "EditCut"))
SET MENU ITEM PROPERTY($editMenu_t; -1; Associated standard action name; ak cut)
APPEND MENU ITEM($editMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "EditCopy"))
SET MENU ITEM PROPERTY($editMenu_t; -1; Associated standard action name; ak copy)
APPEND MENU ITEM($editMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "EditPaste"))
SET MENU ITEM PROPERTY($editMenu_t; -1; Associated standard action name; ak paste)
APPEND MENU ITEM($editMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "EditClear"))
SET MENU ITEM PROPERTY($editMenu_t; -1; Associated standard action name; ak clear)
APPEND MENU ITEM($editMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "EditSelectAll"))
SET MENU ITEM PROPERTY($editMenu_t; -1; Associated standard action name; ak select all)
APPEND MENU ITEM($editMenu_t; "(-")  // Separator line
APPEND MENU ITEM($editMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "EditPreferences"))
SET MENU ITEM PROPERTY($editMenu_t; -1; Associated standard action name; ak database settings)
SET MENU ITEM METHOD($editMenu_t; -1; "Fnd_Menu_Preferences")

$enterMenu_t:=Create menu
APPEND MENU ITEM($enterMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "EnterNewRecord"))
SET MENU ITEM METHOD($enterMenu_t; -1; "Fnd_Menu_NewRecord")
APPEND MENU ITEM($enterMenu_t; "(-")  // Separator line
APPEND MENU ITEM($enterMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "EnterModifyRecords"))
SET MENU ITEM METHOD($enterMenu_t; -1; "Fnd_Menu_ModifyRecords")
$items_o.enterModifyRecords:=Count menu items($enterMenu_t)
APPEND MENU ITEM($enterMenu_t; "(-")  // Separator line
APPEND MENU ITEM($enterMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "EnterDeleteSubset"))
SET MENU ITEM METHOD($enterMenu_t; -1; "Fnd_Menu_Delete")
$items_o.enterDeleteSubset:=Count menu items($enterMenu_t)

$selectMenu_t:=Create menu
APPEND MENU ITEM($selectMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "SelectShowAll"))
SET MENU ITEM METHOD($selectMenu_t; -1; "Fnd_Menu_ShowAll")
APPEND MENU ITEM($selectMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "SelectShowSubset"))
SET MENU ITEM METHOD($selectMenu_t; -1; "Fnd_Menu_ShowSubset")
$items_o.selectShowSubset:=Count menu items($selectMenu_t)
APPEND MENU ITEM($selectMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "SelectOmitSubset"))
SET MENU ITEM METHOD($selectMenu_t; -1; "Fnd_Menu_OmitSubset")
$items_o.selectOmitSubset:=Count menu items($selectMenu_t)
APPEND MENU ITEM($selectMenu_t; "(-")  // Separator line
APPEND MENU ITEM($selectMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "SelectFind"))
SET MENU ITEM METHOD($selectMenu_t; -1; "Fnd_Menu_Find")
APPEND MENU ITEM($selectMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "SelectQueryEditor"))
SET MENU ITEM METHOD($selectMenu_t; -1; "Fnd_Menu_QueryEditor")
APPEND MENU ITEM($selectMenu_t; "(-")  // Separator line
APPEND MENU ITEM($selectMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "SelectSort"))
SET MENU ITEM METHOD($selectMenu_t; -1; "Fnd_Menu_Sort")
$items_o.selectSort:=Count menu items($selectMenu_t)
APPEND MENU ITEM($selectMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "SelectSortEditor"))
SET MENU ITEM METHOD($selectMenu_t; -1; "Fnd_Menu_SortOrderEditor")
$items_o.selectSortEditor:=Count menu items($selectMenu_t)
APPEND MENU ITEM($selectMenu_t; "(-")  // Separator line
If (Fnd_Out_ViewOptionsShow(Fnd_Out_ViewOptionsPanel))  // A developer may hide it: then the item is left out, not disabled
	APPEND MENU ITEM($selectMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "SelectViewOptions"))
	SET MENU ITEM METHOD($selectMenu_t; -1; "Fnd_Menu_ViewOptions")
	$items_o.selectViewOptions:=Count menu items($selectMenu_t)
End if 
APPEND MENU ITEM($selectMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "SelectFitColumns"))
SET MENU ITEM METHOD($selectMenu_t; -1; "Fnd_Menu_FitColumns")
SET MENU ITEM SHORTCUT($selectMenu_t; -1; "R"; Option key mask)  // Cmd-Option-R, as iLB's column reset was
$items_o.selectFitColumns:=Count menu items($selectMenu_t)
APPEND MENU ITEM($selectMenu_t; "(-")  // Separator line
APPEND MENU ITEM($selectMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "SelectFindRelated"))
SET MENU ITEM METHOD($selectMenu_t; -1; "Fnd_Menu_FindRelated")
$items_o.selectFindRelated:=Count menu items($selectMenu_t)

$toolsMenu_t:=Create menu
APPEND MENU ITEM($toolsMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "ToolsNavPalette"))
SET MENU ITEM METHOD($toolsMenu_t; -1; "Fnd_Menu_NavPalette")
$items_o.toolsNavPalette:=Count menu items($toolsMenu_t)  // Counted in the Tools menu; the old code counted the Select menu, so the item was never disabled
APPEND MENU ITEM($toolsMenu_t; "(-")  // Separator line
APPEND MENU ITEM($toolsMenu_t; Fnd_Loc_GetString("Fnd_Menu"; "ToolsSpecialFunctions"))
SET MENU ITEM METHOD($toolsMenu_t; -1; "Fnd_Menu_SpecialFunctions")

$windowMenu_t:=Create menu  // Filled by Fnd_Menu_Window_Update

$menuBar_t:=Create menu
APPEND MENU ITEM($menuBar_t; Fnd_Loc_GetString("Fnd_Menu"; "FileMenu"); $fileMenu_t)
APPEND MENU ITEM($menuBar_t; Fnd_Loc_GetString("Fnd_Menu"; "EditMenu"); $editMenu_t)
APPEND MENU ITEM($menuBar_t; Fnd_Loc_GetString("Fnd_Menu"; "EnterMenu"); $enterMenu_t)
APPEND MENU ITEM($menuBar_t; Fnd_Loc_GetString("Fnd_Menu"; "SelectMenu"); $selectMenu_t)
APPEND MENU ITEM($menuBar_t; Fnd_Loc_GetString("Fnd_Menu"; "ToolsMenu"); $toolsMenu_t)
APPEND MENU ITEM($menuBar_t; Fnd_Loc_GetString("Fnd_Menu"; "WindowMenu"); $windowMenu_t)

Use (Storage.Fnd.Menu)
	Storage.Fnd.Menu.menuBar:=$menuBar_t
	Storage.Fnd.Menu.fileMenu:=$fileMenu_t
	Storage.Fnd.Menu.editMenu:=$editMenu_t
	Storage.Fnd.Menu.enterMenu:=$enterMenu_t
	Storage.Fnd.Menu.selectMenu:=$selectMenu_t
	Storage.Fnd.Menu.toolsMenu:=$toolsMenu_t
	Storage.Fnd.Menu.windowMenu:=$windowMenu_t
	Storage.Fnd.Menu.items:=OB Copy($items_o; ck shared; Storage.Fnd.Menu)  // groupWith, or the copy is refused (-10724)
End use 

$theMenuReference_t:=$menuBar_t
