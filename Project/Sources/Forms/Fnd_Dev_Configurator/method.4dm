// ----------------------------------------------------
// Form Method: Fnd_Dev_Configurator

// On Load setup, and on On Activate the hook count is dropped after a hook review. Everything else lives on the objects, and the shared machinery (menu bar,
//   close box as Cancel, close-all and quit) is Fnd_Gen_FormMethod's.

// State is the Form object, made by Fnd_Dev_Configurator:
//   Form.items      the items of Fnd_Gen_CfgItems, each with its tick (state and mark) and options
//   Form.cur        the selected item, or Null
//   Form.finished   True once Install has run; Cancel then reads Done
//   Form.pageFile   the temporary file the web area is showing (see Fnd_Gen_CfgPageShow)
//   Form.optClassic, optModern, optIconClassic, optIconModern, optIconLight, optPrefWindow,
//   Form.optPrefLayout, optPrefToolbar   the choice controls' values (see Fnd_Gen_CfgFormUpdate)

// Created by Wayne Stewart (Claude) on 2026-12-12
// Wayne Stewart, 2026-12-16 - The selected item is recognised by its id; comparing objects failed on 20 LTS
// ----------------------------------------------------

var $hooks_o : Object

Case of

	: (Form event code=On Load)
		SET WINDOW TITLE("Foundation Configurator")
		OBJECT SET TITLE(*; "btn_cancel"; "Cancel")
		OBJECT SET TITLE(*; "btn_install"; "Install")

		// No row is selected yet: the welcome page, and the buttons that act on a row are off
		Form.cur:=Null
		Fnd_Gen_CfgFormUpdate(True)
		
	: (Form event code=On Activate)
		// Back from the hook review: the hooks page counts again
		$hooks_o:=Form.items.query("id = :1"; "hooks").first()
		If (($hooks_o#Null) && Bool($hooks_o.recount))
			$hooks_o.recount:=False
			$hooks_o.hookCount:=Null
			If ((Form.cur#Null) && (Form.cur.id="hooks"))  // Comparing two objects raises error 15 on 20 LTS
				Fnd_Gen_CfgFormUpdate(True)
			End if
		End if
End case

Fnd_Gen_FormMethod
