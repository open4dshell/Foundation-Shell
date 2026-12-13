// ----------------------------------------------------
// Form Method: Fnd_Gen_CfgIconConverter

// On Load setup only. Everything else lives on the objects, and the shared machinery (menu bar,
//   close box as Cancel, close-all and quit) is Fnd_Gen_FormMethod's.

// State is the Form object, made by Fnd_Gen_CfgIconConverter:
//   Form.icons    the list's icons, one row each (see Fnd_Gen_CfgIconGroup)
//   Form.sel      the selected rows' icons
//   Form.cur      the current row's icon
//   Form.prompt   the text in the drop area
//   Form.status   the line under the list

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

Case of
	
	: (Form event code=On Load)
		SET WINDOW TITLE("Toolbar Icon Converter")
		Fnd_Gen_CfgIconUpdate
		Fnd_Gen_CfgIconHostLoad  // The host's own toolbar pictures, when it set a folder
End case 

Fnd_Gen_FormMethod
