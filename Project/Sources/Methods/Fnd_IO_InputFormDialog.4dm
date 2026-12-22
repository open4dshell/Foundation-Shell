//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_InputFormDialog (->table{; form data} | dialog formula; OK formula)

// Shows the current input form with DIALOG: the form object set with
//   Fnd_IO_InputFormName when there is one, otherwise the named form. Sets OK.
// Called by Foundation only. It is shared because the host passes it the two formulas.

// Access: Shared

// Parameters:
//   $first_v : Variant : The table's pointer, or a host formula that calls DIALOG
//   $second_o : Object : The form data (optional), or a host formula that returns OK

// Returns: Nothing

// Created by Wayne Stewart on 2026-12-23
// ----------------------------------------------------

#DECLARE($first_v : Variant; $second_o : Object)

var $table_ptr : Pointer
var $formData_o : Object

Fnd_IO_Init

If (Value type($first_v)=Is object)  // The host, answering the EXECUTE METHOD below
	Fnd.IO.hostDialog_o:=$first_v
	Fnd.IO.hostOK_o:=$second_o
	
Else 
	$table_ptr:=$first_v
	
	Case of 
		: ((Fnd.IO.InputForm_o=Null) & (Count parameters>=2))
			DIALOG($table_ptr->; Fnd.IO.InputFormName_t; $second_o)
			
		: (Fnd.IO.InputForm_o=Null)
			DIALOG($table_ptr->; Fnd.IO.InputFormName_t)
			
		Else 
			// 4D crashes when a component shows a form object with a host table (20.9 to 21 R6),
			//   so DIALOG runs in the host. The host has its own OK, which is read back.
			If (Fnd.IO.hostDialog_o=Null)
				If (Fnd_Shell_DoesMethodExist("Fnd_Host_ExecuteFormula")=1)
					EXECUTE METHOD("Fnd_Host_ExecuteFormula"; *; "Fnd_IO_InputFormDialog(Formula(DIALOG($1->; $2; $3)); Formula(OK))")
				End if 
			End if 
			
			If (Fnd.IO.hostDialog_o=Null)
				Fnd_Gen_BugAlert("Fnd_IO_InputFormDialog"; "A form object needs the host method Fnd_Host_ExecuteFormula.")
				OK:=0
			Else 
				$formData_o:=$second_o
				If ($formData_o=Null)
					$formData_o:=New object
				End if 
				Fnd.IO.hostDialog_o.call(Null; $table_ptr; Fnd.IO.InputForm_o; $formData_o)
				OK:=Num(Fnd.IO.hostOK_o.call())
			End if 
	End case 
End if 
