//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ColumnVAlign ($inColumnDefinition_o : Object) --> $alignment_i : Integer

// The vertical alignment a column's cells take: the column's own fo_vAlign
//   when it holds Align top, Align center or Align bottom, otherwise the
//   layout's (Fnd.out.columnVAlign), otherwise Align center. Headless.

// Access: Private

// Parameters:
//   $inColumnDefinition_o : Object : The column, from Fnd.out.lbox.columns

// Returns:
//   $alignment_i : Integer : Align top, Align center or Align bottom

// Created by Wayne Stewart (Claude) on 2026-10-18
// ----------------------------------------------------

#DECLARE($inColumnDefinition_o : Object)->$alignment_i : Integer

var $candidates_c : Collection
var $candidate_v : Variant

$alignment_i:=Align center

$candidates_c:=New collection(Fnd.out.columnVAlign; $inColumnDefinition_o.fo_vAlign)  // The column's own is last, so it wins

For each ($candidate_v; $candidates_c)
	If ((Value type($candidate_v)=Is real) && (($candidate_v=Align top) || ($candidate_v=Align center) || ($candidate_v=Align bottom)))
		$alignment_i:=$candidate_v
	End if
End for each
