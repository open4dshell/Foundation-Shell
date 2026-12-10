//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsRedraw

// Rebuilds everything the palette's form draws from Form.candidates and
//   Form.state: the Layout popup (layout names, a separator, then Save/Save
//   As.../Rename.../Delete, plus the developer-only built-in actions), the
//   Font, Text size, Row height, vertical Align and Spare width popups, and the Show Columns
//   hierarchical listbox ("lb_columns" on Fnd_Out_ViewOptionsList), filled by
//   Fnd_Out_ViewOptionsListBuild in the palette's own form context. Called
//   from the form method's On Load and again after every
//   Fnd_Out_ViewOptionsRetarget, since a retarget replaces both inputs
//   wholesale (a different table, or a change applied elsewhere).

// The Layout control is a display-only dropdown, dropdown_layout (Form.layoutChoice, one value: the
//   layout in force), under an unrendered button, btn_layout, that opens a dynamic menu. Form.layoutChoiceMap
//   carries the menu's items - {kind:"layout"; name} for a real layout, {kind:"separator"},
//   {kind:"action"; name} for a menu action, each with enabled and current - so
//   btn_layout's object method can tell what was picked without re-parsing display text.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
//     FND-72 Phase B2; the Show Columns grid subform became the list 2026-10
// Wayne Stewart, 2026-12-10 - Spare width popup
// ----------------------------------------------------

var $items_c; $textSizes_c; $rowHeights_c : Collection
var $custom_t; $title_t : Text
var $item_o : Object
var $textSizeIndex_i; $rowHeightIndex_i; $vAlignIndex_i; $spareWidthIndex_i; $i_i; $fill_i : Integer

//MARK:- Layout popup

$items_c:=Fnd_Out_LayoutPopupValues(Form.state.layouts; Form.state.layout; Form.state.edited; Form.state.developerMode; Bool(Form.state.publishAllowed))
$title_t:=""
For each ($item_o; $items_c)
	If (($item_o.kind="layout") && Bool($item_o.current))
		$title_t:=$item_o.text
	End if
End for each

Form.layoutChoiceMap:=$items_c
Form.layoutChoice:=New object("values"; New collection($title_t); "index"; 0)

//MARK:- Display popups

$textSizes_c:=New collection(9; 10; 11; 12; 13; 14; 16; 18)
$custom_t:="Custom…"
If ($textSizes_c.indexOf(Form.state.textSize)<0) && (Value type(Form.state.textSize)=Is real)
	If (Form.variant="list")
		$custom_t:=String(Form.state.textSize)+" "+Fnd_Out_PopupParens("custom")  // The Custom entry shows the size in force
	Else
		$textSizes_c.push(Form.state.textSize)  // The plain palette lists a custom size in order
		$textSizes_c:=$textSizes_c.sort()
	End if
End if
$textSizeIndex_i:=0
For ($i_i; 0; $textSizes_c.length-1)
	If ($textSizes_c[$i_i]=Form.state.textSize)
		$textSizeIndex_i:=$i_i
	End if
End for
Form.textSizeChoice:=New object("values"; $textSizes_c.map(Formula(String($1.value))); "index"; $textSizeIndex_i)
If (Form.variant="list")
	Form.textSizeChoice.values.push($custom_t)  // Always last; handled by the list palette's dropdown_textSize only
	If ($custom_t#"Custom…")
		Form.textSizeChoice.index:=Form.textSizeChoice.values.length-1
	End if
End if

$rowHeights_c:=New collection("1 line"; "2 lines"; "3 lines")
$rowHeightIndex_i:=Form.state.rowHeight-1
If ($rowHeightIndex_i<0)
	$rowHeightIndex_i:=0
End if
If ($rowHeightIndex_i>2)
	$rowHeightIndex_i:=2
End if
Form.rowHeightChoice:=New object("values"; $rowHeights_c; "index"; $rowHeightIndex_i)

// Align top, center and bottom are 2, 3 and 4; anything else reads as the default, center
$vAlignIndex_i:=1
If (Value type(Form.state.vAlign)=Is real) && (Form.state.vAlign>=Align top) && (Form.state.vAlign<=Align bottom)
	$vAlignIndex_i:=Form.state.vAlign-Align top
End if
Form.vAlignChoice:=New object("values"; New collection("Top"; "Center"; "Bottom"); "index"; $vAlignIndex_i)

// none, last, text: anything else (or Null) reads as none, the default
$spareWidthIndex_i:=New collection("none"; "last"; "text").indexOf(String(Form.state.spareWidth))
If ($spareWidthIndex_i<0)
	$spareWidthIndex_i:=0
End if
Form.spareWidthChoice:=New object("values"; New collection("Leave empty"; "Last column"; "Widest text column"); "index"; $spareWidthIndex_i)

// The standard font is shown as Default, which is what the popup sends back for it
Form.fontChoice:=Fnd_Out_FontChoice(Choose(String(Form.state.fontName)=String(Form.state.standardFontName); ""; String(Form.state.fontName)))

//MARK:- Show Columns

If (Form.variant="list")

	// Pixel row height and the two color swatches exist on the list palette
	//   only. A swatch shows the override, else the form's own color; one of
	//   4D's automatic (negative) colors is passed through, so the swatch takes
	//   the scheme's shade rather than white.
	Form.rowPixels:=0
	If (Value type(Form.state.rowPixels)=Is real)
		Form.rowPixels:=Form.state.rowPixels
	End if

	$fill_i:=0x00FFFFFF
	Case of
		: (Form.state.fillColor#Null)
			$fill_i:=Form.state.fillColor
		: (Value type(Form.state.defaultFill)=Is real)
			$fill_i:=Form.state.defaultFill
	End case
	OBJECT SET RGB COLORS(*; "rect_fill"; 0x00808080; $fill_i)

	$fill_i:=0x00FFFFFF
	Case of
		: (Form.state.altFillColor#Null)
			$fill_i:=Form.state.altFillColor
		: (Value type(Form.state.defaultAltFill)=Is real)
			$fill_i:=Form.state.defaultAltFill
	End case
	OBJECT SET RGB COLORS(*; "rect_altFill"; 0x00808080; $fill_i)

	// Hierarchical listbox variant (Fnd_Out_ViewOptionsList): no subform,
	//   the arrays behind "lb_columns" are rebuilt from Form.candidates.
	Fnd_Out_ViewOptionsListBuild
	Fnd_Out_ViewOptionsColumnPanel("load")
	Fnd_Out_RowRulePanel("load")
End if
