//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgOptionsSave

// Copies the choices in the Configurator's controls (Form.optClassic and the others; see
//   Fnd_Gen_CfgFormUpdate) into the options of the selected item, Form.cur, so that Install reads
//   them from the item. Call it from the choice controls' object methods.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

var $id_t : Text

If ((Form.cur#Null) && (Form.cur.options#Null))
	$id_t:=String(Form.cur.id)

	Case of
		: ($id_t="toolbarMode")
			Form.cur.options.mode:=Choose(Bool(Form.optModern); "modern"; "classic")

		: ($id_t="iconSets")
			Form.cur.options.classic:=Bool(Form.optIconClassic)
			Form.cur.options.modern:=Bool(Form.optIconModern)
			Form.cur.options.light:=Bool(Form.optIconLight)

		: ($id_t="prefsReset")
			Form.cur.options.window:=Bool(Form.optPrefWindow)
			Form.cur.options.layout:=Bool(Form.optPrefLayout)
			Form.cur.options.toolbar:=Bool(Form.optPrefToolbar)
	End case
End if
