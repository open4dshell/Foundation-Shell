//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconUpdate

// Brings the icon converter's controls in step with its list, Form.icons: Convert is enabled when at
//   least one icon is ticked, Remove when a row is selected and Clear when there is a row. Call it
//   from the converter's form and objects only.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

var $ticked_b; $selected_b; $any_b : Boolean

$any_b:=(Form.icons.length>0)
$ticked_b:=(Form.icons.query("convert = :1"; True).length>0)
$selected_b:=((Form.sel#Null) && (Form.sel.length>0))

OBJECT SET ENABLED(*; "btn_convert"; $ticked_b)
OBJECT SET ENABLED(*; "btn_remove"; $selected_b)
OBJECT SET ENABLED(*; "btn_clear"; $any_b)
