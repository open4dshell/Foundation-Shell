//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_Attach ($list_t : Text; $relation_t : Text {; $columns_c : Collection {; $options_o : Object}})

// Shows the children of an input form's current record in an included list, and fills
//   it. Call it at On Load, which runs again for every record the navigation shows.

// The list is a subform container on the form, named as the list, whose subform is
//   Foundation's Fnd_Incl_List and whose expression type is Object, with no expression
//   of its own: Fnd_Incl gives it one. Nothing else goes on the form for it.

// ```
//   Fnd_Incl_Attach("Employee-Assignments"; "assignment")
//   Fnd_Incl_AddColumn("Employee-Assignments"; ->[Assignment]role; 120)
//   Fnd_Incl_AddColumn("Employee-Assignments"; "project.name"; 170; "Project")
// ```

// Attaching the same list to the same relation path again only reloads it: its columns,
//   their widths and order, and the user's sort carry to the next record, and are saved
//   on this machine for the next session. Attaching it to another path (a tab control
//   refilling one list) rebuilds the columns.

// Columns may be given here as a collection, each entry what Fnd_Incl_AddColumn takes as
//   its field. Options:

// ```
//   orderBy       Text  ORDA order string for the first sort; header clicks take over
//   open          Text  How rows open: "process" (a process of their own), "modal" (a
//                       modal window in front, in this process, inside any transaction it
//                       is in) or "none". Unset: modal while the process is in a
//                       transaction, otherwise a process of their own
//   buttons       Text  The buttons to show under the list, any of "add edit delete"
//   onCellChange  Text  Host method called before a changed cell is saved
//   onAddRow      Text  Host method called with a new row before its first save
//   onDeleteRow   Text  Host method called with a row before it is deleted
//   onSaveError   Text  Host method called when a save, an add or a delete fails
// ```

// A list of the form's own table is read-only and its rows never open, as one of them
//   may be the record being edited.

// Access: Shared

// Parameters:
//   $list_t : Text : The subform container's object name
//   $relation_t : Text : The relation path from the form's table, such as "assignment" or "invoice.lineItem"
//   $columns_c : Collection : The columns (optional)
//   $options_o : Object : The options (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($list_t : Text; $relation_t : Text; $columns_c : Collection; $options_o : Object)

var $parentClass_t; $childClass_t : Text
var $numberOfParameters_i : Integer
var $table_ptr; $container_ptr : Pointer
var $state_o : Object
var $new_b : Boolean

Fnd_Incl_Init

$numberOfParameters_i:=Count parameters
$table_ptr:=Current form table

Case of
	: (Is nil pointer($table_ptr))
		Fnd_Gen_BugAlert("Fnd_Incl_Attach"; "The included list "+$list_t+" must be on a table's input form.")

	: (OBJECT Get type(*; $list_t)#Object type subform)
		Fnd_Gen_BugAlert("Fnd_Incl_Attach"; "There is no subform container named "+$list_t+" on this form. Place one, with Fnd_Incl_List as its subform and Object as its expression type.")

	: (Form=Null)
		Fnd_Gen_BugAlert("Fnd_Incl_Attach"; "The included list "+$list_t+" needs a form with a Form object.")

	Else
		$parentClass_t:=Table name($table_ptr)
		$childClass_t:=Fnd_Incl_RelationTarget($parentClass_t; $relation_t)

		If ($childClass_t="")
			Fnd_Gen_BugAlert("Fnd_Incl_Attach"; "\""+$relation_t+"\" is not a relation path from ["+$parentClass_t+"] to many records. Its one-to-many relations are: "+Fnd_Incl_ToManyNames($parentClass_t).join(", ")+".")

		Else
			// The list's state, on the host's Form so it lasts across the records a DIALOG
			//   visit shows; the subform's Form is this same object
			If (Form.Fnd_Incl=Null)
				Form.Fnd_Incl:=New object
			End if
			$state_o:=Form.Fnd_Incl[$list_t]
			If ($state_o=Null)
				$state_o:=New object
				Form.Fnd_Incl[$list_t]:=$state_o
			End if

			$new_b:=(String($state_o.relation)#$relation_t)  // New, or re-targeted

			$state_o.list:=$list_t
			$state_o.parentTable:=Table($table_ptr)
			$state_o.formName:=Current form name

			If (($numberOfParameters_i>=4) && ($options_o#Null))
				$state_o.options:=OB Copy($options_o)
			End if

			If ($new_b)
				If (($numberOfParameters_i<4) || ($options_o=Null))
					$state_o.options:=New object
				End if

				$state_o.relation:=$relation_t
				$state_o.dataClass:=$childClass_t
				$state_o.tableNum:=ds[$childClass_t].getInfo().tableNumber
				$state_o.selfJoin:=($childClass_t=$parentClass_t)
				$state_o.columns:=New collection
				$state_o.sortBy:=Choose(Value type($state_o.options.orderBy)=Is text; $state_o.options.orderBy; "")

				// The user's layout for this form, list and relation path, saved on this machine:
				//   Fnd_Incl_AddColumn puts the columns in its order at its widths
				$state_o.layoutKey:="Fnd_Incl "+$parentClass_t+"."+Current form name+" "+$list_t+" "+$relation_t
				$state_o.layout:=Fnd_Pref_GetObject($state_o.layoutKey; Null)
				If ($state_o.layout#Null)
					If ((Value type($state_o.layout.columns)#Is collection) | (Value type($state_o.layout.sortBy)#Is text))
						$state_o.layout:=Null  // Not one of ours
					Else
						If ($state_o.layout.sortBy#"")
							$state_o.sortBy:=$state_o.layout.sortBy
						End if
					End if
				End if
				$state_o.currentItem:=Null
				$state_o.position:=0
			End if

			$state_o.filter:=Null  // A filter does not carry to another record or relation path
			$state_o.highlighted:=Null  // Nor do the highlighted rows

			// The container's own object variable becomes the subform's Form
			$container_ptr:=OBJECT Get pointer(Object named; $list_t)
			$container_ptr->:=$state_o

			ARRAY LONGINT($events_al; 1)
			$events_al{1}:=On Page Change  // Fnd_IO_InputFormMethod hides the filter then
			OBJECT SET EVENTS(*; ""; $events_al; Enable events others unchanged)

			// The rest happens in the subform, where the listbox is
			$state_o.attached:=False
			EXECUTE METHOD IN SUBFORM($list_t; "Fnd_Incl_AttachIn"; *; $list_t; $new_b; $columns_c)

			// A subform on a page not shown yet does not exist until it is: kept for
			//   Fnd_Incl_AttachPending, with any columns Fnd_Incl_AddColumn adds meanwhile
			If (Not($state_o.attached))
				If ($state_o.pending=Null)
					$state_o.pending:=New object("new"; $new_b; "added"; New collection)
				Else
					$state_o.pending.new:=($state_o.pending.new | $new_b)
					If ($new_b)
						$state_o.pending.added:=New collection
					End if
				End if
				$state_o.pending.columns:=$columns_c
			End if
		End if
End case
