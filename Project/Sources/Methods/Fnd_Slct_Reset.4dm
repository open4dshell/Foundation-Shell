//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Reset ({$definitionOnly_b : Boolean})

// Forgets what the host declared for the next Select dialog: the table, the columns,
//   the opening sort, the search fields and hint, and the two lines of text. The icon,
//   the window rectangle the host set (Fnd_Slct_WindowGeometry) and HideControls are left
//   alone. With $definitionOnly_b the
//   text is kept.

// Access: Private

// Parameters:
//   $definitionOnly_b : Boolean : True to keep the form text (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($definitionOnly_b : Boolean)

Fnd_Slct_Init

Fnd.Slct.tableNum:=0
Fnd.Slct.columns:=New collection
Fnd.Slct.sort:=New collection
Fnd.Slct.searchFields:=New collection
Fnd.Slct.searchHint:=""
Fnd.Slct.searchTooltip:=""

If (Not($definitionOnly_b))
	Fnd.Slct.text1:=""
	Fnd.Slct.text2:=""
End if
