//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValAction ($action_t : Text)

// Does one thing in the Fnd_Dev_OnValidate window (see Fnd_FCS_ConvertOnValidate for its Form
//   object). Call it from the form's own methods only:
//   "load": sets the fonts and the layout and shows the first case
//   "resize": lays the objects out for the window's size
//   "previous", "next": keeps the current case's edits, marks it skipped unless it was
//      applied, and shows the case before or after it
//   "apply": writes the two editable texts into the host and marks the case applied

// Access: Private

// Parameters:
//   $action_t : Text : "load", "resize", "previous", "next" or "apply"

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($action_t : Text)

var $case_o; $other_o; $copy_o : Object
var $left_i; $top_i; $right_i; $bottom_i; $width_i; $height_i; $areaTop_i; $areaBottom_i; $row_i; $column_i; $buttonTop_i; $secondTop_i : Integer
var $font_t; $hookName_t; $message_t; $fileName_t : Text
var $written_b : Boolean
var $code_o : Object
var $backup_file : 4D.File

$hookName_t:="Fnd_Hook_IO_OnValidate"

If (($action_t="previous") || ($action_t="next") || ($action_t="apply"))
	// The editable areas are bound to Form, so this keeps what the developer typed
	$case_o:=Form.cases[Form.index]
	$case_o.proposedHook:=Form.hookText
	$case_o.proposedMethod:=Form.methodText
End if

Case of
	: ($action_t="load")
		// Code reads best in a fixed-pitch face
		If (Is Windows)
			$font_t:="Consolas"
		Else
			$font_t:="Menlo"
		End if
		OBJECT SET FONT(*; "input_original"; $font_t)
		OBJECT SET FONT(*; "input_hook"; $font_t)
		OBJECT SET FONT(*; "input_method"; $font_t)
		Fnd_FCS_OnValAction("resize")

	: ($action_t="resize")
		// The code areas share the window: the original across the top third, the two proposals
		//   side by side below it. A text area's scrollbar sits 15 px outside its width.
		GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; Current form window)
		$width_i:=$right_i-$left_i
		$height_i:=$bottom_i-$top_i
		$buttonTop_i:=$height_i-20-22
		$areaTop_i:=120
		$areaBottom_i:=$buttonTop_i-14
		$row_i:=($areaBottom_i-$areaTop_i-10)\3
		$secondTop_i:=$areaTop_i+$row_i+10
		$column_i:=($width_i-90)\2

		OBJECT MOVE(*; "input_heading"; 20; 16; $width_i-20; 33; *)
		OBJECT MOVE(*; "input_notes"; 20; 40; $width_i-35; 110; *)
		OBJECT MOVE(*; "label_original"; 20; $areaTop_i; $width_i-20; $areaTop_i+16; *)
		OBJECT MOVE(*; "input_original"; 20; $areaTop_i+20; $width_i-35; $areaTop_i+$row_i; *)
		OBJECT MOVE(*; "label_hook"; 20; $secondTop_i; 20+$column_i; $secondTop_i+16; *)
		OBJECT MOVE(*; "input_hook"; 20; $secondTop_i+20; 20+$column_i; $areaBottom_i; *)
		OBJECT MOVE(*; "label_method"; 20+$column_i+35; $secondTop_i; $width_i-20; $secondTop_i+16; *)
		OBJECT MOVE(*; "input_method"; 20+$column_i+35; $secondTop_i+20; $width_i-35; $areaBottom_i; *)
		OBJECT MOVE(*; "btn_close"; 20; $buttonTop_i; 100; $buttonTop_i+22; *)
		OBJECT MOVE(*; "btn_apply"; $width_i-100; $buttonTop_i; $width_i-20; $buttonTop_i+22; *)
		OBJECT MOVE(*; "btn_next"; $width_i-190; $buttonTop_i; $width_i-110; $buttonTop_i+22; *)
		OBJECT MOVE(*; "btn_previous"; $width_i-280; $buttonTop_i; $width_i-200; $buttonTop_i+22; *)

	: ($action_t="previous")
		If ($case_o.status="pending")
			$case_o.status:="skipped"
		End if
		If (Form.index>0)
			Form.index:=Form.index-1
		End if

	: ($action_t="next")
		If ($case_o.status="pending")
			$case_o.status:="skipped"
		End if
		If (Form.index<(Form.cases.length-1))
			Form.index:=Form.index+1
		End if

	: ($action_t="apply")
		If (Fnd_Gen_ConfirmHostChanges)
			$message_t:=""

			// The originals are saved once, before the session first changes them
			If (Form.backupFolder#Null)
				Form.backupFolder.create()
				$fileName_t:=Replace string(Replace string($case_o.name; "/"; "-"; *); ":"; "-"; *)+".4dm"
				$backup_file:=Form.backupFolder.file($fileName_t)
				If (Not($backup_file.exists))
					$backup_file.setText($case_o.attributes+String($case_o.code); "UTF-8")
				End if

				$code_o:=Fnd_FCS_OnValReadCode($hookName_t)
				$backup_file:=Form.backupFolder.file($hookName_t+".4dm")
				If ($code_o.exists && Not($backup_file.exists))
					$backup_file.setText($code_o.attributes+$code_o.code; "UTF-8")
				End if
			End if

			// The hook first: a method that calls a hook that is not there would not compile
			If (Fnd_Shell_DoesMethodExist($hookName_t)=0)
				Fnd_Gen_RequiredHookMethod($hookName_t)  // Attributes and typing entry, as for any hook
			End if

			If (Fnd_Shell_DoesMethodExist($hookName_t)=0)
				$message_t:="Nothing was written: "+$hookName_t+" could not be created."
			Else
				$written_b:=Fnd_FCS_OnValWrite($hookName_t; Form.hookText)
				If ($written_b)
					$written_b:=Fnd_FCS_OnValWrite($case_o.path; Form.methodText)
					If ($written_b)
						$case_o.status:="applied"
						$case_o.code:=Form.methodText
						$message_t:="Applied."
					Else
						$message_t:=$hookName_t+" was written, but "+$case_o.name+" was not, or does not read back as written. "+String(Form.writeProblem)
					End if
				Else
					$message_t:="Nothing was written: "+$hookName_t+" was not written, or does not read back as written. "+String(Form.writeProblem)
				End if

				// Later cases start again from the hook as it now stands
				$code_o:=Fnd_FCS_OnValReadCode($hookName_t)
				If ($code_o.exists)
					Form.hookCurrent:=$code_o.code
					Form.hookExists:=True
					For each ($other_o; Form.cases)
						If ($other_o.status#"applied")
							$other_o.proposedHook:=Null
						End if
					End for each
				End if
			End if

			$case_o.message:=$message_t
		Else
			$case_o.message:="Nothing was written: Foundation may not change this host in this session."
		End if
End case

//MARK: Show the current case
If ($action_t#"resize")
	$case_o:=Form.cases[Form.index]

	If ($case_o.proposedMethod=Null)
		Fnd_FCS_OnValDraft($case_o; Form.hookCurrent)
	Else
		If ($case_o.proposedHook=Null)
			// The hook changed since this case was drafted: only the hook part is drafted again
			$copy_o:=OB Copy($case_o)
			Fnd_FCS_OnValDraft($copy_o; Form.hookCurrent)
			$case_o.proposedHook:=$copy_o.proposedHook
			$case_o.notes:=$copy_o.notes
		End if
	End if

	Form.heading:=String(Form.index+1)+" of "+String(Form.cases.length)+": "+$case_o.title+"   ("+$case_o.status+")"
	Form.notes:=Form.globalNotes
	If (Length(String($case_o.message))>0)
		Form.notes:=$case_o.message+Char(Carriage return)+Form.notes
	End if
	If (Length(String($case_o.notes))>0)
		Form.notes:=Form.notes+Char(Carriage return)+$case_o.notes
	End if
	Form.notes:=Fnd_Text_Trim(Form.notes)
	Form.original:=String($case_o.code)
	Form.hookText:=$case_o.proposedHook
	Form.methodText:=$case_o.proposedMethod

	OBJECT SET ENABLED(*; "btn_previous"; Form.index>0)
	OBJECT SET ENABLED(*; "btn_next"; Form.index<(Form.cases.length-1))
	OBJECT SET ENABLED(*; "btn_apply"; $case_o.status#"applied")
End if
