//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgFormUpdate ({$showPage_b : Boolean})

// Brings the controls of the Configurator's form (Fnd_Dev_Configurator) into line with the row
//   selected: the button for that row (Add to Install, Remove from Install or Open), the choices
//   that belong to the row (loaded from its options into Form.optClassic, Form.optModern,
//   Form.optIconClassic, Form.optIconModern, Form.optIconLight, Form.optPrefWindow,
//   Form.optPrefLayout and Form.optPrefToolbar), Install, which is enabled only while an item is
//   ticked, and Cancel, which reads Done once Install has run. With $showPage_b True it also shows
//   the row's page, or the welcome page when there is no row. Form.cur is the selected item.
//   Call it from the form or its objects only.

// Access: Private

// Parameters:
//   $showPage_b : Boolean : True to show the page of the selected row (optional, default False)

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($showPage_b : Boolean)

var $id_t : Text
var $item_o : Object
var $available_b; $any_b : Boolean

$item_o:=Form.cur
$id_t:=""
$available_b:=False

If ($item_o#Null)
	$id_t:=String($item_o.id)
	$available_b:=Bool($item_o.available)
End if

// The choices of the selected row go into the controls, which start empty
Form.optClassic:=False
Form.optModern:=False
Form.optIconClassic:=False
Form.optIconModern:=False
Form.optIconLight:=False
Form.optPrefWindow:=False
Form.optPrefLayout:=False
Form.optPrefToolbar:=False

If (($item_o#Null) && ($item_o.options#Null))
	Case of
		: ($id_t="toolbarMode")
			Form.optClassic:=(String($item_o.options.mode)="classic")
			Form.optModern:=(String($item_o.options.mode)="modern")

		: ($id_t="iconSets")
			Form.optIconClassic:=Bool($item_o.options.classic)
			Form.optIconModern:=Bool($item_o.options.modern)
			Form.optIconLight:=Bool($item_o.options.light)

		: ($id_t="prefsReset")
			Form.optPrefWindow:=Bool($item_o.options.window)
			Form.optPrefLayout:=Bool($item_o.options.layout)
			Form.optPrefToolbar:=Bool($item_o.options.toolbar)
	End case
End if

OBJECT SET VISIBLE(*; "opt_mode_@"; ($available_b && ($id_t="toolbarMode")))
OBJECT SET VISIBLE(*; "opt_icons_@"; ($available_b && ($id_t="iconSets")))
OBJECT SET VISIBLE(*; "opt_prefs_@"; ($available_b && ($id_t="prefsReset")))

// The button for the row
Case of
	: ($item_o=Null)
		OBJECT SET TITLE(*; "btn_action"; "Add to Install")

	: ($item_o.kind="tool")
		OBJECT SET TITLE(*; "btn_action"; "Open…")

	: (Bool($item_o.state))
		OBJECT SET TITLE(*; "btn_action"; "Remove from Install")

	Else
		OBJECT SET TITLE(*; "btn_action"; "Add to Install")
End case

OBJECT SET ENABLED(*; "btn_action"; $available_b)

$any_b:=(Form.items.query("kind = :1 AND state = :2 AND available = :3"; "install"; True; True).length>0)
OBJECT SET ENABLED(*; "btn_install"; $any_b)
OBJECT SET TITLE(*; "btn_cancel"; Choose(Bool(Form.finished); "Done"; "Cancel"))

If ($showPage_b)
	// The hooks page shows at once and is counted afterwards, as the count takes a moment
	If (($id_t="hooks") && ($item_o.hookCount=Null) && (Not(Bool($item_o.checking))))
		$item_o.checking:=True
		CALL FORM(Current form window; "Fnd_Gen_CfgHookCount")
	End if
	
	Form.pageFile:=Fnd_Gen_CfgPageShow(Fnd_Gen_CfgPageHtml($item_o); String(Form.pageFile))
End if
