//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_Editor

// Opens the preferences editor: a list of the stored preferences, with their
//   types and values, editable in place and deletable.

// Local preferences are listed. Server scoped ones share the same store and are
//   shown when the checkbox asks for them, since a preference that plainly
//   exists should not look missing.

// ```
//   Fnd_Pref_Editor
// ```

// Access: Shared

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-15
// ----------------------------------------------------

// Fnd_Pref_Editor
// Created by Wayne Stewart (15/8/2026)
//  Method is an autostart type
// ----------------------------------------------------

var $ProcessID_i; $StackSize_i; $WindowID_i : Integer
var $Form_t; $DesiredProcessName_t : Text

// ----------------------------------------------------

$StackSize_i:=Fnd_Gen_DefaultStackSize
$Form_t:=""
$DesiredProcessName_t:=Current method name

If (Current process name=$DesiredProcessName_t)
	var $width_i; $height_i; $windowRef_i : Integer
	var $formData_o : Object
	
	Fnd_Pref_Init
	
	FORM GET PROPERTIES("Fnd_Pref_Editor"; $width_i; $height_i)
	
	Fnd_Wnd_Position(Fnd_Wnd_CenterOnScreen)
	Fnd_Wnd_Title("Preferences Explorer")
	Fnd_Wnd_Type(Plain form window)
	Fnd_Wnd_CloseBox(True)
	$windowRef_i:=Fnd_Wnd_OpenWindow($width_i; $height_i)
	
	Fnd_Menu_Window_Add()
	
	// Handed to the dialog as its Form object, the way Fnd_Pswd_GeneratorDialog
	//   does, so anything the form leaves on it can still be read here.
	$formData_o:=New object("windowID"; $windowRef_i)
	
	DIALOG("Fnd_Pref_Editor"; $formData_o)
	CLOSE WINDOW
	
	
Else 
	// This version allows for any number of processes
	// $ProcessID_i:=New Process(Current method name;$StackSize_i;$DesiredProcessName_t)
	
	// On the other hand, this version allows for one unique process
	$ProcessID_i:=New process(Current method name; $StackSize_i; $DesiredProcessName_t; *)
	
	RESUME PROCESS($ProcessID_i)
	SHOW PROCESS($ProcessID_i)
	BRING TO FRONT($ProcessID_i)
End if 

