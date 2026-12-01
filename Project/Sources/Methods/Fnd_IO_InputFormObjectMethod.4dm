//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_InputFormObjectMethod (->form object)

// 

// Access: Shared

// Parameters: 
//   $object_ptr : Pointer : Form object

// Returns: Nothing

// Created by Dave Batton on Oct 15, 2007
// Modified by Gary Boudreaux on Dec 21, 2008
//   NOTE: This method is called in the object methods of the inherited input form.
//     Should this NOT be used directly in our forms?
// Modified by: Walt Nelson (3/1/10)
// fails to resolve the "Self" pointer to get the variable name for some Windows users - on occasion per Dave Nasralla
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($object_ptr : Pointer; $inAction_t : Text)

var $variableName_t; $action_t : Text
var $tableNo_i; $fieldNo_i : Integer
var $allow_b; $optionKeyDown_b : Boolean

$action_t:=""  // Modified by: Walt Nelson (3/1/10) - DGN added default value 

// Modified by: Walt Nelson (3/1/10) - DGN added to allow second parameter 
If (Count parameters>1)
	$action_t:=$inAction_t
End if 


Case of 
	: (Form event code=On Clicked)
		RESOLVE POINTER($object_ptr; $variableName_t; $tableNo_i; $fieldNo_i)
		
		If ($action_t="")  // Modified by: Walt Nelson (3/1/10) - DGN added if statement for backward compatability 
			
			Case of 
				: ($variableName_t="Fnd_IO_OKButton_i")
					$action_t:="save"
				: (($variableName_t="Fnd_IO_CancelButton_i") | ($variableName_t="Fnd_IO_EscButton_i"))
					$action_t:="cancel"
				: ($variableName_t="Fnd_IO_FirstButton_i")
					$action_t:="first"
				: ($variableName_t="Fnd_IO_PrevButton_i")
					$action_t:="previous"
				: ($variableName_t="Fnd_IO_NextButton_i")
					$action_t:="next"
				: ($variableName_t="Fnd_IO_LastButton_i")
					$action_t:="last"
				: ($variableName_t="Fnd_IO_CloseButton_i")
					$action_t:="close"
					$optionKeyDown_b:=Macintosh option down
			End case 
		End if   // Modified by: Walt Nelson (3/1/10) - DGN added endif 
		
		$allow_b:=True
		If (Fnd_Shell_DoesMethodExist("Fnd_Hook_IO_InputFormButton")=1)
			EXECUTE METHOD("Fnd_Hook_IO_InputFormButton"; $allow_b; $action_t)
		End if 
		
		If ($allow_b)
			Case of 
				: ((Bool(Fnd.IO.inRecordDialog_b)) && (($action_t="save") | ($action_t="first") | ($action_t="previous") | ($action_t="next") | ($action_t="last")))  // Opened with DIALOG: see Fnd_IO_RecordDialog
					// Saved here, while the form is still loaded, as MODIFY RECORD does: a form that
					//   closes a transaction in On Unload must find the record already saved.
					//   Save always reaches the hook, as accept reaches On Validate; a move only when
					//   there is something to save.
					If (($action_t="save") || (Is new record(Current form table->)) || (Modified record(Current form table->)))
						Fnd_IO_CallOnValidate  // On Validate never fires under DIALOG
						
						If ((Is new record(Current form table->)) || (Modified record(Current form table->)))
							SAVE RECORD(Current form table->)
						End if 
					End if 
					
					If ($action_t#"save")
						Fnd.IO.dialogMove:=$action_t  // Fnd_IO_RecordDialog moves and shows the form again
						Form.Fnd_IO_page:=FORM Get current page  // For Fnd_IO_KeepPage: Form serves the whole visit
					End if 
					ACCEPT
					
				: ($action_t="close")
					If (($optionKeyDown_b) & (Fnd_IO_InputFormClose))
						Fnd_Wnd_CloseAllWindows
					End if 
				: ($action_t="cancel")
					CANCEL  // We need special handling for CANCEL, since REJECT doesn't work.
			End case 
			
		Else 
			REJECT
		End if 
End case 
