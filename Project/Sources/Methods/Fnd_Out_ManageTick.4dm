//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ManageTick

// Applies a modifier-click on a Manage Layouts tick box, once the list box has
//   flipped the clicked row: Command (Ctrl on Windows) sets every row to the
//   clicked row's new state, Shift every row from the previously clicked row
//   to this one, Option (Alt on Windows) every row of the clicked row's table.
//   A plain click changes nothing here. Then sets Delete's enabled state.
//   Call it from the tick column's On Data Change.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-10-16
// ----------------------------------------------------

var $column_i; $row_i; $first_i; $last_i : Integer
var $state_b : Boolean
var $row_o : Object

LISTBOX GET CELL POSITION(*; "list_layouts"; $column_i; $row_i)

If ($row_i>=1) && ($row_i<=Form.rows.length)

	$state_b:=Bool(Form.rows[$row_i-1].tick)

	Case of

		: (Macintosh command down)
			For each ($row_o; Form.rows)
				$row_o.tick:=$state_b
			End for each

		: (Shift down) && (Form.lastTickRow#Null)
			$first_i:=Choose(Num(Form.lastTickRow)<$row_i; Num(Form.lastTickRow); $row_i)
			$last_i:=Choose(Num(Form.lastTickRow)<$row_i; $row_i; Num(Form.lastTickRow))
			For each ($row_o; Form.rows.slice($first_i-1; $last_i))
				$row_o.tick:=$state_b
			End for each

		: (Macintosh option down)
			For each ($row_o; Form.rows.query("tableNumber = :1"; Form.rows[$row_i-1].tableNumber))
				$row_o.tick:=$state_b
			End for each

	End case

	// Changing other rows' ticks does not repaint them; a fresh collection makes the list box redraw
	Form.rows:=Form.rows.copy()
	Form.lastTickRow:=$row_i

End if

OBJECT SET ENABLED(*; "btn_delete"; (Form.rows.query("tick = :1"; True).length>0))
