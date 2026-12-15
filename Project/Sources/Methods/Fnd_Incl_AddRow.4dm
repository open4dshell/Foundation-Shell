//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_AddRow ($list_t : Text)

// What an included list's Add button does, callable from code too.

// On a list with an enterable column, creates the child in place, linked to the form's
//   current record, calls the list's onAddRow (False drops it), saves it, shows it at the
//   end of the list until the list is next sorted, and puts the cursor in its first
//   enterable cell. On a list without one, opens a new child, linked
//   the same way, in its input form, in a modal window in front: that is how a new row
//   opens whatever the list's open option, so the link can be set before the form shows.
//   Option-click (Alt-click) on the Add button of a list with an enterable column opens
//   the input form too; it makes no difference on a list without one. Where the children's
//   table has no input form to open, the click is ignored.

// Rows cannot be added to a self-join, or to a list attached across more than one
//   relation. A record that is not saved yet has to have its key assigned (at On Load)
//   before rows can be added to it from code; its Add button is greyed.

// Access: Shared

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-30
// Wayne Stewart (Claude), 2026-12-07 - Option-click on a list with no enterable column opens the input form, not a blank row
// ----------------------------------------------------

#DECLARE($list_t : Text)

var $column_t : Text
var $index_i : Integer
var $state_o; $key_o; $child_e; $status_o; $column_o : Object
var $records_es : 4D.EntitySelection
var $inPlace_b; $enterable_b : Boolean

Fnd_Incl_Init

If ((Not(Fnd_Incl_InSubform($list_t))) && (Fnd_Incl_List($list_t)#Null))
	EXECUTE METHOD IN SUBFORM($list_t; "Fnd_Incl_AddRow"; *; $list_t)  // Called on the input form: the list is in its subform

Else
	$state_o:=Fnd_Incl_List($list_t)

	If ($state_o=Null)
		Fnd_Gen_BugAlert("Fnd_Incl_AddRow"; "No included list named "+$list_t+" is attached on this form.")

	Else
		$key_o:=Fnd_Incl_ParentKey($state_o)

		Case of
			: ($key_o=Null)
				Fnd_Gen_BugAlert("Fnd_Incl_AddRow"; "Rows cannot be added to "+$list_t+": it is a list of the form's own table, or crosses more than one relation, or its table has no field related to this record's key.")

			: ((Value type($key_o.value)=Is text) && ($key_o.value=""))
				Fnd_Gen_BugAlert("Fnd_Incl_AddRow"; "This record has no key yet, so no row can be linked to it. Save it first, or assign its key at On Load.")

			: ((Value type($key_o.value)#Is text) && (Num($key_o.value)=0))
				Fnd_Gen_BugAlert("Fnd_Incl_AddRow"; "This record has no key yet, so no row can be linked to it. Save it first, or assign its key at On Load.")

			Else
				For each ($column_o; $state_o.columns)
					If (Bool($column_o.fo_enterable) && ($column_t=""))
						$column_t:=Fnd_Grid_ColumnName($list_t; $column_o.fo_field)
					End if
				End for each
				$enterable_b:=($column_t#"")
				$inPlace_b:=$enterable_b & Not(Macintosh option down)  // A row nobody can type into is no use: a read-only list always opens the form

				Case of
					: ($inPlace_b)
						$child_e:=ds[$state_o.dataClass].new()
						$child_e[Field name(Num($state_o.tableNum); $key_o.field)]:=$key_o.value

						If (Fnd_Incl_Callback(String($state_o.options.onAddRow); New object("entity"; $child_e; "list"; $state_o)))
							$status_o:=Fnd_Incl_SaveEntity($child_e)
							If ($status_o.success)
								Fnd_Incl_Load($list_t)
								// At the end, where the user looks for it, until the list is next sorted
								$records_es:=$state_o.records.minus($child_e; dk keep ordered).copy()
								$records_es.add($child_e)
								$state_o.records:=$records_es
								$index_i:=$state_o.records.length-1
								If ($index_i>=0)
									LISTBOX SELECT ROW(*; "List"; $index_i+1; lk replace selection)
									$state_o.highlighted:=$state_o.records.slice($index_i; $index_i+1)
									Fnd_Incl_UpdateButtons($list_t)
									EDIT ITEM(*; $column_t; $index_i+1)
								End if
							Else
								Fnd_Incl_SaveFailed($list_t; $child_e; $status_o)
							End if
						End if

					: (Fnd_Incl_OpenMode($state_o)="none")  // No input form to open

					Else
						Fnd_Incl_OpenModal($list_t; -1; New collection(New object("field"; $key_o.field; "value"; $key_o.value)))
				End case
		End case
	End if
End if
