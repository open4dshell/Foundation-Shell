//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_EnableDisableItems

// Here's where we enable or disable menu items based on the contents and
//   state of the frontmost window.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 28, 2003
// Modified by Dave Batton on Jan 22, 2004
//   Removed the attempt to disable the non-existant <>Fnd_Menu_EnterModifySelItem_i.
// Modified by Dave Batton on May 23, 2004
//   Added code to enable and disable the Window menu title.
// Modified by Dave Batton on Dec 8, 2005
//   Added support for the new Modify Records menu item.
// Modified by Dave Batton on Mar 26, 2007
//   Changed the <>Fnd_Menu_WindowMenu_i IP variables to process variables.
// Added by: Walt Nelson (3/3/10) Enable all menu items of the Window Menu
// Modified by: Doug Hall (2/7/2023)
//   Check for input form, to allow (enable) Print menu there.
//   Add "Find Related..." to the Select menu.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $noTable_b; $noSelection_b; $noUserSet_b : Boolean
var $recordsInList_i : Integer

// JDH 20230207 : To allow Print menu from an input form.
// --------
var $isInputForm_b : Boolean
$isInputForm_b:=(Fnd_Gen_CurrentFormType=Fnd_Gen_InputForm)
// --------

If (Fnd_Gen_CurrentFormType#Fnd_Gen_OutputForm)
	// Disable the items that are only valid with an output list.
	$noTable_b:=True
	$noSelection_b:=True
	$noUserSet_b:=True
Else 
	$noTable_b:=False
	
	If ((Fnd_Out_Active) && (Form.listData#Null))
		$recordsInList_i:=Form.listData.length  // A search replaces the list and leaves the classic selection alone
	Else 
		$recordsInList_i:=Records in selection(Fnd_Gen_CurrentTable->)
	End if 
	
	If ($recordsInList_i=0)
		$noSelection_b:=True
		$noUserSet_b:=True
	Else 
		$noSelection_b:=False
		Case of 
			: (Fnd_Out_Active)
				$noUserSet_b:=(Fnd_Gen_ComponentInfo("Fnd_Out"; "highlighted")="0")
			Else 
				$noUserSet_b:=(Records in set("UserSet")=0)
		End case 
	End if 
End if 

Fnd_Menu_EnableAllMenuItems(String(Storage.Fnd.Menu.fileMenu))
Fnd_Menu_EnableAllMenuItems(String(Storage.Fnd.Menu.editMenu))
Fnd_Menu_EnableAllMenuItems(String(Storage.Fnd.Menu.toolsMenu))
Fnd_Menu_EnableAllMenuItems(String(Storage.Fnd.Menu.windowMenu))  // Added by: Walt Nelson (3/3/10)


If ($noTable_b)
	Fnd_Menu_DisableAllMenuItems(String(Storage.Fnd.Menu.enterMenu))
	Fnd_Menu_DisableAllMenuItems(String(Storage.Fnd.Menu.selectMenu))
Else 
	Fnd_Menu_EnableAllMenuItems(String(Storage.Fnd.Menu.enterMenu))
	Fnd_Menu_EnableAllMenuItems(String(Storage.Fnd.Menu.selectMenu))
End if 

If ($noSelection_b)
	If (Not($isInputForm_b))  // JDH 20230207 Print Menu should be available for Input forms, too! Might be empty, though.
		DISABLE MENU ITEM(String(Storage.Fnd.Menu.fileMenu); Num(Storage.Fnd.Menu.items.filePrint))
	End if 
	DISABLE MENU ITEM(String(Storage.Fnd.Menu.enterMenu); Num(Storage.Fnd.Menu.items.enterModifyRecords))  // DB051206
	DISABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectSort))
	DISABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectSortEditor))
	DISABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectFindRelated))  // JDH 20230207
Else 
	ENABLE MENU ITEM(String(Storage.Fnd.Menu.fileMenu); Num(Storage.Fnd.Menu.items.filePrint))
	ENABLE MENU ITEM(String(Storage.Fnd.Menu.enterMenu); Num(Storage.Fnd.Menu.items.enterModifyRecords))  // DB051206
	ENABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectSort))
	ENABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectSortEditor))
	ENABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectFindRelated))  // JDH 20230207
End if 

If ($noUserSet_b)
	DISABLE MENU ITEM(String(Storage.Fnd.Menu.enterMenu); Num(Storage.Fnd.Menu.items.enterDeleteSubset))
	DISABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectShowSubset))
	DISABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectOmitSubset))
Else 
	ENABLE MENU ITEM(String(Storage.Fnd.Menu.enterMenu); Num(Storage.Fnd.Menu.items.enterDeleteSubset))
	ENABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectShowSubset))
	ENABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectOmitSubset))
End if 

//If (Size of array(◊Fnd_Menu_Window_Items_at)=0)  ` DB040523 - Added
//DISABLE MENU ITEM(◊Fnd_Menu_WindowMenu_s;0)  ` DB070326 - Changed from an IP variable to a process variable.
//Else 
//ENABLE MENU ITEM(◊Fnd_Menu_WindowMenu_s;0)  ` DB070326
//End if 

If (Process number("Fnd_Nav: Navigation Palette")>0)  // ### Not the best idea to hard-code this.
	// This currently isn't working the way I'd like it to.  We'll fix it later.
	DISABLE MENU ITEM(String(Storage.Fnd.Menu.toolsMenu); Num(Storage.Fnd.Menu.items.toolsNavPalette))
End if 

Fnd_Out_ViewOptionsFront  // FND-72: enable/disable and front/hide the View Options palette
