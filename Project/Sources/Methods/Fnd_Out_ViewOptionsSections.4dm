//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsSections (action{; setting})

// Runs the View Options palette's Toolbar Appearance and List Appearance sections, in the
//   palette's form. Actions:
//   "load"    fills the toolbar drop-downs and lays the sections out (On Load)
//   "toggle"  a disclosure triangle was clicked: saves the state and lays out again
//   "toolbar" a toolbar drop-down changed; the setting names it
//   "reset"   removes the user's toolbar choices
//   "colours" paints the panel for the form's colour scheme (On Load)
//   "reopen"  closes the form so its process shows it again, after a scheme change
// A closed or hidden section gives its height to the column list.

// Access: Private

// Parameters:
//   $action_t : Text : The action
//   $setting_t : Text : The Fnd_Tlbr_Appearance setting, or "scheme" (optional)

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($action_t : Text; $setting_t : Text)

var $listShift_i; $columnsShift_i; $move_i : Integer
var $name_t; $value_t : Text
var $showToolbar_b; $toolbarOpen_b; $listOpen_b : Boolean
var $listHeader_c; $listContent_c : Collection
var $choice_o : Object

Case of
	: ($action_t="load")
		Form.openToolbar:=Fnd_Pref_GetBoolean("Fnd_Out: View Options Toolbar Open"; False)
		Form.openList:=Fnd_Pref_GetBoolean("Fnd_Out: View Options List Open"; True)
		Form.voListShift:=0  // How far the objects already are from their design positions
		Form.voColumnsShift:=0

		// The codes ride along in each drop-down's object, which 4D ignores
		Form.tbIcons:=New object("values"; New collection("Modern"; "Modern Light"; "Classic"); "codes"; New collection("Lucide"; "Phosphor"; "Classic"); "setting"; Fnd_Tlbr_Icons)
		Form.tbButtons:=New object("values"; New collection("Plain"; "Round"); "codes"; New collection("Plain"; "Round"); "setting"; Fnd_Tlbr_Buttons)
		Form.tbColour:=New object("values"; New collection("Single"; "Tinted"); "codes"; New collection("Single"; "Tinted"); "setting"; Fnd_Tlbr_Colour)
		Form.tbBackground:=New object("values"; New collection("Auto"; "Lighter"; "Darker"; "Clear"); "codes"; New collection("Auto"; "Lighter"; "Darker"; "Clear"); "setting"; Fnd_Tlbr_Background)
		Form.tbScheme:=New object("values"; New collection("Auto"; "Light"; "Dark"); "codes"; New collection(""; "Light"; "Dark"); "setting"; "scheme")
		Fnd_Out_ViewOptionsSections("current")
		Fnd_Out_ViewOptionsSections("layout")
		Fnd_Out_ViewOptionsSections("colours")

	: ($action_t="current")  // Each drop-down shows the setting in force
		For each ($choice_o; New collection(Form.tbIcons; Form.tbButtons; Form.tbColour; Form.tbBackground; Form.tbScheme))
			If ($choice_o.setting="scheme")
				$value_t:=Fnd_Tlbr_UserAppearance("scheme")
			Else
				$value_t:=Fnd_Tlbr_Appearance($choice_o.setting)
			End if
			$choice_o.index:=$choice_o.codes.indexOf($value_t)
			If ($choice_o.index<0)
				$choice_o.index:=0
			End if
		End for each

	: ($action_t="toggle")
		Fnd_Pref_SetBoolean("Fnd_Out: View Options Toolbar Open"; Bool(Form.openToolbar))
		Fnd_Pref_SetBoolean("Fnd_Out: View Options List Open"; Bool(Form.openList))
		Fnd_Out_ViewOptionsSections("layout")

	: ($action_t="toolbar")
		For each ($choice_o; New collection(Form.tbIcons; Form.tbButtons; Form.tbColour; Form.tbBackground; Form.tbScheme))
			If ($choice_o.setting=$setting_t)
				Fnd_Tlbr_UserAppearance($setting_t; $choice_o.codes[$choice_o.index])
			End if
		End for each
		Fnd_Tlbr_RedrawAll
		If ($setting_t="scheme")
			Fnd_Out_ViewOptionsSections("reopen")
		End if

	: ($action_t="reset")
		$value_t:=Fnd_Tlbr_UserAppearance("scheme")
		Fnd_Tlbr_UserAppearance(""; "")
		Fnd_Out_ViewOptionsSections("current")
		Fnd_Tlbr_RedrawAll
		If ($value_t#"")
			Fnd_Out_ViewOptionsSections("reopen")
		End if

	: ($action_t="reopen")
		// An open form keeps the scheme it was loaded with, so the palette's
		//   process shows it again in the same window
		Form.reopen:=True
		CANCEL

	: ($action_t="colours")
		// The panel's own colours, which 4D does not swap when the scheme changes
		//   under an open form; the controls follow the scheme themselves
		If (FORM Get color scheme="dark")
			OBJECT SET RGB COLORS(*; "bg_panel"; "#1E1E1E"; "#1E1E1E")
			OBJECT SET RGB COLORS(*; "rule_toolbar"; "#3D3D3D"; "#3D3D3D")
		Else
			OBJECT SET RGB COLORS(*; "bg_panel"; "#FFFFFF"; "#FFFFFF")
			OBJECT SET RGB COLORS(*; "rule_toolbar"; "#D9D9D9"; "#D9D9D9")
		End if

	: ($action_t="layout")
		// Heights in the design, where every section is open: the toolbar section's
		//   content is 134, the whole section with its triangle 164, and the
		//   list section's content 198
		$showToolbar_b:=Fnd_Out_ViewOptionsShow(Fnd_Out_ViewOptionsToolbar)
		$toolbarOpen_b:=$showToolbar_b & Bool(Form.openToolbar)
		$listOpen_b:=Bool(Form.openList)

		Case of
			: (Not($showToolbar_b))
				$listShift_i:=-164
			: (Not($toolbarOpen_b))
				$listShift_i:=-134
			Else
				$listShift_i:=0
		End case
		$columnsShift_i:=$listShift_i
		If (Not($listOpen_b))
			$columnsShift_i:=$columnsShift_i-198
		End if

		OBJECT SET VISIBLE(*; "disc_toolbar"; $showToolbar_b)
		OBJECT SET VISIBLE(*; "tb_@"; $toolbarOpen_b)

		$listHeader_c:=New collection("disc_list")
		$listContent_c:=New collection("label_font"; "dropdown_font"; "label_textSize"; "dropdown_textSize"; \
			"label_rowHeight"; "dropdown_rowHeight"; "input_rowPixels"; "label_rowPixels"; "label_vAlign"; "dropdown_vAlign"; \
			"label_spareWidth"; "dropdown_spareWidth"; "label_fill"; "rect_fill"; "btn_fill"; "label_altFill"; "rect_altFill"; \
			"btn_altFill"; "btn_visualReset"; "btn_visualDefault")

		$move_i:=$listShift_i-Num(Form.voListShift)
		If ($move_i#0)
			For each ($name_t; $listHeader_c.concat($listContent_c))
				OBJECT MOVE(*; $name_t; 0; $move_i)
			End for each
		End if
		For each ($name_t; $listContent_c)
			OBJECT SET VISIBLE(*; $name_t; $listOpen_b)
		End for each

		$move_i:=$columnsShift_i-Num(Form.voColumnsShift)
		If ($move_i#0)
			OBJECT MOVE(*; "label_columns"; 0; $move_i)
			OBJECT MOVE(*; "lb_columns"; 0; $move_i; 0; -$move_i)  // Its bottom stays put, so it takes the space
		End if

		Form.voListShift:=$listShift_i
		Form.voColumnsShift:=$columnsShift_i
End case
