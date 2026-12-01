//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SearchHint (hint {; tooltip})

// Replaces the text of the output list's search box. Call it from
//   Fnd_Hook_Out_SearchFields, for the table being opened.
// The hint is the grey text in the empty box. It is shown as written, never
//   shortened. The tooltip is the help tip on the box and its icon; it may be
//   long and may contain carriage returns. An empty hint or tooltip keeps
//   Foundation's own text: for the hint, the field names that fit; for the
//   tooltip, every field name.
// Fnd_Out_SearchHelp returns that list of field names, so a tooltip can include
//   it, provided it is called after the Fnd_Out_AddSearchField lines.

// ```
//   Fnd_Out_SearchHint("Invoice no. or customer"; "Invoice numbers match from the start."+Char(Carriage return)+"Searches: "+Fnd_Out_SearchHelp)
// ```

// Access: Shared

// Parameters:
//   $hint_t : Text : The grey text in the empty search box
//   $tooltip_t : Text : The help tip (optional; default every searched field's name)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-08
// ----------------------------------------------------

#DECLARE($hint_t : Text; $tooltip_t : Text)

Fnd_Out_Init

Fnd.out.searchHint:=$hint_t
Fnd.out.searchTooltip:=$tooltip_t
