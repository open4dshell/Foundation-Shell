//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SpareWidthTarget ($inMode_t : Text; $inColumns_c : Collection) --> $target_t : Text

// Chooses the column of a list that takes the width left over in the window.
//   $inColumns_c is the visible columns in display order, each an object
//   {name : Text; width : Integer; isText : Boolean}. The mode is the list's
//   spareWidth setting: "none" returns "" (nothing is widened), "last" the last
//   column, "text" the widest column whose isText is True - the leftmost of
//   equals - or the last column when none is text. Any other mode is "none".
//   An empty or Null collection returns "".

// Access: Private

// Parameters:
//   $inMode_t : Text : "none", "last" or "text"
//   $inColumns_c : Collection : The visible columns, as above

// Returns:
//   $target_t : Text : The name of the column to widen, or "" for none

// Created by Wayne Stewart on 2026-12-10
// ----------------------------------------------------

#DECLARE($inMode_t : Text; $inColumns_c : Collection)->$target_t : Text

var $column_o; $widest_o : Object

$target_t:=""

If (($inColumns_c#Null) && ($inColumns_c.length>0))

	Case of
		: ($inMode_t="last")
			$target_t:=$inColumns_c[$inColumns_c.length-1].name

		: ($inMode_t="text")
			$widest_o:=Null
			For each ($column_o; $inColumns_c)
				If (Bool($column_o.isText))
					If (($widest_o=Null) || ($column_o.width>$widest_o.width))  // Strictly wider, so the leftmost of equals stays
						$widest_o:=$column_o
					End if
				End if
			End for each

			If ($widest_o#Null)
				$target_t:=$widest_o.name
			Else
				$target_t:=$inColumns_c[$inColumns_c.length-1].name  // No text column: the last
			End if

	End case

End if
