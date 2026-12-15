//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Table ({$table_v : Variant}) --> $table_ptr : Pointer

// Starts a fresh column definition for the next Select dialog: it forgets any columns,
//   sort, search fields and search hint already declared, and records the table the
//   columns are for. Follow it with Fnd_Slct_AddField, Fnd_Slct_Sort,
//   Fnd_Slct_AddSearchField and Fnd_Slct_SearchHint, then call Fnd_Slct_Record, which
//   forgets it all again when the dialog closes. Without a parameter it changes nothing
//   and returns the table now declared.

// The table is a pointer, a table name or a table number, as Fnd_Gen_TablePointer takes
//   them. A table that cannot be found raises a bug alert and leaves nothing declared.

// ```
//   Fnd_Slct_Table(->[Invoice])
//   Fnd_Slct_AddField(->[Invoice]Number; 80)
//   Fnd_Slct_AddField("Customer.Name")
//   $number_i:=Fnd_Slct_Record(->[Invoice])
// ```

// Access: Shared

// Parameters:
//   $table_v : Variant : A table pointer, name or number (optional)

// Returns:
//   $table_ptr : Pointer : The table now declared; nil if there is none

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($table_v : Variant)->$table_ptr : Pointer

var $declared_ptr : Pointer

Fnd_Slct_Init

If (Count parameters>=1)
	Fnd_Slct_Reset(True)
	$declared_ptr:=Fnd_Gen_TablePointer($table_v)
	If (Not(Is nil pointer($declared_ptr)))
		Fnd.Slct.tableNum:=Table($declared_ptr)
	End if
End if

If (Fnd.Slct.tableNum>0)
	$table_ptr:=Table(Fnd.Slct.tableNum)
End if
