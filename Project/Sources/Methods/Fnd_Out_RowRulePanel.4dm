//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_RowRulePanel ($inAction_t : Text)

// Runs the Row Styles section of the advanced panel on the
//   Fnd_Out_ViewOptionsList palette (page 2, below the column options): the
//   list of the layout's row-style rules, Add Rule…/Delete Rule, and the
//   selected rule's Bold/Italic/Underline boxes and Text/Background swatches.
//   Every change is sent to the list window (Fnd_Out_ViewOptionsSend), which
//   edits the layout and republishes. Runs in the palette's own form context.

//   "load"   - fills the list from Form.state.rowStyle (one column: the condition without the list's own [Table]
//              prefix, each row drawn in its rule's style) and selects a rule: the
//              one just added (Form.state.ruleSelect), else the one that was
//              selected, kept within the rules that exist. Called after every
//              redraw.
//   "click"  - the highlight moved in the list: takes the selected row
//   "select" - fills the controls from the selected rule, or disables them
//              when none is
//   "send"   - sends the selected rule's style as the controls now hold it
//   "stroke" - picks the selected rule's text color; Option-click clears it
//   "fill"   - picks the selected rule's background color; Option-click clears it
//   "add"    - asks the list window for a new rule's condition (the formula
//              editor opens there, never from a palette)
//   "edit"   - the same, for the selected rule's condition, which the editor
//              opens on; its style and place are kept
//   "delete" - deletes the selected rule

// Access: Private

// Parameters:
//   $inAction_t : Text : "load", "click", "select", "send", "stroke", "fill", "add", "edit" or "delete"

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-10-16
// ----------------------------------------------------

#DECLARE($inAction_t : Text)

var $rules_c : Collection
var $rule_o; $style_o : Object
var $position_i; $row_i; $column_i; $color_i; $i_i : Integer
var $enabled_b; $changed_b : Boolean
var $hex_t; $key_t; $source_t; $ownTable_t : Text

$rules_c:=Form.state.rowStyle
If ($rules_c=Null)
	$rules_c:=New collection
End if

Case of

	: (Num(Form.ruleIndex)<1) && (New collection("send"; "stroke"; "fill"; "edit"; "delete").indexOf($inAction_t)>=0)
		// No rule selected - nothing to change

	: ($inAction_t="load")

		$position_i:=Num(Form.ruleIndex)
		If (Form.state.ruleSelect#Null)
			$position_i:=Form.state.ruleSelect
		End if
		If ($position_i>$rules_c.length)
			$position_i:=$rules_c.length
		End if

		$ownTable_t:="["+Table name(Num(Form.state.tableNumber))+"]"
		Form.ruleRows:=New collection
		For each ($rule_o; $rules_c)
			$source_t:=Choose(String($rule_o.conditionSource)#""; String($rule_o.conditionSource); String($rule_o.condition))
			$source_t:=Replace string($source_t; $ownTable_t; "")  // Literal, so "@" is no wildcard; other tables keep their prefix
			Form.ruleRows.push(New object("condition"; $source_t; "meta"; Choose($rule_o.style#Null; $rule_o.style; New object)))  // meta draws the row in the rule's own style
		End for each
		// New rows with unchanged text are not repainted, so the preview showed the style before the last change;
		//   setting the expression again makes the list box evaluate every row afresh
		LISTBOX SET PROPERTY(*; "lb_rowRules"; lk meta expression; "This.meta")

		Form.ruleIndex:=$position_i
		If ($position_i>0)
			LISTBOX SELECT ROW(*; "lb_rowRules"; $position_i; lk replace selection)
		Else
			LISTBOX SELECT ROW(*; "lb_rowRules"; 0; lk remove from selection)
		End if

		Fnd_Out_RowRulePanel("select")

	: ($inAction_t="click")
		LISTBOX GET CELL POSITION(*; "lb_rowRules"; $column_i; $row_i)
		Form.ruleIndex:=$row_i
		Fnd_Out_RowRulePanel("select")

	: ($inAction_t="select")

		$position_i:=Num(Form.ruleIndex)
		$enabled_b:=($position_i>=1) && ($position_i<=$rules_c.length)

		Form.ruleBold:=False
		Form.ruleItalic:=False
		Form.ruleUnderline:=False
		Form.ruleStroke:=""
		Form.ruleFill:=""
		Form.ruleStrokeRGB:=0x00000000  // What the swatch shows when the rule sets no color
		Form.ruleFillRGB:=0x00FFFFFF

		If ($enabled_b)
			$style_o:=$rules_c[$position_i-1].style
			Form.ruleBold:=(String($style_o.fontWeight)="bold")
			Form.ruleItalic:=(String($style_o.fontStyle)="italic")
			Form.ruleUnderline:=(String($style_o.textDecoration)="underline")

			For each ($key_t; New collection("stroke"; "fill"))
				$hex_t:=String($style_o[$key_t])
				If (Match regex("^#[0-9A-Fa-f]{6}$"; $hex_t))
					$color_i:=0  // Num(text; base) is 4D 21 only
					For ($i_i; 2; 7)
						$color_i:=($color_i*16)+(Position(Substring($hex_t; $i_i; 1); "0123456789ABCDEF")-1)
					End for
					If ($key_t="stroke")
						Form.ruleStroke:=$hex_t
						Form.ruleStrokeRGB:=$color_i
					Else
						Form.ruleFill:=$hex_t
						Form.ruleFillRGB:=$color_i
					End if
				End if
			End for each
		End if

		OBJECT SET ENABLED(*; "rule_@"; $enabled_b)
		OBJECT SET RGB COLORS(*; "rect_ruleStroke"; 0x00808080; Choose($enabled_b; Form.ruleStrokeRGB; 0x00EEEEEE))
		OBJECT SET RGB COLORS(*; "rect_ruleFill"; 0x00808080; Choose($enabled_b; Form.ruleFillRGB; 0x00EEEEEE))

	: ($inAction_t="send")

		$style_o:=New object

		If (Form.ruleBold)
			$style_o.fontWeight:="bold"
		End if

		If (Form.ruleItalic)
			$style_o.fontStyle:="italic"
		End if

		If (Form.ruleUnderline)
			$style_o.textDecoration:="underline"
		End if

		If (Form.ruleStroke#"")
			$style_o.stroke:=Form.ruleStroke
		End if

		If (Form.ruleFill#"")
			$style_o.fill:=Form.ruleFill
		End if

		Fnd_Out_ViewOptionsSend("rowRuleStyle"; New object("rulePosition"; Form.ruleIndex; "style"; $style_o))

	: ($inAction_t="stroke") || ($inAction_t="fill")

		// Option-click clears, as the list's own background swatches do
		$changed_b:=Macintosh option down
		$hex_t:=""

		If (Not($changed_b))
			$color_i:=Select RGB color(Choose($inAction_t="stroke"; Form.ruleStrokeRGB; Form.ruleFillRGB); Choose($inAction_t="stroke"; "Row text"; "Row background"))
			$changed_b:=(OK=1)
			If ($changed_b)
				$hex_t:="000000"+Substring(String($color_i; "&x"); 3)
				$hex_t:="#"+Substring($hex_t; Length($hex_t)-5)
			End if
		End if

		If ($changed_b)
			If ($inAction_t="stroke")
				Form.ruleStroke:=$hex_t
			Else
				Form.ruleFill:=$hex_t
			End if
			Fnd_Out_RowRulePanel("send")
		End if

	: ($inAction_t="add")
		Fnd_Out_ViewOptionsSend("addRowRule"; New object("prompt"; True))  // The list window opens the formula editor - no dialog may open from a palette

	: ($inAction_t="edit")
		Fnd_Out_ViewOptionsSend("editRowRule"; New object("prompt"; True; "rulePosition"; Form.ruleIndex))

	: ($inAction_t="delete")
		Fnd_Out_ViewOptionsSend("deleteRowRule"; New object("rulePosition"; Form.ruleIndex))

End case
