//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_UseDialog ({use?} | {->table {; use?}} | {->table; form name {; use?}}) --> Boolean

// Turns on, or asks about, opening input forms with DIALOG rather than with MODIFY RECORD and
//   ADD RECORD. Nothing opens with DIALOG until you turn it on, for the whole database, for a
//   table or for one form. The settings hold for every process, so set them once at startup,
//   for instance in Fnd_Hook_Shell_Startup. In a database new to Foundation, that hook is
//   created with Fnd_IO_UseDialog(True) in it.
//   Fnd_IO_UseDialog(True)                   turns it on (or off) for every form
//   Fnd_IO_UseDialog(->[Table]; True)        for every form of that table
//   Fnd_IO_UseDialog(->[Table]; "Input"; True)  for that one form
//   Fnd_IO_UseDialog(->[Table]; "Input")     True if that form opens with DIALOG
//   Fnd_IO_UseDialog(->[Table])              the same, for the current input form name
//   Fnd_IO_UseDialog                         the database-wide setting (False if never set)
// A form's own setting wins over its table's, and a table's over the database's. Turned on for
//   a table or the database, a form still opens with MODIFY RECORD when Foundation finds that it
//   handles On Validate without calling Fnd_Hook_IO_OnValidate, or cannot tell; turned on for
//   the form itself, it opens with DIALOG regardless.
// While a form object is set with Fnd_IO_InputFormName, its form always opens with DIALOG.
// A nil table pointer means a project form. Form names are not case-sensitive.

// Access: Shared

// Parameters:
//   $first_v : Variant : True or False (the database setting), or a table pointer (optional)
//   $second_v : Variant : True or False (the table setting), or a form name (optional)
//   $use_b : Boolean : True to open the form with DIALOG, False for MODIFY RECORD (optional)

// Returns:
//   $useDialog_b : Boolean : The value set, or True if the form opens with DIALOG

// Created by Wayne Stewart (Claude) (2026-11-27)
// Wayne Stewart, 2026-12-23 - a form set as a form object always opens with DIALOG
// ----------------------------------------------------

#DECLARE($first_v : Variant; $second_v : Variant; $use_b : Boolean)->$useDialog_b : Boolean

var $numberOfParameters_i; $tableNumber_i : Integer
var $name_t; $key_t; $action_t : Text
var $table_ptr : Pointer
var $routes_o : Object

$numberOfParameters_i:=Count parameters

Fnd_IO_Init

//MARK: Read the parameters
Case of
	: ($numberOfParameters_i=0)
		$action_t:="getHost"

	: (($numberOfParameters_i=1) && (Value type($first_v)=Is boolean))
		$action_t:="setHost"

	: (Value type($first_v)#Is pointer)
		Fnd_Gen_BugAlert("Fnd_IO_UseDialog"; "The first parameter must be True, False or a table pointer.")

	: ($numberOfParameters_i=1)
		$action_t:="getForm"

	: (($numberOfParameters_i=2) && (Value type($second_v)=Is boolean))
		$action_t:="setTable"

	: (Value type($second_v)#Is text)
		Fnd_Gen_BugAlert("Fnd_IO_UseDialog"; "The second parameter must be True, False or a form name.")

	: ($numberOfParameters_i=2)
		$action_t:="getForm"
		$name_t:=$second_v

	Else
		$action_t:="setForm"
		$name_t:=$second_v
End case

If (($action_t="getForm") || ($action_t="setTable") || ($action_t="setForm"))
	$table_ptr:=$first_v

	// A project form has no table: 0
	If (Is nil pointer($table_ptr))
		$tableNumber_i:=0
	Else
		$tableNumber_i:=Table($table_ptr)
	End if

	If (Length($name_t)=0)
		$name_t:=Fnd.IO.InputFormName_t
	End if

	// Object keys are case-sensitive; form names are not
	$key_t:=String($tableNumber_i)+"/"+Lowercase($name_t; *)
End if

//MARK: Set or get
Case of
	: ($action_t="getHost")
		$useDialog_b:=Bool(Storage.Fnd.IO.dialogHost)

	: ($action_t="setHost")
		$useDialog_b:=$first_v
		Use (Storage.Fnd.IO)
			Storage.Fnd.IO.dialogHost:=$useDialog_b
		End use

	: ($action_t="setTable")
		$useDialog_b:=$second_v
		If (Storage.Fnd.IO.dialogTables=Null)
			Use (Storage.Fnd.IO)
				Storage.Fnd.IO.dialogTables:=New shared object
			End use
		End if
		Use (Storage.Fnd.IO.dialogTables)
			Storage.Fnd.IO.dialogTables[String($tableNumber_i)]:=$useDialog_b
		End use

	: ($action_t="setForm")
		$useDialog_b:=$use_b
		If (Storage.Fnd.IO.dialogForms=Null)
			Use (Storage.Fnd.IO)
				Storage.Fnd.IO.dialogForms:=New shared object
			End use
		End if
		Use (Storage.Fnd.IO.dialogForms)
			Storage.Fnd.IO.dialogForms[$key_t]:=$useDialog_b
		End use

	: ($action_t="getForm")
		Case of
			: ((Fnd.IO.InputForm_o#Null) & ($name_t=Fnd.IO.InputFormName_t))
				$useDialog_b:=True  // MODIFY RECORD cannot show a form object

			: ((Storage.Fnd.IO.dialogForms#Null) && (Value type(Storage.Fnd.IO.dialogForms[$key_t])=Is boolean))
				// The developer's word on the form beats the scan
				$useDialog_b:=Storage.Fnd.IO.dialogForms[$key_t]

			: ((Storage.Fnd.IO.dialogTables#Null) && (Value type(Storage.Fnd.IO.dialogTables[String($tableNumber_i)])=Is boolean) && Not(Bool(Storage.Fnd.IO.dialogTables[String($tableNumber_i)])))
				$useDialog_b:=False

			: (((Storage.Fnd.IO.dialogTables#Null) && (Value type(Storage.Fnd.IO.dialogTables[String($tableNumber_i)])=Is boolean)) || Bool(Storage.Fnd.IO.dialogHost))
				// Turned on for the table or the database: only a form the scan cleared. The routes
				//   are loaded here and nowhere sooner, so a host that never opts in never scans.
				If (Not(Bool(Storage.Fnd.IO.routesLoaded)))
					Fnd_IO_RoutesLoad
				End if

				$routes_o:=Storage.Fnd.IO.routes
				$useDialog_b:=(($routes_o#Null) && (Value type($routes_o[$key_t])=Is text) && ($routes_o[$key_t]="dialog"))

			Else
				$useDialog_b:=False
		End case
End case
