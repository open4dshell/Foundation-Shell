// ----------------------------------------------------
// Object Method: btn_layout (Layout menu button)

// An unrendered button over dropdown_layout, which only displays the layout in force and so
//   looks like the other pop-ups; the click opens the dynamic menu.
//   The click opens the Layout menu (Fnd_Out_LayoutMenuShow) just below the button; Form.layoutChoiceMap
//   carries one entry per menu item, built by Fnd_Out_ViewOptionsRedraw, so what to do about the
//   pick doesn't need re-parsing the display text ("Name (edited)", "Name (Shared)"...).

// An action needing a name or a confirmation (Save As.../Rename.../Save as
//   Application Layout.../Delete...) is sent at once with prompt:True and no name: the
//   Request or CONFIRM is shown by Fnd_Out_ViewOptionsApply, in the list's own
//   process - a dialog opened from here sits behind this floating palette. A
//   cancel is reflected by Apply's own republish.

// "Publish Layout..." (publishShared) prompts for its name the same way; the
//   shared-default toggle (sharedDefault) needs none and names the layout in force.

// "Manage Layouts..." (manageLayouts) is sent the same way: its dialog is opened by
//   Fnd_Out_ViewOptionsApply, in the list's own process.

// "Save" (no dialog) sends the "save" action naming the layout in force;
//   Fnd_Out_ViewOptionsApply decides from the layout's kind what saving means.

// Created by Wayne Stewart (Claude) on 2026-09-15
//     FND-72 Phase B2
// ----------------------------------------------------

var $entry_o : Object
var $index_i; $left_i; $top_i; $right_i; $bottom_i : Integer

OBJECT GET COORDINATES(*; "btn_layout"; $left_i; $top_i; $right_i; $bottom_i)
$index_i:=Fnd_Out_LayoutMenuShow(Form.layoutChoiceMap; $left_i; $bottom_i)

If ($index_i>=0)
	$entry_o:=Form.layoutChoiceMap[$index_i]

	Case of

		: ($entry_o.kind="layout")
			Fnd_Out_ViewOptionsSend("layout"; New object("name"; $entry_o.name))

		: ($entry_o.name="save")
			Fnd_Out_ViewOptionsSend("save"; New object("name"; Form.state.layout))

		: ($entry_o.name="sharedDefault")
			Fnd_Out_ViewOptionsSend("sharedDefault"; New object("name"; Form.state.layout))

		: (($entry_o.name="publishShared") || ($entry_o.name="saveAs") || ($entry_o.name="rename") || ($entry_o.name="delete") || ($entry_o.name="saveBuiltIn") || ($entry_o.name="deleteBuiltIn") || ($entry_o.name="manageLayouts"))
			Fnd_Out_ViewOptionsSend($entry_o.name; New object("prompt"; True))

	End case
End if
