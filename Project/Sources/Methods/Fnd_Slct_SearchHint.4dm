//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_SearchHint ($hint_t : Text {; $tooltip_t : Text})

// Replaces the text of the next Select dialog's search box. The hint is the grey text
//   in the empty box, shown as written. The tooltip is the help tip on the box. An empty
//   hint keeps Foundation's own text, and an empty tooltip gives no help tip. Call it
//   before Fnd_Slct_Record, which forgets both when the dialog closes.

// Access: Shared

// Parameters:
//   $hint_t : Text : The grey text in the empty search box
//   $tooltip_t : Text : The help tip (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($hint_t : Text; $tooltip_t : Text)

Fnd_Slct_Init

Fnd.Slct.searchHint:=$hint_t
Fnd.Slct.searchTooltip:=$tooltip_t
