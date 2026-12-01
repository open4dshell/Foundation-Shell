//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_OpenMode ($state_o : Object) --> $mode_t : Text

// How an included list's rows open, now: "process" (in a process of their own, through
//   Fnd_IO_DisplayRecord), "modal" (in front of the parent, in its process) or "none".
//   A list is inert ("none") when it is a self-join, when its open option is "none", or
//   when the children's table has no form named by Fnd_IO_InputFormName. Otherwise the
//   open option decides; unset, rows open modally while the process is in a transaction.

// Access: Private

// Parameters:
//   $state_o : Object : The list's state (Fnd_Incl_List)

// Returns:
//   $mode_t : Text : "process", "modal" or "none"

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($state_o : Object)->$mode_t : Text

var $open_t : Text
var $table_ptr : Pointer

ARRAY TEXT($formNames_at; 0)

$open_t:=""
If ($state_o.options#Null)
	$open_t:=String($state_o.options.open)
End if

$mode_t:="none"

If ((Not(Bool($state_o.selfJoin))) && ($open_t#"none"))
	$table_ptr:=Table(Num($state_o.tableNum))
	FORM GET NAMES($table_ptr->; $formNames_at; Fnd_IO_InputFormName; *)

	If (Size of array($formNames_at)>0)
		Case of
			: (($open_t="process") | ($open_t="modal"))
				$mode_t:=$open_t

			: (In transaction)
				$mode_t:="modal"

			Else
				$mode_t:="process"
		End case
	End if
End if
