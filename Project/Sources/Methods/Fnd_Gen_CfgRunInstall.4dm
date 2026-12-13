//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgRunInstall

// What the Configurator's Install button does: carries out the items ticked for Install (see
//   Fnd_Gen_CfgInstall), shows the results in the web area, one line for each, clears the ticks of
//   the items carried out, and leaves the dialog open with Install greyed out and Cancel reading
//   Done. If an item says a restart is needed, asks whether to restart now. Does nothing when no
//   item is ticked. Call it from the form's objects only.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

var $results_c : Collection
var $item_o : Object

If (Form.items.query("kind = :1 AND state = :2 AND available = :3"; "install"; True; True).length>0)
	Fnd_Gen_CfgOptionsSave

	$results_c:=Fnd_Gen_CfgInstall(Form.items)

	For each ($item_o; Form.items.query("kind = :1 AND state = :2"; "install"; True))
		$item_o.state:=False
		$item_o.mark:=Choose(Bool($item_o.done); "➖"; "")
	End for each

	Form.finished:=True
	Fnd_Gen_CfgFormUpdate
	Form.pageFile:=Fnd_Gen_CfgPageShow(Fnd_Gen_CfgPageHtml(Null; $results_c); String(Form.pageFile))

	If ($results_c.query("needsRestart = :1"; True).length>0)
		CONFIRM("Some changes take effect only after a restart. Restart now?"; "Restart"; "Later")

		If (OK=1)
			RESTART 4D
		End if
	End if
End if
