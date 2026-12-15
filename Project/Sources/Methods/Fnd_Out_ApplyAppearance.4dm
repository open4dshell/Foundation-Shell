//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ApplyAppearance

// Reflects the appearance settings held on Fnd.out onto the live output
//   listbox ("Fnd_Out_ListBox"). Must run in the list window's own form
//   context. Settings read:
//     Fnd.out.columnFontName   - font of every inserted column and its header;
//                                a column's cells take its own fo_fontName
//                                instead when it has one (Fnd_Out_ColumnFont)
//     Fnd.out.columnFontSize   - text size of every inserted column; its
//                                header is one point smaller
//     Fnd.out.columnVAlign     - vertical alignment of every inserted column's
//                                cells, unless the column has its own fo_vAlign
//                                (Fnd_Out_ColumnVAlign decides); headers stay put
//     Fnd.out.columnRowPixels  - row height in pixels when above zero,
//                                otherwise Fnd.out.columnRowHeight in lines
//     Fnd.out.fillColor        - background color override, Null for the
//                                form's own
//     Fnd.out.altFillColor     - alternate background color override, Null
//                                for the form's own

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-18
// ----------------------------------------------------

#DECLARE()

var $columnDefinition_o : Object
var $baseLabel_t : Text
var $foreground_i; $fill_i; $altFill_i : Integer

//MARK:- Font, text size and vertical alignment

For each ($columnDefinition_o; Fnd.out.lbox.columns)

	If ($columnDefinition_o.fo_inserted)
		$baseLabel_t:=Fnd_Grid_ColumnObjectName($columnDefinition_o.fo_field)
		OBJECT SET FONT(*; $baseLabel_t+"_Col"; Fnd_Out_ColumnFont($columnDefinition_o))
		OBJECT SET FONT(*; $baseLabel_t+"_Hdr"; Fnd.out.columnFontName)  // The header keeps the list's font
		OBJECT SET FONT SIZE(*; $baseLabel_t+"_Col"; Fnd.out.columnFontSize)
		OBJECT SET FONT SIZE(*; $baseLabel_t+"_Hdr"; (Fnd.out.columnFontSize-1))
		OBJECT SET VERTICAL ALIGNMENT(*; $baseLabel_t+"_Col"; Fnd_Out_ColumnVAlign($columnDefinition_o))
	End if

End for each

//MARK:- Row height

If (Value type(Fnd.out.columnRowPixels)=Is real) && (Fnd.out.columnRowPixels>0)
	LISTBOX SET ROWS HEIGHT(*; "Fnd_Out_ListBox"; Fnd.out.columnRowPixels; lk pixels)
Else
	LISTBOX SET ROWS HEIGHT(*; "Fnd_Out_ListBox"; Choose(Fnd.out.columnRowHeight>0; Fnd.out.columnRowHeight; 1); lk lines)
End if

//MARK:- Background colors

OBJECT GET RGB COLORS(*; "Fnd_Out_ListBox"; $foreground_i; $fill_i; $altFill_i)

// The first call sees what the form itself draws - kept so that clearing an
//   override has something to go back to.
If (Fnd.out.defaultFill=Null)
	Fnd.out.defaultFill:=$fill_i
	Fnd.out.defaultAltFill:=$altFill_i
End if

$fill_i:=Fnd.out.defaultFill
If (Fnd.out.fillColor#Null)
	$fill_i:=Fnd.out.fillColor
End if

$altFill_i:=Fnd.out.defaultAltFill
If (Fnd.out.altFillColor#Null)
	$altFill_i:=Fnd.out.altFillColor
End if

OBJECT SET RGB COLORS(*; "Fnd_Out_ListBox"; $foreground_i; $fill_i; $altFill_i)
