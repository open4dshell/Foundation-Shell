//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Menu

// Unit tests for the menu bar Fnd_Menu keeps on Storage.Fnd.Menu: the seven menu
//   references, the menu bar's titles, and the item numbers the module enables
//   and disables. Nothing here sets the menu bar or needs a window.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-09
// ----------------------------------------------------

var $menuBar_t; $result_t; $expected_t : Text
var $count_i : Integer

Fnd_Menu_Init

//MARK:- Storage.Fnd.Menu holds the menu bar
Fnd_Test_Assert(Storage.Fnd.Menu#Null; "Storage.Fnd.Menu should exist after Fnd_Menu_Init")
Fnd_Test_Assert(Bool(Storage.Fnd.Menu.Initialized); "Storage.Fnd.Menu.Initialized should be True")
$menuBar_t:=String(Storage.Fnd.Menu.menuBar)
Fnd_Test_Assert($menuBar_t#""; "the menu bar reference should be set")
$count_i:=Count menu items($menuBar_t)
Fnd_Test_Assert($count_i=6; "the menu bar should have 6 menus but has "+String($count_i))
Fnd_Test_Assert(Fnd_Menu_BuildMenuBar=String(Storage.Fnd.Menu.menuBar); "Fnd_Menu_BuildMenuBar should return the stored menu bar")

//MARK:- the menus and their first items
// The localised strings may end in a shortcut such as "/A", which APPEND MENU ITEM consumes,
//   so a menu item's text is compared as the start of its string.
$result_t:=Get menu item(String(Storage.Fnd.Menu.fileMenu); 1)
$expected_t:=Fnd_Loc_GetString("Fnd_Menu"; "FileOpenTable")
Fnd_Test_Assert(Position($result_t; $expected_t)=1; "the File menu's first item should be Open Table but is \""+$result_t+"\"")
$result_t:=Get menu item(String(Storage.Fnd.Menu.selectMenu); 1)
$expected_t:=Fnd_Loc_GetString("Fnd_Menu"; "SelectShowAll")
Fnd_Test_Assert(Position($result_t; $expected_t)=1; "the Select menu's first item should be Show All but is \""+$result_t+"\"")
Fnd_Test_Assert(Count menu items(String(Storage.Fnd.Menu.windowMenu))=0; "the Window menu should start empty; Fnd_Menu_Window_Update fills it")

//MARK:- the item numbers point at the right items
$result_t:=Get menu item(String(Storage.Fnd.Menu.fileMenu); Num(Storage.Fnd.Menu.items.filePrint))
$expected_t:=Fnd_Loc_GetString("Fnd_Menu"; "FilePrint")
Fnd_Test_Assert(Position($result_t; $expected_t)=1; "items.filePrint should point at Print but points at \""+$result_t+"\"")
$result_t:=Get menu item(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectViewOptions))
$expected_t:=Fnd_Loc_GetString("Fnd_Menu"; "SelectViewOptions")
Fnd_Test_Assert(Position($result_t; $expected_t)=1; "items.selectViewOptions should point at View Options but points at \""+$result_t+"\"")
$result_t:=Get menu item(String(Storage.Fnd.Menu.toolsMenu); Num(Storage.Fnd.Menu.items.toolsNavPalette))
$expected_t:=Fnd_Loc_GetString("Fnd_Menu"; "ToolsNavPalette")
Fnd_Test_Assert(Position($result_t; $expected_t)=1; "items.toolsNavPalette should point at the Navigation Palette but points at \""+$result_t+"\"")
$result_t:=Get menu item(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectFindRelated))
$expected_t:=Fnd_Loc_GetString("Fnd_Menu"; "SelectFindRelated")
Fnd_Test_Assert(Position($result_t; $expected_t)=1; "items.selectFindRelated should point at Find Related but points at \""+$result_t+"\"")

//MARK:- Fnd.Menu
Fnd_Test_Assert(Fnd_Menu_MenuBarName="Fnd_Menu"; "the menu bar name should default to Fnd_Menu")
Fnd_Test_Assert(String(Fnd.Menu.menuName)="Fnd_Menu"; "Fnd.Menu.menuName should hold the default")

//MARK:- done
Fnd_Test_End
