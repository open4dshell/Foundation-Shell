//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsApply ($inState_o : Object {; $inAction_t : Text}) --> $status_o : Object

// Runs in the front list window's own form context, reached via CALL FORM
//   from the View Options palette's own object methods (a different
//   form context, in the same process). $inAction_t decides what $inState_o
//   is taken to mean; every action ends by reflecting Fnd.out.lbox.columns
//   onto the live listbox (Fnd_Out_ViewOptionsToListBox) and republishing to
//   the palette when one is open.

// Actions ($inState_o's relevant properties in brackets):
//   "apply" (default, omit $inAction_t) - visibility/text size/row height
//               changes from the palette's checkboxes and popups [candidates,
//               fontName - "" for the standard font, textSize, rowHeight,
//               rowPixels, vAlign, spareWidth ("none", "last" or "text"), fillColor, altFillColor - a
//               negative color clears that override]; marks the saved layout
//               edited
//   "layout" - switch to a named layout, discarding edits [name]
//   "save" - save the current choices over the layout in force, whatever its
//               kind [name - the layout in force]: a user layout as "saveAs"; a
//               shared one is republished under its name when the user may
//               publish, otherwise refused; a built-in one, or Standard, is
//               written to the table's developer file from the interpreted
//               host and refused from a compiled one (Fnd_Out_LayoutSaveBuiltIn)
//   "saveAs" - save the current choices as a new/replacing user layout [name]
//   "rename" - rename a user layout [oldName, newName]
//   "delete" - delete a user layout, or a shared one when the user may publish [name]
//   "publishShared" - publish the current choices as a shared layout [name]
//   "sharedDefault" - toggle whether a shared layout is the default for new
//               machines [name]
//   "reset" - discard edits and return to Standard
//   "fit" - fit the columns to their contents (Fnd_Out_FitColumns)
//   "manageLayouts" - open the Manage Layouts dialog (Fnd_Out_ManageLayouts) with
//               the palette hidden [prompt]. The current table returns to
//               Standard when its settings were wiped or the layout in force was
//               deleted; other open lists of the tables affected are not
//               refreshed and pick the change up when reopened
//   "offer" - developer mode only: toggle a candidate's offer/hide rule
//               [path, offered]
//   "saveBuiltIn" - developer mode only: save a built-in layout [name]
//   "deleteBuiltIn" - developer mode only: delete a built-in layout, or remove the
//               table's saved Standard layout [name]
//   "collapse" - remember a block's collapsed state [block, collapsed]
//   "editFormula" - open the formula editor: empty, to add a column, or on
//               the highlighted column's formula [field, formula - both empty
//               to add; isUser; defaultTitle]. What comes back changes a
//               formula the user added; for a field or a declared formula it
//               is a new custom column, titled by a Request (see
//               Fnd_Out_FormulaAction)
//   "formulaBox" - the same decision for text typed into the formula box,
//               without the editor [field, formula - as shown, newText - as
//               left, isUser, defaultTitle]
//   "changeFormula" - replace one of the user's own formulas [field - the
//               column's fo_field, formula - the new one in [Table]Field form]
//   "customTextSize" - ask for a text size (6-72) and apply it [candidates]
//   "saveVisualDefault" - save the current font, text size, row height and
//               background colors as the default appearance of every list
//   "resetAppearance" - discard this list's appearance changes and return
//               to the programmed default: the form's own appearance, then
//               Fnd_Out_Default, then the table's developer file. The user's
//               saved default is left in place but not applied
//   "addRowRule" - add a row-style rule: with prompt:True opens the formula
//               editor for its condition [prompt]; an unusable condition is
//               ALERTed and nothing is added
//   "editRowRule" - change a row-style rule's condition [rulePosition - 1-based];
//               with prompt:True opens the formula editor on the rule's
//               condition [prompt]; its style and place are kept
//   "deleteRowRule" - delete a row-style rule [rulePosition - 1-based]
//   "rowRuleStyle" - replace a row-style rule's style [rulePosition - 1-based,
//               style - fontWeight, fontStyle, textDecoration, stroke, fill]

// Access: Private

// Parameters:
//   $inState_o : Object : Action-dependent, see above; for "apply" also
//               candidates (the full Form.candidates collection, edited
//               fo_visible flags included)
//   $inAction_t : Text : One of the actions above (optional, default "apply")

// Returns:
//   $status_o : Object : success:Boolean, error:Text - from the underlying
//               layout action for "save"/"saveAs"/"rename"/"delete"/"saveBuiltIn"/
//               "deleteBuiltIn"/"publishShared"/"sharedDefault"; {success:True} for every other action. Only
//               useful to a direct (non-CALL FORM) caller, such as a test -
//               CALL FORM posts to a window's message box and cannot receive
//               a return value, so the palette never sees this; a refusal on
//               one of those actions is ALERTed here instead, in the
//               list window's own process, where the status is available

// Created by Wayne Stewart (Claude) on 2026-09-15
// Wayne Stewart, 2026-12-10 - applies, saves and resets spareWidth
// ----------------------------------------------------

#DECLARE($inState_o : Object; $inAction_t : Text)->$status_o : Object

var $savedState_o; $devConfig_o; $newFormula_o; $columnDefinition_o; $changes_o : Object
var $action_t; $formula_t; $title_t; $currentLayout_t; $answer_t; $kind_t : Text
var $numberOfParameters_i; $hideIndex_i; $visibleIndex_i; $position_i : Integer
var $oldField_t; $newField_t : Text
var $isEditor_b; $confirmed_b : Boolean

Fnd_Out_Init

$numberOfParameters_i:=Count parameters
$action_t:=Choose($numberOfParameters_i>=2; $inAction_t; "apply")
$status_o:=Fnd_Out_CustomGate($action_t)  // Custom columns switched off: the formula actions are refused, silently
If (Not($status_o.success))
	$action_t:="none"
End if

// A dialog has to be opened from here, the list's own process. From
//   the palette it opens behind the palette - a floating window always sits
//   above a dialog - and with nothing able to reach it, 4D has to be force quit.
//   The palette is hidden while it is up for the same reason.
If ($action_t="removeFormula")
	Fnd_Out_PalettePrompt(True)
	CONFIRM("Delete this formula? Its column will be removed from the list."; "Delete"; "Cancel")
	If (OK=0)
		$action_t:="none"
	End if
	Fnd_Out_PalettePrompt(False)
End if

If ($action_t="customTextSize")
	Fnd_Out_PalettePrompt(True)
	$answer_t:=Request("Text size:"; String(Fnd.out.columnFontSize))
	Fnd_Out_PalettePrompt(False)
	If ((OK=1) && (Num($answer_t)>=6) && (Num($answer_t)<=72))
		$inState_o.textSize:=Num($answer_t)
		$action_t:="apply"
	Else
		$action_t:="none"  // Republishing below puts the popup back on the size in force
	End if
End if

If ($inState_o#Null) && (Bool($inState_o.prompt)) && (($action_t="saveAs") || ($action_t="rename") || ($action_t="saveBuiltIn") || ($action_t="delete") || ($action_t="deleteBuiltIn") || ($action_t="publishShared"))

	$savedState_o:=Fnd_Out_ViewOptionsLoad()
	$currentLayout_t:=String($savedState_o.layout)
	$answer_t:=Choose($action_t="rename"; String($inState_o.newName); String($inState_o.name))

	If ($answer_t="")  // A name already supplied needs no prompt

		Fnd_Out_PalettePrompt(True)

		Case of
			: ($action_t="saveAs")
				$answer_t:=Request("Save layout as:"; $currentLayout_t)

			: ($action_t="saveBuiltIn")
				$answer_t:=Request("Save built-in layout as:"; $currentLayout_t)

			: ($action_t="rename")
				$answer_t:=Request("Rename layout to:"; $currentLayout_t)

			: ($action_t="publishShared")
				$answer_t:=Request("Publish layout as:"; Choose($currentLayout_t="Standard"; ""; $currentLayout_t))

			: ($action_t="delete")
				Case of
					: (Fnd_Out_LayoutList().query("name = :1 and kind = :2"; $currentLayout_t; "shared").length=0)
						CONFIRM("Delete the \""+$currentLayout_t+"\" layout?")
						$answer_t:=$currentLayout_t

					: (Fnd_Out_PublishAllowed())
						CONFIRM("Delete the shared \""+$currentLayout_t+"\" layout for every machine?")
						$answer_t:=$currentLayout_t

					Else  // The menu greys Delete out here; this covers a stale popup
						ALERT("Only an administrator can delete a shared layout.")
				End case

			Else  // deleteBuiltIn
				If (($currentLayout_t="Standard") && (Fnd_Out_DevConfigForTable(Fnd.out.currentTable).standard#Null))
					CONFIRM("Remove the saved Standard layout? Standard returns to the programmed one.")
				Else
					CONFIRM("Delete the \""+$currentLayout_t+"\" built-in layout?")
				End if
				$answer_t:=$currentLayout_t
		End case

		Fnd_Out_PalettePrompt(False)

		If (OK=1) && ($answer_t#"")
			If ($action_t="rename")
				$inState_o.oldName:=$currentLayout_t
				$inState_o.newName:=$answer_t
			Else
				$inState_o.name:=$answer_t
			End if
		Else
			$action_t:="none"
		End if

	End if

End if

// The Manage Layouts dialog is modal, so it is opened here with the palette hidden.
//   Only the current table's list can be brought into line: it returns to Standard
//   when its settings were wiped or the layout in force was deleted.
If ($action_t="manageLayouts")
	$action_t:="none"
	Fnd_Out_PalettePrompt(True)
	$changes_o:=Fnd_Out_ManageLayouts
	Fnd_Out_PalettePrompt(False)
	If ($changes_o.reset.indexOf(Fnd.out.currentTable)>=0)
		$status_o:=New object("success"; Fnd_Out_LayoutReset())
	End if
End if

If ($action_t="editFormula") || ($action_t="formulaBox")

	$formula_t:=Choose($action_t="editFormula"; String($inState_o.formula); String($inState_o.newText))
	$isEditor_b:=($action_t="editFormula")
	$action_t:="none"

	Fnd_Out_PalettePrompt(True)
	$confirmed_b:=True
	If ($isEditor_b)
		EDIT FORMULA(Table(Fnd.out.currentTable)->; $formula_t)
		$confirmed_b:=(OK=1)
	End if

	If ($confirmed_b)
		$action_t:=Fnd_Out_FormulaAction(Bool($inState_o.isUser); String($inState_o.formula); $formula_t)
	End if

	Case of
		: ($action_t="changeFormula")
			$inState_o.formula:=$formula_t

		: ($action_t="addFormula")
			$title_t:=Request("Column title:"; Choose(String($inState_o.defaultTitle)#""; $inState_o.defaultTitle; "Calculated"))
			If (OK=1) && ($title_t#"")
				$inState_o:=New object("formula"; $formula_t; "title"; $title_t)
			Else
				$action_t:="none"
			End if
	End case
	Fnd_Out_PalettePrompt(False)

End if

// The condition of a new row-style rule is asked for here, in the list's own
//   process, with the palette hidden, exactly as "editFormula" does. It is
//   translated and added while the palette is still hidden, so a refusal's
//   ALERT can be reached.
If ($action_t="addRowRule") && (Bool($inState_o.prompt))
	$action_t:="none"
	$formula_t:=""
	Fnd_Out_PalettePrompt(True)
	EDIT FORMULA(Table(Fnd.out.currentTable)->; $formula_t)
	If (OK=1) && ($formula_t#"")
		$status_o:=Fnd_Out_RowRuleAdd($formula_t)
		If (Not($status_o.success))
			ALERT($status_o.error)
		End if
	End if
	Fnd_Out_PalettePrompt(False)
End if

// The formula editor opens on the rule's own condition: EDIT FORMULA shows what its variable holds
If ($action_t="editRowRule") && (Bool($inState_o.prompt))
	$action_t:="none"
	$position_i:=Num($inState_o.rulePosition)
	$savedState_o:=Fnd_Out_ViewOptionsLoad()
	If ($position_i>=1) && ($position_i<=$savedState_o.rowStyle.length)
		$formula_t:=String($savedState_o.rowStyle[$position_i-1].conditionSource)
		If ($formula_t="")
			$formula_t:=String($savedState_o.rowStyle[$position_i-1].condition)
		End if
		Fnd_Out_PalettePrompt(True)
		EDIT FORMULA(Table(Fnd.out.currentTable)->; $formula_t)
		If (OK=1) && ($formula_t#"")
			$status_o:=Fnd_Out_RowRuleAdd($formula_t; $position_i)
			If (Not($status_o.success))
				ALERT($status_o.error)
			End if
		End if
		Fnd_Out_PalettePrompt(False)
	End if
End if

Case of

	: ($action_t="none")
		// The dialog was cancelled

	: ($action_t="layout")
		$status_o:=New object("success"; Fnd_Out_LayoutApply($inState_o.name))

	: ($action_t="save")
		$kind_t:=String(Fnd_Out_LayoutList().query("name = :1"; $inState_o.name).first().kind)
		Case of

			: (($kind_t="shared") && Not(Fnd_Out_PublishAllowed()))
				$status_o:=New object("success"; False; "error"; "This is a shared layout and you may not change it. Use Save As… to keep a copy of your own.")

			: ($kind_t="shared")
				$status_o:=Fnd_Out_LayoutPublish($inState_o.name)

			: ((($kind_t="builtin") || ($kind_t="standard")) && Is compiled mode(*))
				$status_o:=New object("success"; False; "error"; Choose($kind_t="standard"; "The Standard layout cannot be changed here. Use Save As… to keep a layout of your own."; "An application layout cannot be changed here. Use Save As… to keep a layout of your own."))

			: (($kind_t="builtin") || ($kind_t="standard"))
				$status_o:=Fnd_Out_LayoutSaveBuiltIn($inState_o.name)

			Else
				$status_o:=Fnd_Out_LayoutSaveAs($inState_o.name)

		End case
		If (Not($status_o.success))
			ALERT($status_o.error)
		End if

	: ($action_t="saveAs")
		$status_o:=Fnd_Out_LayoutSaveAs($inState_o.name)
		If (Not($status_o.success))
			ALERT($status_o.error)
		End if

	: ($action_t="rename")
		$status_o:=Fnd_Out_LayoutRename($inState_o.oldName; $inState_o.newName)
		If (Not($status_o.success))
			ALERT($status_o.error)
		End if

	: ($action_t="delete")
		$status_o:=Fnd_Out_LayoutDelete($inState_o.name)
		If (Not($status_o.success))
			ALERT($status_o.error)
		End if

	: ($action_t="publishShared")
		$status_o:=Fnd_Out_LayoutPublish($inState_o.name)
		If (Not($status_o.success))
			ALERT($status_o.error)
		End if

	: ($action_t="sharedDefault")
		$status_o:=Fnd_Out_LayoutSharedDefault($inState_o.name)
		If (Not($status_o.success))
			ALERT($status_o.error)
		End if

	: ($action_t="reset")
		$status_o:=New object("success"; Fnd_Out_LayoutReset())

	: ($action_t="fit")
		Fnd_Out_FitColumns  // Finishes in later steps of its own

	: ($action_t="saveBuiltIn")
		$status_o:=Fnd_Out_LayoutSaveBuiltIn($inState_o.name)
		If (Not($status_o.success))
			ALERT($status_o.error)
		End if

	: ($action_t="deleteBuiltIn")
		$status_o:=Fnd_Out_LayoutDeleteBuiltIn($inState_o.name)
		If (Not($status_o.success))
			ALERT($status_o.error)
		End if

	: ($action_t="offer")
		$devConfig_o:=Fnd_Out_DevConfigForTable(Fnd.out.currentTable)
		If ($inState_o.offered)
			// A re-tick undoes the hide. Fnd_Out_OfferField alone can't: hide
			//   outranks only in Fnd_Out_ApplyOfferRules, so the path stayed
			//   hidden and the republish flipped the box straight back. It joins
			//   the only-list only when one is already in force - a first entry
			//   would switch the whole table to whitelist mode.
			$hideIndex_i:=$devConfig_o.offer.hide.indexOf($inState_o.path)
			If ($hideIndex_i>=0)
				$devConfig_o.offer.hide.remove($hideIndex_i)
			End if
			If ($devConfig_o.offer.only.length>0)
				Fnd_Out_OfferField($inState_o.path)
			End if
		Else
			Fnd_Out_HideField($inState_o.path)
		End if
		Fnd_Out_DevConfigSave(Fnd.out.currentTable; $devConfig_o)

	: ($action_t="saveVisualDefault")
		Fnd_Pref_SetObject("Fnd_Out_VisualDefault"; New object(\
			"fontName"; Fnd.out.columnFontName; \
			"textSize"; Fnd.out.columnFontSize; \
			"rowHeight"; Fnd.out.columnRowHeight; \
			"rowPixels"; Fnd.out.columnRowPixels; \
			"vAlign"; Fnd.out.columnVAlign; \
			"spareWidth"; Fnd.out.columnSpareWidth; \
			"fillColor"; Fnd.out.fillColor; \
			"altFillColor"; Fnd.out.altFillColor); Fnd_Pref_Local)

	: ($action_t="resetAppearance")
		// The programmed default: the form's own appearance, then Fnd_Out_Default,
		//   then the table's developer file. The user's saved default and this
		//   list's own saved appearance are ignored; both stay where they are.
		Fnd.out.columnFontName:=Storage.font.largeName
		Fnd.out.columnFontSize:=Storage.font.listItem
		Fnd.out.columnRowHeight:=0
		Fnd.out.columnRowPixels:=0
		Fnd.out.columnVAlign:=Align center
		Fnd.out.columnSpareWidth:="none"
		Fnd.out.fillColor:=Null
		Fnd.out.altFillColor:=Null
		Fnd_Out_ApplyDefaults(Fnd.out.currentTable)

		// Standard absorbed the same values when the list opened (Fnd_Out_OpenDialog)
		Fnd.out.standardFontName:=Fnd.out.columnFontName
		Fnd.out.standardTextSize:=Fnd.out.columnFontSize
		Fnd.out.standardRowHeight:=Fnd.out.columnRowHeight
		Fnd.out.standardRowPixels:=Fnd.out.columnRowPixels
		Fnd.out.standardVAlign:=Fnd.out.columnVAlign
		Fnd.out.standardSpareWidth:=Fnd.out.columnSpareWidth
		Fnd.out.standardFill:=Fnd.out.fillColor
		Fnd.out.standardAltFill:=Fnd.out.altFillColor

		$savedState_o:=Fnd_Out_ViewOptionsLoad()
		$savedState_o.fontName:=""
		$savedState_o.textSize:=Fnd.out.columnFontSize
		$savedState_o.rowHeight:=Fnd.out.columnRowHeight
		$savedState_o.rowPixels:=Fnd.out.columnRowPixels
		$savedState_o.vAlign:=Fnd.out.columnVAlign
		$savedState_o.spareWidth:=Fnd.out.columnSpareWidth
		$savedState_o.fillColor:=Fnd.out.fillColor
		$savedState_o.altFillColor:=Fnd.out.altFillColor
		Fnd_Out_ViewOptionsSave($savedState_o)

	: ($action_t="addFormula")
		// $inState_o.formula is as EDIT FORMULA wrote it, in [Table]Field form.
		$status_o:=Fnd_Out_FormulaToOrda($inState_o.formula; Fnd.out.currentTable)
		If ($status_o.success)
			$savedState_o:=Fnd_Out_ViewOptionsLoad()
			If ($savedState_o.formulas.query("formula = :1"; $status_o.formula).length=0)
				$newFormula_o:=New object("formula"; $status_o.formula; "title"; $inState_o.title; "source"; $inState_o.formula)
				$newFormula_o.type:=Fnd_Grid_FormulaType($status_o.formula; Form.listData.first())
				$savedState_o.formulas.push($newFormula_o)
				Fnd_Out_ViewOptionsSave($savedState_o)
				// Shown at once - Fnd_Out_ViewOptionsToListBox, below, inserts it.
				Fnd_Out_AddField(New object(\
					"fo_field"; "Formula: "+$newFormula_o.formula; \
					"fo_title"; $newFormula_o.title; \
					"fo_type"; $newFormula_o.type; \
					"fo_visible"; True))
			End if
		Else
			ALERT($status_o.error)
		End if

	: ($action_t="changeFormula")
		$status_o:=Fnd_Out_FormulaToOrda($inState_o.formula; Fnd.out.currentTable)
		$oldField_t:=$inState_o.field
		$savedState_o:=Fnd_Out_ViewOptionsLoad()
		$newFormula_o:=$savedState_o.formulas.query("formula = :1"; Substring($oldField_t; 10)).first()

		Case of
			: (Not($status_o.success))
				ALERT($status_o.error)

			: ($newFormula_o=Null)
				// Not one of the user's own

			: ($status_o.formula=$newFormula_o.formula)  // Reworded only
				$newFormula_o.source:=$inState_o.formula
				Fnd_Out_ViewOptionsSave($savedState_o)

			: ($savedState_o.formulas.query("formula = :1"; $status_o.formula).length>0)
				ALERT("That formula is already a column.")

			Else

				$newField_t:="Formula: "+$status_o.formula
				$newFormula_o.formula:=$status_o.formula
				$newFormula_o.source:=$inState_o.formula
				$newFormula_o.type:=Fnd_Grid_FormulaType($status_o.formula; Form.listData.first())

				// The column is known everywhere by its formula
				If ($savedState_o.columnOverrides[$oldField_t]#Null)
					$savedState_o.columnOverrides[$newField_t]:=$savedState_o.columnOverrides[$oldField_t]
					OB REMOVE($savedState_o.columnOverrides; $oldField_t)
				End if
				$visibleIndex_i:=$savedState_o.visibleColumns.indexOf($oldField_t)
				If ($visibleIndex_i>=0)
					$savedState_o.visibleColumns[$visibleIndex_i]:=$newField_t
				End if
				$savedState_o.edited:=True
				Fnd_Out_ViewOptionsSave($savedState_o)

				// A live column can't change its formula - the old one is hidden
				//   and a new one takes its place at the end of the list.
				$columnDefinition_o:=Fnd.out.lbox.columns.query("fo_field = :1"; $oldField_t).first()
				If ($columnDefinition_o#Null)
					If ($columnDefinition_o.fo_inserted)
						OBJECT SET VISIBLE(*; Fnd_Grid_ColumnObjectName($oldField_t)+"_Col"; False)
					End if
					Fnd.out.lbox.columns:=Fnd.out.lbox.columns.query("fo_field # :1"; $oldField_t)
				End if
				Fnd_Out_AddField(New object(\
					"fo_field"; $newField_t; \
					"fo_title"; $newFormula_o.title; \
					"fo_type"; $newFormula_o.type; \
					"fo_visible"; True))

		End case

	: ($action_t="removeFormula")
		// $inState_o.field is the column's fo_field, "Formula: <formula>".
		$savedState_o:=Fnd_Out_ViewOptionsLoad()
		$savedState_o.formulas:=$savedState_o.formulas.query("formula # :1"; Substring($inState_o.field; 10))
		OB REMOVE($savedState_o.columnOverrides; $inState_o.field)
		$savedState_o.edited:=True
		Fnd_Out_ViewOptionsSave($savedState_o)

		// The live column can only be hidden. With its definition gone it is
		//   not rebuilt the next time the list opens.
		$columnDefinition_o:=Fnd.out.lbox.columns.query("fo_field = :1"; $inState_o.field).first()
		If ($columnDefinition_o#Null)
			If ($columnDefinition_o.fo_inserted)
				OBJECT SET VISIBLE(*; Fnd_Grid_ColumnObjectName($inState_o.field)+"_Col"; False)
			End if
			Fnd.out.lbox.columns:=Fnd.out.lbox.columns.query("fo_field # :1"; $inState_o.field)
		End if

	: ($action_t="column")
		// $inState_o.field is the column's fo_field; $inState_o.override holds
		//   the fo_ properties to override, and empty or Null clears them.
		$savedState_o:=Fnd_Out_ViewOptionsLoad()
		If ($inState_o.override=Null) || (OB Is empty($inState_o.override))
			OB REMOVE($savedState_o.columnOverrides; $inState_o.field)
		Else
			$savedState_o.columnOverrides[$inState_o.field]:=$inState_o.override
		End if
		$savedState_o.edited:=True
		Fnd_Out_ViewOptionsSave($savedState_o)

	: ($action_t="deleteRowRule") || ($action_t="rowRuleStyle")
		// $inState_o.rulePosition is the rule's place in the palette's list, from 1.
		$savedState_o:=Fnd_Out_ViewOptionsLoad()
		$position_i:=Num($inState_o.rulePosition)
		If ($position_i>=1) && ($position_i<=$savedState_o.rowStyle.length)
			If ($action_t="deleteRowRule")
				$savedState_o.rowStyle.remove($position_i-1)
			Else
				$savedState_o.rowStyle[$position_i-1].style:=$inState_o.style
			End if
			$savedState_o.edited:=True
			Fnd_Out_ViewOptionsSave($savedState_o)
		End if

	: ($action_t="collapse")
		$savedState_o:=Fnd_Out_ViewOptionsLoad()
		$savedState_o.collapsed[$inState_o.block]:=$inState_o.collapsed
		Fnd_Out_ViewOptionsSave($savedState_o)

	Else  // "apply"

		Fnd_Out_ApplyViewOptions($inState_o.candidates)

		// Only the settings are taken here; Fnd_Out_ApplyAppearance, below the
		//   Case, puts them on the listbox for this and every other action.
		// "" is the standard font, which Default stands for in the palette
		If ($inState_o.fontName#Null)
			Fnd.out.columnFontName:=Choose($inState_o.fontName#""; $inState_o.fontName; Fnd.out.standardFontName)
		End if

		If ($inState_o.textSize#Null)
			Fnd.out.columnFontSize:=$inState_o.textSize
		End if

		If ($inState_o.rowHeight#Null)
			Fnd.out.columnRowHeight:=$inState_o.rowHeight
		End if

		If ($inState_o.rowPixels#Null)
			Fnd.out.columnRowPixels:=$inState_o.rowPixels
		End if

		If ($inState_o.vAlign#Null)
			Fnd.out.columnVAlign:=$inState_o.vAlign
		End if

		If ($inState_o.spareWidth#Null)
			Fnd.out.columnSpareWidth:=$inState_o.spareWidth
		End if

		// A negative color clears the override. Null means "not sent", so it
		//   can't also mean "clear".
		If ($inState_o.fillColor#Null)
			If ($inState_o.fillColor<0)
				Fnd.out.fillColor:=Null
			Else
				Fnd.out.fillColor:=$inState_o.fillColor
			End if
		End if

		If ($inState_o.altFillColor#Null)
			If ($inState_o.altFillColor<0)
				Fnd.out.altFillColor:=Null
			Else
				Fnd.out.altFillColor:=$inState_o.altFillColor
			End if
		End if

		$savedState_o:=Fnd_Out_ViewOptionsLoad()
		$savedState_o.edited:=True
		$savedState_o.visibleColumns:=Fnd.out.lbox.columns.query("fo_visible = :1"; True).extract("fo_field")
		$savedState_o.fontName:=Choose(Fnd.out.columnFontName=Fnd.out.standardFontName; ""; Fnd.out.columnFontName)
		$savedState_o.textSize:=Fnd.out.columnFontSize
		$savedState_o.rowHeight:=Fnd.out.columnRowHeight
		$savedState_o.rowPixels:=Fnd.out.columnRowPixels
		$savedState_o.vAlign:=Fnd.out.columnVAlign
		$savedState_o.spareWidth:=Fnd.out.columnSpareWidth
		$savedState_o.fillColor:=Fnd.out.fillColor
		$savedState_o.altFillColor:=Fnd.out.altFillColor
		Fnd_Out_ViewOptionsSave($savedState_o)

End case

Fnd_Out_ApplyAppearance
Fnd_Out_ApplyRowStyle  // The layout's rules, or the host's hook, or nothing

// Every action may have changed layout/edited/layouts/collapsed - sync
//   Form.listBoxConfiguration from the pref before Fnd_Out_ViewOptionsToListBox
//   saves it again below, so its own save doesn't overwrite them with a stale
//   copy taken when the window opened.
$savedState_o:=Fnd_Out_ViewOptionsLoad()
Form.listBoxConfiguration.layout:=$savedState_o.layout
Form.listBoxConfiguration.edited:=$savedState_o.edited
Form.listBoxConfiguration.layouts:=$savedState_o.layouts
Form.listBoxConfiguration.collapsed:=$savedState_o.collapsed
Form.listBoxConfiguration.formulas:=$savedState_o.formulas
Form.listBoxConfiguration.columnOverrides:=$savedState_o.columnOverrides
Form.listBoxConfiguration.rowStyle:=$savedState_o.rowStyle

// Every action can change them - a layout brings its own, a newly ticked
//   column may have some waiting - so they are re-laid and re-styled each time.
Fnd_Out_ApplyColumnOverrides($savedState_o.columnOverrides)
Form.listBoxConfiguration.fontName:=$savedState_o.fontName
Form.listBoxConfiguration.textSize:=$savedState_o.textSize
Form.listBoxConfiguration.rowHeight:=$savedState_o.rowHeight
Form.listBoxConfiguration.rowPixels:=$savedState_o.rowPixels
Form.listBoxConfiguration.vAlign:=$savedState_o.vAlign
Form.listBoxConfiguration.spareWidth:=$savedState_o.spareWidth
Form.listBoxConfiguration.fillColor:=$savedState_o.fillColor
Form.listBoxConfiguration.altFillColor:=$savedState_o.altFillColor

Fnd_Out_ViewOptionsToListBox

For each ($columnDefinition_o; Fnd.out.lbox.columns)
	If ($columnDefinition_o.fo_inserted)
		Fnd_Out_StyleColumn($columnDefinition_o)
	End if
End for each

If (Storage.Fnd.Out.paletteWindow#0)
	Fnd_Out_ViewOptionsPublish
End if
