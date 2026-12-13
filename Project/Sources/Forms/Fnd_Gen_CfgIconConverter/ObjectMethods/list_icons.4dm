// ----------------------------------------------------
// Object Method: Fnd_Gen_CfgIconConverter.list_icons

// The list takes drops too. On Data Change checks the row again, since the name or a tick changed;
//   On Selection Change enables Remove. The Return trap is off while the list has the focus, so Return
//   finishes editing a name instead of converting.

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

var $row_i : Integer

Case of
	: (Form event code=On Data Change)
		$row_i:=FORM Event.row
		Fnd_Gen_CfgIconCheck(Form.icons[($row_i-1)])
		Fnd_Gen_CfgIconUpdate
		
	: (Form event code=On Selection Change)
		Fnd_Gen_CfgIconUpdate
		
	: (Form event code=On Drag Over)
		$0:=Fnd_Gen_CfgIconCanDrop
		
	: (Form event code=On Drop)
		Fnd_Gen_CfgIconDrop
		
	: (Form event code=On Getting Focus)
		OBJECT SET ENABLED(*; "btn_trapReturn"; False)
		
	: (Form event code=On Losing Focus)
		OBJECT SET ENABLED(*; "btn_trapReturn"; True)
End case 
