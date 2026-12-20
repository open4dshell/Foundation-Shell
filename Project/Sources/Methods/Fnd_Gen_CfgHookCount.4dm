//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgHookCount

// Counts the hook methods that hold the developer's own code and that Foundation has since changed
//   (see Fnd_Gen_HookStates), keeps the count in the Configurator's hooks item as hookCount, and
//   shows the hooks page again if it is the one selected. The Configurator calls it with CALL FORM
//   once the hooks page is showing, so the page appears before the count, and 4D's progress bar
//   shows while it counts. Call it in the Configurator's window only.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-13
// Wayne Stewart, 2026-12-16 - The selected item is recognised by its id; comparing objects failed on 20 LTS
// ----------------------------------------------------

var $progress_i : Integer
var $item_o : Object

$item_o:=Form.items.query("id = :1"; "hooks").first()

If ($item_o#Null)
	$progress_i:=Fnd_Gen_CfgProgressNew("Checking the hook methods"; -1; "Comparing each with Foundation's current version")
	
	$item_o.hookCount:=Fnd_Gen_HookStates.query("offer # :1"; "replace").length
	
	Progress QUIT($progress_i)
	$item_o.checking:=False

	If ((Form.cur#Null) && (Form.cur.id="hooks"))  // Comparing two objects raises error 15 on 20 LTS
		Fnd_Gen_CfgFormUpdate(True)
	End if
End if
