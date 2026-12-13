// ----------------------------------------------------
// Object Method: Fnd_Dev_Configurator.list_items

// On Selection Change shows the row's page and its choices; On Double Clicked does what the row's button does.

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

Case of
	: (Form event code=On Double Clicked)
		Fnd_Gen_CfgRowAction

	: (Form event code=On Selection Change)
		Fnd_Gen_CfgFormUpdate(True)
End case
