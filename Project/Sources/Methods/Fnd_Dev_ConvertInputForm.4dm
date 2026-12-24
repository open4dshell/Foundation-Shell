//%attributes = {"shared":true,"folder":"Fnd_Dev","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dev_ConvertInputForm (->table{; form name{; new form name{; silent}}}) --> Object

// Saves a modern copy of one of your input forms beside the original, for you to
//   adjust in the Form editor. The original is never changed. The copy follows dark
//   mode, and its fields take the look of each platform from the Fnd_ThemeField
//   style, which is added to your styleSheets.css the first time.
// It asks before writing anything, then says what may need adjusting. To use the
//   new form, name it with Fnd_IO_InputFormName in Fnd_Hook_IO_DisplayRecord.

// Interpreted mode only, with the sources on disk.

// Access: Shared

// Parameters:
//   $table_ptr : Pointer : The table the form belongs to
//   $source_t : Text : The form to convert (optional, default "Input")
//   $target_t : Text : The name of the new form (optional, default is the form name plus "_Modern")
//   $silent_b : Boolean : True to convert without any dialogs (optional)

// Returns:
//   $report_o : Object : success and message; themed and recoloured counts; and the object
//     names in narrow, crowded and fixedColours that may need adjusting; nameUsed lists your
//     project methods that name the original form, so may need the new name as well

// Created by Wayne Stewart on 2026-12-23
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $source_t : Text; $target_t : Text; $silent_b : Boolean)->$report_o : Object

var $form_t; $new_t; $cr_t; $message_t : Text
var $go_b : Boolean

$cr_t:=Char(Carriage return)
$form_t:=Choose($source_t=""; "Input"; $source_t)
$new_t:=Choose($target_t=""; $form_t+"_Modern"; $target_t)

$go_b:=$silent_b
If (Not($silent_b))
	$message_t:="Create the form "+$new_t+" for "+Table name($table_ptr)+", from "+$form_t+"?"+$cr_t+$cr_t
	$message_t:=$message_t+$form_t+" is not changed. A style may be added to styleSheets.css."
	$go_b:=(Fnd_Dlg_Confirm($message_t; "Create")=1)
End if 

If ($go_b)
	$report_o:=Fnd_FCS_ConvertInputForm($table_ptr; $form_t; $new_t)
Else 
	$report_o:=New object("success"; False; "message"; "Cancelled.")
End if 

If ($go_b & Not($silent_b))
	If ($report_o.success)
		$message_t:=$new_t+" was created."+$cr_t+$cr_t
		$message_t:=$message_t+"Fields restyled: "+String($report_o.themed)+$cr_t
		$message_t:=$message_t+"Narrow, so text may be cut off: "+String($report_o.narrow.length)+$cr_t
		$message_t:=$message_t+"Too close together for Fluent UI: "+String($report_o.crowded.length)+$cr_t
		$message_t:=$message_t+"Keep a colour of their own: "+String($report_o.fixedColours.length)
		If ($report_o.nameUsed.length>0)
			$message_t:=$message_t+$cr_t+$cr_t+"Check these methods, which name the form "+$form_t+": "+$report_o.nameUsed.join(", ")
		End if 
	Else 
		$message_t:=$report_o.message
	End if 
	Fnd_Dlg_Alert($message_t)
End if 
