//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_Table ({$table_v : Variant}) --> $table_ptr : Pointer

// Says which table the columns that follow are for. Put it first in the column-defining
//   code of Fnd_Hook_IO_DisplayTable, before the Fnd_Out_AddField calls, so the code
//   reads the same as Select's and an included list's: a table, then its fields. It
//   adds and removes no column. Without a parameter it changes nothing and returns the
//   table Fnd_Out is building columns for.

// The table is a pointer, a table name or a table number, as Fnd_Gen_TablePointer takes
//   them. It must be the table the list is open for: a different one raises a bug alert
//   and changes nothing.

// ```
//   Fnd_Out_Table(->[Invoice])
//   Fnd_Out_AddField(->[Invoice]Number; 80; "Invoice no.")
//   Fnd_Out_AddField("Customer.Name")
// ```

// Access: Shared

// Parameters:
//   $table_v : Variant : A table pointer, name or number (optional)

// Returns:
//   $table_ptr : Pointer : The table the columns are for; nil if there is none

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($table_v : Variant)->$table_ptr : Pointer

var $declared_ptr; $current_ptr : Pointer
var $currentNum_i : Integer

Fnd_Out_Init

// As Fnd_Out_AddField does: the list's own table until a column says otherwise
$currentNum_i:=Num(Fnd.out.currentTable)
If ($currentNum_i=0)
	$current_ptr:=Fnd_Gen_CurrentTable
	If (Not(Is nil pointer($current_ptr)))
		$currentNum_i:=Table($current_ptr)
		Fnd.out.currentTable:=$currentNum_i
	End if
End if

If (Count parameters>=1)
	$declared_ptr:=Fnd_Gen_TablePointer($table_v)
	If (Not(Is nil pointer($declared_ptr)))
		If (($currentNum_i>0) && (Table($declared_ptr)#$currentNum_i))
			Fnd_Gen_BugAlert("Fnd_Out_Table"; "This list is for ["+Table name($currentNum_i)+"], not ["+Table name(Table($declared_ptr))+"]. Its columns are unchanged.")
		Else
			Fnd.out.currentTable:=Table($declared_ptr)
		End if
	End if
End if

If (Num(Fnd.out.currentTable)>0)
	$table_ptr:=Table(Num(Fnd.out.currentTable))
End if
