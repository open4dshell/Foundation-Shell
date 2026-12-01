//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsSend ($inAction_t : Text; $inExtra_o : Object)

// The palette's single outbound path: every object method that needs the
//   front list to act (a checkbox tick, a popup change, a layout action, a
//   disclosure click, Reset to Standard) builds the action-specific extra
//   properties and calls this rather than writing CALL FORM directly. Runs in
//   the palette's own form context; the front list's form context (a
//   different one, in the same process) is reached through Storage.Fnd.Out.
//   frontWindow, matching how Phase A's chk_visible already did it.

// $inExtra_o's properties are merged onto a copy of Form.state (which already
//   carries tableName/layout/edited/textSize/rowHeight/visibleColumns/
//   layouts/developerMode/collapsed); Form.candidates - the full, currently
//   edited set - is always attached as state.candidates, since
//   Fnd_Out_ViewOptionsApply's "apply" action reads visibility straight off
//   it. Actions that don't need it (layout/save/saveAs/rename/delete/reset/offer/
//   saveBuiltIn/deleteBuiltIn/collapse) simply ignore the extra property.

// Access: Private

// Parameters:
//   $inAction_t : Text : One of Fnd_Out_ViewOptionsApply's actions
//   $inExtra_o : Object : Action-specific properties to merge onto the state
//               sent (name, oldName, newName, path, offered, block, collapsed,
//               textSize, rowHeight - see Fnd_Out_ViewOptionsApply's header)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
//     FND-72 Phase B2
// ----------------------------------------------------

#DECLARE($inAction_t : Text; $inExtra_o : Object)

var $state_o : Object
var $key_t : Text

$state_o:=OB Copy(Form.state)
$state_o.candidates:=Form.candidates

If ($inExtra_o#Null)

	For each ($key_t; $inExtra_o)
		$state_o[$key_t]:=$inExtra_o[$key_t]
	End for each

End if

If (Storage.Fnd.Out.frontWindow#0)
	CALL FORM(Storage.Fnd.Out.frontWindow; "Fnd_Out_ViewOptionsApply"; $state_o; $inAction_t)
End if
