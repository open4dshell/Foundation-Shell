// ----------------------------------------------------
// Project Method: Fnd_Hook_IO_OnValidate ($table_ptr; $formName_t)

// Foundation calls this hook when an input form's record is about to be saved: from On
//   Validate when the form is opened with MODIFY RECORD or ADD RECORD, and directly when it is
//   opened with DIALOG (where On Validate never fires).

// Put here what a form did in On Validate. The form itself needs no On Validate branch, and
//   one that calls this hook from its own branch runs it twice.
// This hook cannot refuse a save: use Fnd_Hook_IO_InputFormButton for that.
// $table_ptr is nil for a project form. Foundation does not open project forms, so a project
//   form calls this hook itself (both parameters are optional).

// Access: Shared

// Parameters:
//   $table_ptr : Pointer : The form's table, or a nil pointer for a project form (optional)
//   $formName_t : Text : The form's name (optional)

// Returns: Nothing

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $formName_t : Text)

var $params_i : Integer

$params_i:=Count parameters

If ($params_i<1)
	$table_ptr:=Current form table
End if 

If ($params_i<2)
	$formName_t:=Current form name
End if 

//MARK: Example code
// See https://foundation.open4dshell.com/docs/io

//Case of 
//	: ($table_ptr=(->[MyTable]))
//		Case of 
//			: ($formName_t="Input")
//				[MyTable]Modified:=Current date
//		End case 
//	: (Is nil pointer($table_ptr))  // A project form
//		Case of 
//			: ($formName_t="MyDialog")
//				LOG EVENT(Into system standard outputs; "MyDialog accepted")
//		End case 
//End case 

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code
