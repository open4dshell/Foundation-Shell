//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_ResizeAndShow

// Gives the columns the widths the user last chose for this chooser, if any, or else fits
//   them to their contents. The list box is hidden until then, so the user does not see it
//   scroll and change. Posted to the Select window by Fnd_Slct_Dialog.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart on 2026-12-15
// ----------------------------------------------------

var $column_o : Object

If (Form.savedColumns#Null)
	For each ($column_o; Form.columns)
		If (Num(Form.savedColumns[$column_o.fo_field])>0)
			$column_o.fo_width:=Num(Form.savedColumns[$column_o.fo_field])
		End if
	End for each
	Fnd_Slct_FillLastColumn
	Fnd_Slct_Reveal

Else
	Fnd_Slct_FitColumns  // Its last step reveals the list
End if
