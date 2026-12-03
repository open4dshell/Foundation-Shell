// ----------------------------------------------------
// Project Method: Fnd_Hook_Out_RowStyle --> Object

// Foundation evaluates this hook for every row displayed in a Foundation output list, with
//   This set to the row's entity.

// Return an object with any of fontWeight, fontStyle, textDecoration, stroke and fill, as 4D's
//   Meta Info Expression describes; an empty object leaves the row as it is. A layout with its own
//   row-style rules is used instead of this hook.

// Access: Shared

// Parameters: None

// Returns:
//   $style_o : Object : The row's style

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

#DECLARE()->$style_o : Object

//MARK: Example code
// See https://foundation.open4dshell.com/docs/out

//$style_o.stroke:="red"  // Text colour: any CSS colour, "#C00000", "automatic" or "transparent"
//$style_o.fill:="#FFFFC0"  // Background colour, same values
//$style_o.fontWeight:="bold"  // "normal" or "bold"
//$style_o.fontStyle:="italic"  // "normal" or "italic"
//$style_o.textDecoration:="underline"  // "normal" or "underline"
//$style_o.unselectable:=True  // The row cannot be selected
//$style_o.disabled:=True  // The row is dimmed and cannot be entered
//$style_o.cell:=New object("MyColumn"; New object("stroke"; "blue"))  // One column only, named by its object name
//If ((Fnd_Gen_CurrentTable=(->[Invoices])) && (This.Total>500))
//	$style_o.fontWeight:="bold"  // Bold rows for invoices over 500
//End if 

$style_o:=New object  // An empty object leaves the row as it is. Font name and size belong to the list as a whole.

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code
