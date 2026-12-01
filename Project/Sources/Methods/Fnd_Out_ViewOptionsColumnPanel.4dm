//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsColumnPanel ($inAction_t : Text)

// Runs the advanced panel to the right of the main interface on the
//   Fnd_Out_ViewOptionsList palette - the "opt_" objects and Add Formula…,
//   all on page 2. The panel works on
//   the one column highlighted in "lb_columns", and what it sets is that
//   column's entry in the definition's columnOverrides (see
//   Fnd_Out_ApplyColumnOverrides). Runs in the palette's own form context.

//   "toggle" - shows or hides the panel: widens or narrows the window and
//              goes to page 2 or back to page 1
//   "load"   - fills the panel from the highlighted column, or disables it
//              when no single column is highlighted. Called when the
//              highlight moves and after every redraw.
//   "send"   - sends what the panel now holds to the list window
//   "formula" - sends the edited formula to the list window. It replaces the
//              highlighted column's when that is a formula the user added;
//              for a field or a declared formula it proposes a new custom
//              column (the list window decides - Fnd_Out_FormulaAction)
//   "clear"  - removes every override from the highlighted column
//   "deleteFormula" - asks the list window to delete the highlighted column's
//              formula, when it is one the user added; it confirms first

// Access: Private

// Parameters:
//   $inAction_t : Text : "toggle", "load", "send", "formula", "clear" or "deleteFormula"

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-20
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inAction_t : Text)

var $row_i; $selectedRow_i; $selectedCount_i; $sectionSize_i; $left_i; $top_i; $right_i; $bottom_i; $style_i : Integer
var $candidate_o; $override_o : Object
var $selected_ptr; $section_ptr : Pointer
var $enabled_b; $hasFormatList_b; $allowCustom_b : Boolean
var $dataClass_t; $hop_t; $fieldName_t : Text

Case of

	: ($inAction_t="toggle")
		// The panel's objects are on page 2, to the right of the main
		//   interface (page 0, so it shows on both pages): on page 1 they can't
		//   be tabbed into, and the window is only wide enough to show them
		//   while the panel is open.
		Form.panelOpen:=Not(Bool(Form.panelOpen))
		GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i)
		SET WINDOW RECT($left_i; $top_i; $left_i+Choose(Form.panelOpen; 580; 300); $bottom_i)
		FORM GOTO PAGE(Choose(Form.panelOpen; 2; 1))
		OBJECT SET TITLE(*; "btn_options"; Choose(Form.panelOpen; "Hide Advanced"; "Advanced"))
		Fnd_Out_ViewOptionsColumnPanel("load")

	: ($inAction_t="load")

		// One highlighted row is a column - provided the last selection landed on
		//   a column row (Form.selectedRow, set by lb_columns). A highlighted
		//   section row highlights every row beneath it, so more than one means
		//   no column, and a section of exactly one column highlights just that
		//   row, which only Form.selectedRow tells apart.
		// Object named resolves in the palette's form: "load" runs there (object
		//   methods, or CALL FORM into the palette).
		$selected_ptr:=OBJECT Get pointer(Object named; "lb_columns")
		For ($row_i; 1; Size of array($selected_ptr->))
			If ($selected_ptr->{$row_i})
				$selectedCount_i:=$selectedCount_i+1
				$selectedRow_i:=$row_i
			End if
		End for

		// One highlighted row whose section has other members can only be a
		//   column; the click position is needed only for a one-member section,
		//   where keyboard selection cannot tell the section from its column.
		$sectionSize_i:=0
		If ($selectedCount_i=1)
			For ($row_i; 1; Form.voBlocks.length)
				If (Form.voBlocks[$row_i-1]=Form.voBlocks[$selectedRow_i-1])
					$sectionSize_i:=$sectionSize_i+1
				End if
			End for
		End if
		$enabled_b:=($selectedCount_i=1) && (($sectionSize_i>1) || (Num(Form.selectedRow)>0))
		Form.colField:=""
		Form.colName:="No column selected"
		OBJECT SET HELP TIP(*; "opt_textColumn"; "")
		Form.colTitle:=""
		Form.colFormat:=""
		Form.colFormula:=""
		Form.colFormulaOriginal:=""
		Form.colBaseTitle:=""
		Form.colIsUser:=False
		Form.colBold:=False
		Form.colItalic:=False
		Form.colAlignChoice:=New object("values"; New collection("Default"; "Left"; "Center"; "Right"); "index"; 0)
		Form.colVAlignChoice:=New object("values"; New collection("Default"; "Top"; "Center"; "Bottom"); "index"; 0)
		Form.colFontChoice:=Fnd_Out_FontChoice("")
		Form.colFormatChoice:=New object("values"; New collection("Default"); "index"; 0)

		If ($enabled_b)

			$candidate_o:=Form.candidates[Form.voIndexes[$selectedRow_i-1]]
			Form.colField:=$candidate_o.fo_field
			Case of
				: (Form.voBlocks[$selectedRow_i-1]="~own~")
					Form.colName:=$candidate_o.fo_title
				: (Form.voBlocks[$selectedRow_i-1]="~custom~")
					Form.colName:="Custom › "+$candidate_o.fo_title
				Else
					$section_ptr:=OBJECT Get pointer(Object named; "col_section")
					Form.colName:=($section_ptr->{$selectedRow_i}+" › "+$candidate_o.fo_title)
					OBJECT SET HELP TIP(*; "opt_textColumn"; Form.state.tableName+" › "+Form.colName)  // The path from the list's own table
			End case
			Form.colBaseTitle:=$candidate_o.fo_title
			$hasFormatList_b:=($candidate_o.fo_type=Is date) || ($candidate_o.fo_type=Is time) || ($candidate_o.fo_type=Is picture)
			Form.colIsUser:=Bool($candidate_o.isUser)

			Case of
				: (String($candidate_o.source)#"")  // As the user wrote it
					Form.colFormula:=$candidate_o.source

				: (Form.colField="Formula: @")
					Form.colFormula:=Substring(Form.colField; 10)

				Else
					// A field, shown the way the formula editor writes it
					$dataClass_t:=Table name(Form.state.tableNumber)
					If ($candidate_o.group#"") && ($candidate_o.group#"~@")
						For each ($hop_t; Split string($candidate_o.group; "."))
							$dataClass_t:=ds[$dataClass_t][$hop_t].relatedDataClass
						End for each
					End if
					$fieldName_t:=Split string(Form.colField; ".").pop()
					If (ds[$dataClass_t][$fieldName_t]#Null)
						Form.colFormula:="["+$dataClass_t+"]"+$fieldName_t
					Else
						Form.colFormula:="This."+Form.colField
					End if
			End case

			Form.colFormulaOriginal:=Form.colFormula  // What an edit is measured against

			// The index into each list is the 4D format constant itself.
			Case of
				: ($candidate_o.fo_type=Is date)
					Form.colFormatChoice.values:=New collection("Default"; "System short"; "System abbreviated"; "System long"; "Internal short special"; "Internal long"; "Internal abbreviated"; "Internal short")
				: ($candidate_o.fo_type=Is time)
					Form.colFormatChoice.values:=New collection("Default"; "HH:MM:SS"; "HH:MM"; "Hour Min Sec"; "Hour Min"; "HH:MM AM/PM")
				: ($candidate_o.fo_type=Is picture)
					Form.colFormatChoice.values:=New collection("Default"; "Truncated centered"; "Scaled to fit"; "On background"; "Truncated non centered"; "Scaled to fit proportional"; "Scaled to fit prop centered"; "Replicated")
			End case

			$override_o:=Null
			If (Form.state.columnOverrides#Null)
				$override_o:=Form.state.columnOverrides[Form.colField]
			End if

			If ($override_o#Null)

				Form.colTitle:=String($override_o.fo_title)

				If ($override_o.fo_hAlign#Null)
					Form.colAlignChoice.index:=$override_o.fo_hAlign-1  // Align left is 2, center 3, right 4
				End if

				If ($override_o.fo_vAlign#Null)
					Form.colVAlignChoice.index:=$override_o.fo_vAlign-1  // Align top is 2, center 3, bottom 4
				End if

				If ($override_o.fo_fontName#Null)
					Form.colFontChoice:=Fnd_Out_FontChoice($override_o.fo_fontName)
				End if

				If ($override_o.fo_style#Null)
					Form.colBold:=($override_o.fo_style ?? 0)
					Form.colItalic:=($override_o.fo_style ?? 1)
				End if

				If ($override_o.fo_format#Null)
					If ($hasFormatList_b)
						Form.colFormatChoice.index:=$override_o.fo_format
					Else
						Form.colFormat:=String($override_o.fo_format)
					End if
				End if

			End if

		End if

		OBJECT SET ENABLED(*; "opt_@"; $enabled_b)
		OBJECT SET ENTERABLE(*; "opt_input@"; $enabled_b)
		OBJECT SET TITLE(*; "btn_addFormula"; Choose(Form.colIsUser; "Edit Formula…"; Choose($enabled_b; "New Custom Formula…"; "Add Formula…")))
		If ($enabled_b)
			OBJECT SET PLACEHOLDER(*; "opt_inputTitle"; $candidate_o.fo_title)
		Else
			OBJECT SET PLACEHOLDER(*; "opt_inputTitle"; "")
		End if

		// With custom columns switched off the formulas stay listed and tickable,
		//   but nothing here may change them.
		$allowCustom_b:=(Form.state.allowCustom#False)
		OBJECT SET VISIBLE(*; "btn_addFormula"; $allowCustom_b)
		OBJECT SET ENTERABLE(*; "opt_inputFormula"; $enabled_b && $allowCustom_b)
		OBJECT SET VISIBLE(*; "opt_btnDelete"; $enabled_b && $allowCustom_b && Bool($candidate_o.isUser))

		// A date, time or picture picks its format from a list; anything else types it.
		OBJECT SET VISIBLE(*; "opt_dropFormat"; $hasFormatList_b)
		OBJECT SET VISIBLE(*; "opt_inputFormat"; Not($hasFormatList_b))

	: (Form.colField="")
		// "send" or "clear" with no column highlighted - nothing to do

	: ($inAction_t="deleteFormula")
		Fnd_Out_ViewOptionsSend("removeFormula"; New object("field"; Form.colField))  // The list window asks for confirmation - no dialog may open from a palette

	: ($inAction_t="formula")
		If (Form.colFormula#"") && (Form.colFormula#Form.colFormulaOriginal)
			Fnd_Out_ViewOptionsSend("formulaBox"; New object("field"; Form.colField; "formula"; Form.colFormulaOriginal; "newText"; Form.colFormula; "isUser"; Form.colIsUser; "defaultTitle"; (Form.colBaseTitle+" (custom)")))
		Else
			Fnd_Out_ViewOptionsColumnPanel("load")  // Emptied or unchanged - put it back
		End if

	: ($inAction_t="clear")
		Fnd_Out_ViewOptionsSend("column"; New object("field"; Form.colField; "override"; Null))

	: ($inAction_t="send")

		$override_o:=New object

		If (Form.colTitle#"")
			$override_o.fo_title:=Form.colTitle
		End if

		If (Form.colAlignChoice.index>0)
			$override_o.fo_hAlign:=Form.colAlignChoice.index+1
		End if

		If (Form.colVAlignChoice.index>0)
			$override_o.fo_vAlign:=Form.colVAlignChoice.index+1
		End if

		If (Form.colFontChoice.index>0)
			$override_o.fo_fontName:=Form.colFontChoice.values[Form.colFontChoice.index]
		End if

		$style_i:=Choose(Form.colBold; Bold; 0)+Choose(Form.colItalic; Italic; 0)
		If ($style_i#0)
			$override_o.fo_style:=$style_i
		End if

		Case of
			: (Form.colFormatChoice.values.length>1)  // A date, time or picture
				If (Form.colFormatChoice.index>0)
					$override_o.fo_format:=Form.colFormatChoice.index
				End if
			: (Form.colFormat#"")
				$override_o.fo_format:=Form.colFormat
		End case

		Fnd_Out_ViewOptionsSend("column"; New object("field"; Form.colField; "override"; $override_o))

End case
