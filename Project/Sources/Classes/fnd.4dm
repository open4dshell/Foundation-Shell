/*  fnd
 Created by: Wayne Stewart, Foundation 5
 Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
 ------------------
Foundation as a whole through the class store: its release information, the
current table and form type, and the labels components publish to each other.

Status: a first step, not a complete API. This class covers part of the
Fnd_Gen module and shows the direction Foundation's code is taking; the
Fnd_Info and Fnd_Gen_ methods remain the complete, supported interface, and
more functions will follow in later releases.

 In a host:         cs.fnd.fnd.new().info("version")
 Inside Foundation: cs.fnd.new().info("version")

The namespace is the "Component namespace in the class store" setting, which is
"fnd" here. It governs how the host sees these classes; inside the component
they are plain cs.<name>.

Design decisions and assumptions:
- Every function delegates to the shared Foundation method of the same
  behaviour, so the class cannot drift from it.
- Stateless, so new() is cheap and instances are interchangeable. The current
  table and form type are Foundation's per-process state, the same ones the
  methods read and set.
- The component-label store lives on the Form object, so setComponentInfo,
  getComponentInfo and componentCheck only work while a form is loaded.
*/

	//MARK:- release information

Function info($infoRequested_t : Text)->$result_t : Text
	// Foundation's own labels: "version" (the release version, e.g. 6.0.0-rc.1),
	//   "info" (the full Get Info string) and "name". Anything else is not recognised.
	$result_t:=Fnd_Info($infoRequested_t)
	
	//MARK:- current table and form type

Function getCurrentTable->$result_ptr : Pointer
	// The current table, or a nil pointer when none is current. Falls back to
	//   the current form's table, then the current trigger's.
	$result_ptr:=Fnd_Gen_CurrentTable
	
Function setCurrentTable($table_ptr : Pointer)->$result_ptr : Pointer
	// Makes the table the current one, and returns it.
	$result_ptr:=Fnd_Gen_CurrentTable($table_ptr)
	
Function getCurrentFormType->$result_i : Integer
	// The type of the displayed form: 0 Fnd_Gen_NoForm, 1 Fnd_Gen_UnknownForm,
	//   2 Fnd_Gen_OutputForm, 3 Fnd_Gen_InputForm, 4 Fnd_Gen_PreferencesForm,
	//   5 Fnd_Gen_AboutForm.
	$result_i:=Fnd_Gen_CurrentFormType
	
	//MARK:- component labels

Function setComponentInfo($key_t : Text; $value_t : Text)->$result_t : Text
	// Publishes one label for another component to read, and returns it. The
	//   store lives on the Form object, so this only works while a form is loaded.
	var $componentData_o : Object
	
	If (Form.foundationComponentData=Null)
		Form.foundationComponentData:=New object
	End if 
	$componentData_o:=Form.foundationComponentData
	
	If (Count parameters>=2)
		$componentData_o[$key_t]:=$value_t
	End if 
	
	$result_t:=$componentData_o[$key_t]
	
Function getComponentInfo($key_t : Text)->$result_t : Text
	// Reads back a label another component published. Empty when there is none,
	//   or when no form is loaded.
	If (Form.foundationComponentData#Null)
		$result_t:=Form.foundationComponentData[$key_t]
	Else 
		$result_t:=""
	End if 
	
Function componentCheck($calling_t : Text; $required_t : Text)->$result_b : Boolean
	// True when the required component answers. False alerts the developer first,
	//   and does not stop the caller — test the result and decide.
	var $info_t : Text
	$info_t:=This.getComponentInfo($required_t+":version")
	If ($info_t="")
		ALERT("Required component '"+$required_t+"' is not available.")
		$result_b:=False
	Else 
		$result_b:=True
	End if 
