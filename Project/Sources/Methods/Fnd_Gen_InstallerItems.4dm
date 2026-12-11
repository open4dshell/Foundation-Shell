//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_InstallerItems ($missingOnly_b) --> Collection

// The one list of what Foundation installs in a host database: its tables, hook methods, host
//   methods, the combined compiler method and the forms its windows are built on, in that order.
//   Each element is an object with "kind" ("table", "hook", "host", "compiler" or "form") and
//   "name". Pass True to get only those not yet in the host, followed by the tables already there
//   that need upgrading (kind "upgrade", name the table: see Fnd_Gen_TableUpgradeReason). The
//   full list never holds upgrades. A form counts as missing only when the host has no folder of
//   that name in its Forms folder, and only in a host that is a project: a binary host never
//   lists forms.

// Access: Private

// Parameters:
//   $missingOnly_b : Boolean : True to list only the items missing from the host (optional, default False)

// Returns:
//   $items_c : Collection : Objects with kind and name

// Created by Wayne Stewart (Claude) on 2026-11-15
// Wayne Stewart (Claude), 2026-12-12 - Fnd_Tlbr_ToolbarClassic and Fnd_Tlbr_ToolbarModern
// ----------------------------------------------------

#DECLARE($missingOnly_b : Boolean)->$items_c : Collection

var $all_c : Collection
var $item_o : Object
var $table_t; $reason_t : Text

$all_c:=New collection

$all_c.push(New object("kind"; "table"; "name"; "Fnd_Pref"))
$all_c.push(New object("kind"; "table"; "name"; "Fnd_List"))
$all_c.push(New object("kind"; "table"; "name"; "Fnd_SqNo"))

$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_IO_DisplayRecord"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_IO_DisplayTable"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_IO_InputFormButton"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_IO_InputFormMethod"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_IO_OnValidate"))  // Added 2026-11-27: On Validate code for input forms opened with DIALOG
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_IO_OutputFormMethod"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_IO_SelectionChanged"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_List_SetEditableLists"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Menu_UpdateMenuBar"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Rec_Delete"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Rec_New"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_Administration"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_Find"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_InitPlugins"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_ModifyRecords"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_NavPalette"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_OpenTable"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_Print"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_QueryEditor"))  // Added Walt Nelson (2/18/10)
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_Quit"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_Setup"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_Sort"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_SpecialFunctions"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_Startup"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Shell_VirtualStructure"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_SqNo_SetIDField"))  // Added Walt Nelson Apr 25 2009
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Tbl_UserCanDisplay"))  // Added 2026-11-10
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Out_RowStyle"))  // Created here, not by Fnd_Gen_Init: only hosts using Fnd_Out need it
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Out_ContextMenu"))  // Likewise: the list's right-click menu, which the host builds and handles
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Out_SearchFields"))  // Likewise: the fields the list's search box looks in
$all_c.push(New object("kind"; "hook"; "name"; "Fnd_Hook_Out_Search"))  // Likewise: the optional query of the host's own

$all_c.push(New object("kind"; "host"; "name"; "Fnd_Host_ExecuteFormula"))
$all_c.push(New object("kind"; "host"; "name"; "Fnd_Host_GetIntegerValue"))
$all_c.push(New object("kind"; "host"; "name"; "Fnd_Host_GetFormProperties"))
$all_c.push(New object("kind"; "host"; "name"; "Fnd_Host_ArrayToList"))  // added wwn (07/01/09)
$all_c.push(New object("kind"; "host"; "name"; "Fnd_Host_ListToArray"))
$all_c.push(New object("kind"; "host"; "name"; "Fnd_Host_GetPictureFromLibrary"))
$all_c.push(New object("kind"; "host"; "name"; "Fnd_Host_Tlbr_SetBtnPict"))  //[1] Added by: John Craig (8/17/09)
$all_c.push(New object("kind"; "host"; "name"; "Fnd_Host_Tlbr_ButtonClck"))  // Modified by: Walt Nelson (3/1/10)
$all_c.push(New object("kind"; "host"; "name"; "Fnd_Host_IO_DisplayDialog"))  // Jun 11, 2010 15:11:06 -- I.Barclay Berry for iLBListMagic
$all_c.push(New object("kind"; "host"; "name"; "Fnd_Host_SaveList"))  // Modified by: Walt Nelson (2/3/11) for proper updating of 4D Lists

$all_c.push(New object("kind"; "compiler"; "name"; "Compiler_Fnd_HookAndHost"))

$all_c.push(New object("kind"; "form"; "name"; "Fnd_Tlbr_Toolbar"))  // A copy of Fnd_Tlbr_ToolbarClassic until Fnd_Dev_ToolbarMode swaps it
$all_c.push(New object("kind"; "form"; "name"; "Fnd_Tlbr_ToolbarClassic"))  // Stored for Fnd_Dev_ToolbarMode
$all_c.push(New object("kind"; "form"; "name"; "Fnd_Tlbr_ToolbarModern"))  // Stored for Fnd_Dev_ToolbarMode
$all_c.push(New object("kind"; "form"; "name"; "Fnd_IO_InputForm"))
$all_c.push(New object("kind"; "form"; "name"; "Fnd_IO_InputTemplate"))  // Inherits Fnd_IO_InputForm
$all_c.push(New object("kind"; "form"; "name"; "Fnd_IO_OutputTemplate"))  // Inherits Fnd_Tlbr_Toolbar
$all_c.push(New object("kind"; "form"; "name"; "Fnd_Out"))  // Inherits Fnd_Tlbr_Toolbar

If ($missingOnly_b)
	$items_c:=New collection

	For each ($item_o; $all_c)

		Case of
			: ($item_o.kind="table")
				If (Not(Fnd_Gen_TableExists($item_o.name)))
					$items_c.push($item_o)
				End if

			: ($item_o.kind="form")
				// Only a project host has a Forms folder to look in
				If (Folder("/PROJECT/"; *).folder("Sources").exists && Not(Folder("/PROJECT/"; *).folder("Sources/Forms/"+$item_o.name).exists))
					$items_c.push($item_o)
				End if

			Else
				If (Fnd_Shell_DoesMethodExist($item_o.name)=0)
					$items_c.push($item_o)
				End if
		End case

	End for each

	// Tables an earlier Foundation made, which have no primary key or are not journaled
	For each ($table_t; New collection("Fnd_Pref"; "Fnd_List"; "Fnd_SqNo"; "Fnd_Log"; "Fnd_Reg"))

		If (Fnd_Gen_TableExists($table_t))
			$reason_t:=Fnd_Gen_TableUpgradeReason($table_t)

			If ($reason_t#"")
				$items_c.push(New object("kind"; "upgrade"; "name"; $table_t; "reason"; $reason_t))
			End if
		End if

	End for each

Else
	$items_c:=$all_c
End if
