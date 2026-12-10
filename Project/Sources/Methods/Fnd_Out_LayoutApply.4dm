//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_LayoutApply ($inName_t : Text) --> $success_b : Boolean

// Applies a named layout (any kind Fnd_Out_LayoutList returns) to the
//   current table headlessly: rebuilds the candidate list, marks visible
//   what the layout says, writes it back into Fnd.out.lbox.columns through
//   Fnd_Out_ApplyViewOptions, sets Fnd.out.columnFontSize/columnRowHeight
//   from the layout when it specifies them, and columnFontName from its
//   fontName (the standard font when it has none), and saves the pref with
//   layout:=name and edited:=False. Never touches a live listbox -
//   Fnd_Out_ViewOptionsToListBox is the host-only wrapper that reflects the
//   result onto Fnd_Out_ListBox, the same split as Fnd_Out_ApplyViewOptions
//   itself.

// Access: Private

// Parameters:
//   $inName_t : Text : A layout name, as listed by Fnd_Out_LayoutList

// Returns:
//   $success_b : Boolean : False when no layout by that name was found

// Created by Wayne Stewart (Claude) on 2026-09-15
// Wayne Stewart, 2026-12-10 - applies spareWidth
// ----------------------------------------------------

#DECLARE($inName_t : Text)->$success_b : Boolean

var $layouts_c; $candidates_c : Collection
var $found_o; $candidate_o; $state_o : Object

$layouts_c:=Fnd_Out_LayoutList()
$found_o:=$layouts_c.query("name = :1"; $inName_t).first()

If ($found_o=Null)

	$success_b:=False

Else

	$candidates_c:=Fnd_Out_CandidateColumns(Fnd.out.currentTable)

	For each ($candidate_o; $candidates_c)
		If (Not($candidate_o.isHeader))
			$candidate_o.fo_visible:=($found_o.visibleColumns#Null) && ($found_o.visibleColumns.indexOf($candidate_o.fo_field)>=0)
		End if
	End for each

	Fnd_Out_ApplyViewOptions($candidates_c)

	// Unconditional: a layout saved without a font means the standard one.
	Fnd.out.columnFontName:=Fnd.out.standardFontName
	If (($found_o.fontName#Null) && ($found_o.fontName#""))
		Fnd.out.columnFontName:=$found_o.fontName
	End if

	If ($found_o.textSize#Null)
		Fnd.out.columnFontSize:=$found_o.textSize
	End if

	If ($found_o.rowHeight#Null)
		Fnd.out.columnRowHeight:=$found_o.rowHeight
	End if

	// Unconditional: a layout saved without these means "lines, and the
	//   form's own colors", not "keep whatever the last layout had".
	Fnd.out.columnRowPixels:=0
	If (Value type($found_o.rowPixels)=Is real)
		Fnd.out.columnRowPixels:=$found_o.rowPixels
	End if
	Fnd.out.fillColor:=$found_o.fillColor
	Fnd.out.altFillColor:=$found_o.altFillColor

	// Unconditional too: a layout saved without vAlign means centred.
	Fnd.out.columnVAlign:=Align center
	If (Value type($found_o.vAlign)=Is real)
		Fnd.out.columnVAlign:=$found_o.vAlign
	End if

	// And a layout saved without spareWidth leaves the space empty.
	Fnd.out.columnSpareWidth:="none"
	If (Value type($found_o.spareWidth)=Is text)
		Fnd.out.columnSpareWidth:=$found_o.spareWidth
	End if

	$state_o:=Fnd_Out_ViewOptionsLoad()
	$state_o.layout:=$inName_t
	$state_o.edited:=False
	$state_o.visibleColumns:=Fnd.out.lbox.columns.query("fo_visible = :1"; True).extract("fo_field")
	$state_o.fontName:=Choose(Fnd.out.columnFontName=Fnd.out.standardFontName; ""; Fnd.out.columnFontName)
	$state_o.textSize:=Fnd.out.columnFontSize
	$state_o.rowHeight:=Fnd.out.columnRowHeight
	$state_o.rowPixels:=Fnd.out.columnRowPixels
	$state_o.vAlign:=Fnd.out.columnVAlign
	$state_o.spareWidth:=Fnd.out.columnSpareWidth
	$state_o.fillColor:=Fnd.out.fillColor
	$state_o.altFillColor:=Fnd.out.altFillColor

	// Unconditional, like the colors: a layout saved without any means none.
	$state_o.columnOverrides:=New object
	If ($found_o.columnOverrides#Null)
		$state_o.columnOverrides:=OB Copy($found_o.columnOverrides)
	End if
	Fnd_Out_ApplyColumnOverrides($state_o.columnOverrides)

	// Unconditional too: Standard, or a layout saved without rules, means none.
	$state_o.rowStyle:=New collection
	If ($found_o.rowStyle#Null)
		$state_o.rowStyle:=$found_o.rowStyle.copy()
	End if

	Fnd_Out_ViewOptionsSave($state_o)

	$success_b:=True

End if
