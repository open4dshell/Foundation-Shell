//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_OnValDraft ($case_o : Object; $hook_t : Text)

// Drafts the conversion of one case from Fnd_FCS_OnValCases, starting from the hook's present
//   text. Sets the case's proposedMethod (the method's whole new text, without its On Validate
//   branch), proposedHook (the hook's whole new text, unchanged when the branch held nothing
//   to move) and notes (Text: what the developer should know, in plain words).
//   When the method's shape is not recognised both proposals are the texts unchanged and the
//   notes say why. Reads nothing from the host or the form.

// Access: Private

// Parameters:
//   $case_o : Object : The case; its code property holds the method's present text
//   $hook_t : Text : The hook's present text, without its //%attributes line

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($case_o : Object; $hook_t : Text)

var $extract_o; $merge_o : Object
var $notes_c; $undeclared_c : Collection
var $tableName_t; $formName_t; $note_t : Text

$notes_c:=New collection
$extract_o:=Fnd_FCS_OnValExtract(String($case_o.code))

If ($extract_o.recognised)
	$case_o.proposedMethod:=$extract_o.method

	If ($case_o.kind="project")
		$notes_c.push("Foundation now sends On Validate to Fnd_Hook_IO_OnValidate itself, so no input form needs an On Validate branch. The branch is removed from this method.")
	Else
		$notes_c.push("Foundation now sends On Validate to Fnd_Hook_IO_OnValidate itself, so the form needs no On Validate branch. The branch is removed.")
	End if

	If (Length(Fnd_Text_Trim(Fnd_IO_StripComments($extract_o.body)))=0)
		// Nothing to move: the hook stays as it is
		$case_o.proposedHook:=$hook_t
		If ($extract_o.hookCalls>0)
			$notes_c.push("The branch only called Fnd_Hook_IO_OnValidate, so there is nothing to move and the hook is unchanged.")
		Else
			$notes_c.push("The branch was empty, so there is nothing to move and the hook is unchanged.")
		End if

	Else
		If ($case_o.kind="project")
			// A project method serves no particular form, so the entry is left for the developer to name
			$tableName_t:="TABLE?"
			$formName_t:="FORM?"
			$notes_c.push("This is a project method, so the tool cannot tell which table and form it serves. The hook entry uses the placeholders [TABLE?] and \"FORM?\": replace them before you apply. For a project form, replace the table test with Is nil pointer($table_ptr).")
		Else
			$tableName_t:=$case_o.tableName
			$formName_t:=$case_o.form
		End if

		$merge_o:=Fnd_FCS_OnValMergeHook($hook_t; $tableName_t; $formName_t; $extract_o.body)
		$case_o.proposedHook:=$merge_o.text

		If (Length($merge_o.note)>0)
			$notes_c.push($merge_o.note)
		End if

		If ($extract_o.hookCalls>0)
			$notes_c.push("The branch also called Fnd_Hook_IO_OnValidate; that call is not moved, since Foundation makes it.")
		End if

		$undeclared_c:=Fnd_FCS_OnValUndeclared($extract_o.body)
		If ($undeclared_c.length>0)
			$notes_c.push("The moved code uses local variables it does not declare: "+$undeclared_c.join(", ")+". Moved as it is, the hook would not compile: declare them in the hook's entry.")
		End if

		If ($case_o.kind="object")
			$notes_c.push("This is an object method: the code ran for the object "+$case_o.object+". Check that it still makes sense in the hook, which runs once for the whole form.")
		End if
	End if

Else
	$case_o.proposedMethod:=String($case_o.code)
	$case_o.proposedHook:=$hook_t
	$note_t:="Not drafted: "+$extract_o.reason
	If (Length($extract_o.line)>0)
		$note_t:=$note_t+" The line: "+$extract_o.line
	End if
	$notes_c.push($note_t+" Edit both texts by hand, then Apply.")
End if

$case_o.notes:=$notes_c.join(Char(Carriage return))
