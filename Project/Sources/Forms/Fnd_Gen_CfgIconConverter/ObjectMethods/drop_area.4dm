// ----------------------------------------------------
// Object Method: Fnd_Gen_CfgIconConverter.drop_area

// On Drag Over accepts files and folders and nothing else; On Drop adds them to the list.

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

Case of
	: (Form event code=On Drag Over)
		$0:=Fnd_Gen_CfgIconCanDrop
		
	: (Form event code=On Drop)
		Fnd_Gen_CfgIconDrop
End case 
