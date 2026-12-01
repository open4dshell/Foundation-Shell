//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_SanityChkDialog ($context_o : Object)

// The sanity check "dialog": hazards for an input form's On Validate code and for a table form
//   opened with DIALOG rather than MODIFY RECORD. Adds a warning for a form method or object
//   method, of a table form or project form, that calls Fnd_Hook_IO_OnValidate from its own
//   On Validate handling (see Fnd_FCS_OnValHandling). For table forms only, adds a note for a
//   form whose code handles On Validate without calling Fnd_Hook_IO_OnValidate, and, for an
//   object with the standard action firstRecord, previousRecord, nextRecord, lastRecord or
//   deleteRecord (which do nothing under DIALOG), a warning when DIALOG is turned on for the
//   form and a note otherwise. Foundation's own record buttons are exempt.

// Access: Private

// Parameters:
//   $context_o : Object : The context from Fnd_FCS_SanityCheck: forms; findings are pushed
//      onto its findings collection

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($context_o : Object)

var $form_o; $entry_o : Object
var $actions_c; $foundation_c; $codes_c; $parts_c : Collection
var $code_t; $key_t; $action_t; $state_t; $twice_t; $never_t; $severity_t; $message_t : Text

// The record actions act on the current record of a selection, which a form shown with
//   DIALOG does not have. The subrecord actions work on list boxes and subforms, so stay out.
$actions_c:=New collection("firstRecord"; "previousRecord"; "nextRecord"; "lastRecord"; "deleteRecord")

// Foundation handles its own buttons under DIALOG
$foundation_c:=New collection("Fnd_IO_OKButton_i"; "Fnd_IO_FirstButton_i"; "Fnd_IO_PrevButton_i"; "Fnd_IO_NextButton_i"; "Fnd_IO_LastButton_i")

$twice_t:="Calls Fnd_Hook_IO_OnValidate from its own On Validate branch; Foundation already sends On Validate to the hook, so under MODIFY RECORD it runs twice. Remove the branch (Fnd_Dev_ConvertOnValidate does it)."
$never_t:="Calls Fnd_Hook_IO_OnValidate from an On Validate branch, but a project form is shown with DIALOG, where On Validate never fires, so the branch never runs. Call the hook from the code that saves."

For each ($form_o; $context_o.forms)

	//MARK: The hook called from the form's own On Validate handling
	// Each method on its own: a Save button that calls the hook directly is fine
	If ($form_o.table>0)
		$severity_t:="warning"
		$message_t:=$twice_t
	Else 
		$severity_t:="note"  // Foundation never opens a project form, so nothing runs twice there
		$message_t:=$never_t
	End if 
	If (Value type($form_o.formMethod)=Is text)
		If (Fnd_FCS_OnValHandling($form_o.formMethod)="hook")
			$context_o.findings.push(New object("check"; "dialog"; "severity"; $severity_t; "where"; $form_o.label+", form method"; "message"; $message_t))
		End if
	End if
	For each ($key_t; $form_o.objectMethods)
		If ((Value type($form_o.objectMethods[$key_t])=Is text) && (Fnd_FCS_OnValHandling($form_o.objectMethods[$key_t])="hook"))
			$context_o.findings.push(New object("check"; "dialog"; "severity"; $severity_t; "where"; $form_o.label+", object "+$key_t; "message"; $message_t))
		End if
	End for each

	If ($form_o.table>0)

		//MARK: On Validate without the hook
		$codes_c:=New collection
		If (Value type($form_o.formMethod)=Is text)
			$codes_c.push($form_o.formMethod)
		End if
		For each ($key_t; $form_o.objectMethods)
			$codes_c.push($form_o.objectMethods[$key_t])
		End for each
		$code_t:=$codes_c.join(Char(Carriage return))

		If (Fnd_IO_RouteClassify($code_t)="modify")
			$context_o.findings.push(New object("check"; "dialog"; "severity"; "note"; "where"; $form_o.label; \
				"message"; "This form handles On Validate without calling Fnd_Hook_IO_OnValidate, so it keeps opening with MODIFY RECORD; run Fnd_Dev_ConvertOnValidate to move the code."))
		End if

		//MARK: Standard record actions
		If ($form_o.json#Null)
			$state_t:=Bool($form_o.dialogOn) ? "DIALOG is turned on for this form" : "DIALOG is not turned on for this form yet"

			For each ($entry_o; Fnd_FCS_SanityObjects($form_o.json))
				If (($entry_o.kind="object") && (Value type($entry_o.object.action)=Is text) && (Length($entry_o.object.action)>0) && ($foundation_c.indexOf($entry_o.name)<0))
					// A parameter, as in gotoPage?value=2, is not part of the action's name
					$parts_c:=Split string($entry_o.object.action; "?")
					$action_t:=($parts_c.length>0) ? $parts_c[0] : ""

					If ($actions_c.indexOf($action_t)>=0)
						$context_o.findings.push(New object("check"; "dialog"; "severity"; (Bool($form_o.dialogOn) ? "warning" : "note"); "where"; $form_o.label+", object "+$entry_o.name; \
							"message"; "Expected a button that works when the form is shown with DIALOG, but "+$entry_o.name+" has the standard action "+$action_t+", which does nothing there ("+$state_t+")."))
					End if
				End if
			End for each
		End if

	End if
End for each
