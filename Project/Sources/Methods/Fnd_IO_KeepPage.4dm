//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_KeepPage ({keep?} | {->table {; keep?}} | {->table; form name {; keep?}}) --> Boolean

// Turns on, or asks about, keeping an input form's page when the user moves to another
//   record with First, Previous, Next or Last. Off, each record opens on page 1. It applies
//   to forms opened with DIALOG (see Fnd_IO_UseDialog), and is off until you turn it on, for
//   the whole database, for a table or for one form. The settings hold for every process,
//   so set them once at startup, for instance in Fnd_Hook_Shell_Startup.
//   Fnd_IO_KeepPage(True)                    turns it on (or off) for every form
//   Fnd_IO_KeepPage(->[Table]; True)         for every form of that table
//   Fnd_IO_KeepPage(->[Table]; "Input"; True)   for that one form
//   Fnd_IO_KeepPage(->[Table]; "Input")      True if that form keeps its page
//   Fnd_IO_KeepPage(->[Table])               the same, for the current input form name
//   Fnd_IO_KeepPage                          the database-wide setting (False if never set)
// A form's own setting wins over its table's, and a table's over the database's. A nil
//   table pointer means a project form. Form names are not case-sensitive.

// Access: Shared

// Parameters:
//   $first_v : Variant : True or False (the database setting), or a table pointer (optional)
//   $second_v : Variant : True or False (the table setting), or a form name (optional)
//   $keep_b : Boolean : True to keep the page, False to start each record on page 1 (optional)

// Returns:
//   $keepPage_b : Boolean : The value set, or True if the form keeps its page

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($first_v : Variant; $second_v : Variant; $keep_b : Boolean)->$keepPage_b : Boolean

var $numberOfParameters_i; $tableNumber_i : Integer
var $name_t; $key_t; $tableKey_t; $action_t : Text
var $table_ptr : Pointer

$numberOfParameters_i:=Count parameters

Fnd_IO_Init

//MARK: Read the parameters
Case of
	: ($numberOfParameters_i=0)
		$action_t:="getHost"

	: (($numberOfParameters_i=1) && (Value type($first_v)=Is boolean))
		$action_t:="setHost"

	: (Value type($first_v)#Is pointer)
		Fnd_Gen_BugAlert("Fnd_IO_KeepPage"; "The first parameter must be True, False or a table pointer.")

	: ($numberOfParameters_i=1)
		$action_t:="getForm"

	: (($numberOfParameters_i=2) && (Value type($second_v)=Is boolean))
		$action_t:="setTable"

	: (Value type($second_v)#Is text)
		Fnd_Gen_BugAlert("Fnd_IO_KeepPage"; "The second parameter must be True, False or a form name.")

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

	$tableKey_t:=String($tableNumber_i)
	$key_t:=$tableKey_t+"/"+Lowercase($name_t; *)  // Object keys are case-sensitive; form names are not
End if

//MARK: Set or get
Case of
	: ($action_t="getHost")
		$keepPage_b:=Bool(Storage.Fnd.IO.keepPageHost)

	: ($action_t="setHost")
		$keepPage_b:=$first_v
		Use (Storage.Fnd.IO)
			Storage.Fnd.IO.keepPageHost:=$keepPage_b
		End use

	: ($action_t="setTable")
		$keepPage_b:=$second_v
		If (Storage.Fnd.IO.keepPageTables=Null)
			Use (Storage.Fnd.IO)
				Storage.Fnd.IO.keepPageTables:=New shared object
			End use
		End if
		Use (Storage.Fnd.IO.keepPageTables)
			Storage.Fnd.IO.keepPageTables[$tableKey_t]:=$keepPage_b
		End use

	: ($action_t="setForm")
		$keepPage_b:=$keep_b
		If (Storage.Fnd.IO.keepPageForms=Null)
			Use (Storage.Fnd.IO)
				Storage.Fnd.IO.keepPageForms:=New shared object
			End use
		End if
		Use (Storage.Fnd.IO.keepPageForms)
			Storage.Fnd.IO.keepPageForms[$key_t]:=$keepPage_b
		End use

	: ($action_t="getForm")
		Case of
			: ((Storage.Fnd.IO.keepPageForms#Null) && (Value type(Storage.Fnd.IO.keepPageForms[$key_t])=Is boolean))
				$keepPage_b:=Storage.Fnd.IO.keepPageForms[$key_t]

			: ((Storage.Fnd.IO.keepPageTables#Null) && (Value type(Storage.Fnd.IO.keepPageTables[$tableKey_t])=Is boolean))
				$keepPage_b:=Storage.Fnd.IO.keepPageTables[$tableKey_t]

			Else
				$keepPage_b:=Bool(Storage.Fnd.IO.keepPageHost)
		End case
End case
