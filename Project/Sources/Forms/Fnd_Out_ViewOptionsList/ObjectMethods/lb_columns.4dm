// ----------------------------------------------------
// Object Method: lb_columns (Show Columns hierarchical listbox)

// On Expand / On Collapse: the user clicked a break row's disclosure. The
//   cell position of a break row is the first array row beneath it
//   (hierarchical list boxes report array rows). The block key comes from
//   Form.voBlocks[row-1]. Send "collapse" so the state is saved on the pref and
//   restored by Fnd_Out_ViewOptionsListBuild on the next redraw.
//   Programmatic LISTBOX EXPAND/COLLAPSE (as ListBuild issues) does not
//   raise these events, so the republish that follows can't loop back here.

// Created by Wayne Stewart (Claude) on 2026-09-17
//     FND-72 hierarchical listbox variant
// ----------------------------------------------------

var $column_i; $row_i : Integer

Case of

	: (Form event code=On Selection Change)
		LISTBOX GET CELL POSITION(*; "lb_columns"; $column_i; $row_i)
		// A break row reports its first child's array row, so the row cannot tell
		//   a section from a column; the column can - a section is hierarchy
		//   level 1, a column level 2 (or a checkbox column beyond it).
		Form.selectedRow:=Choose($column_i>1; $row_i; 0)  // 0: a section (break) row, or nothing
		Fnd_Out_ViewOptionsColumnPanel("load")

	: (Form event code=On Expand) | (Form event code=On Collapse)

		LISTBOX GET CELL POSITION(*; "lb_columns"; $column_i; $row_i)

		If ($row_i>0)

			Fnd_Out_ViewOptionsSend("collapse"; New object("block"; Form.voBlocks[$row_i-1]; "collapsed"; (Form event code=On Collapse)))

		End if

End case
