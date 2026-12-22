//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_OpenModal ($list_t : Text; $index_i : Integer {; $values_c : Collection})

// Opens one of an included list's rows in the children's input form, in a modal window in
//   front of the parent and in the parent's process, so what is saved there joins any
//   transaction the parent is in. Next and Previous page through the list's rows.
//   Fnd_Hook_IO_DisplayRecord runs first, as for any record; it may set the window's title
//   and position, but the window is always a modal one. Foundation's process state, and
//   the parent's record and selection, are as they were when it closes, and the list is
//   reloaded.

// An index of -1 opens a new row instead, with the given field values set on it (the
//   link to the parent): Fnd_Incl_AddRow.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name
//   $index_i : Integer : The row's index in the list's records, from 0; -1 for a new row
//   $values_c : Collection : A new row's field values, each {field: number; value} (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// Wayne Stewart, 2026-12-22 - shows the form object set with Fnd_IO_InputFormName, when there is one
// ----------------------------------------------------

#DECLARE($list_t : Text; $index_i : Integer; $values_c : Collection)

var $parentSelection_t; $childSelection_t; $savedMove_t; $savedForm_t : Text
var $savedForm_o : Object
var $savedFormType_i; $savedListWindow_i; $savedOK_i; $window_i : Integer
var $parent_ptr; $child_ptr; $savedTable_ptr : Pointer
var $state_o : Object
var $parentModified_b : Boolean

$state_o:=Fnd_Incl_List($list_t)
$parent_ptr:=Table(Num($state_o.parentTable))  // The input form's table: in the subform, Current form table is Nil
$child_ptr:=Table($state_o.tableNum)

// Saved here and put back below
$savedTable_ptr:=Fnd_Gen_CurrentTable
$savedFormType_i:=Fnd_Gen_CurrentFormType
$savedForm_t:=Fnd.IO.InputFormName_t  // The hook may change it
$savedForm_o:=Fnd.IO.InputForm_o
Fnd.IO.InputForm_o:=Null  // The parent's; the hook may set one for the child
$savedMove_t:=String(Fnd.IO.dialogMove)
$savedListWindow_i:=Num(Fnd.IO.listWindow)
$savedOK_i:=OK

// The child's form may load the parent's table through a relation, which would replace the
//   parent's record, edits and all, and the selection its Next and Previous use
$parentSelection_t:="Fnd_Incl_Parent_"+String(Current form window)
$childSelection_t:="Fnd_Incl_Child_"+String(Current form window)
$parentModified_b:=Modified record($parent_ptr->)
If ($parentModified_b)
	PUSH RECORD($parent_ptr->)  // Only then: POP RECORD marks the record it restores as modified
End if
COPY NAMED SELECTION($parent_ptr->; $parentSelection_t)
COPY NAMED SELECTION($child_ptr->; $childSelection_t)

// The rows become the children's selection, for the child's Next and Previous
If ($index_i>=0)
	USE ENTITY SELECTION($state_o.records)
	GOTO SELECTED RECORD($child_ptr->; $index_i+1)
Else
	REDUCE SELECTION($child_ptr->; 0)  // Fnd_IO_RecordDialog creates the record
End if

Fnd_Gen_CurrentTable($child_ptr)
Fnd_Gen_CurrentFormType(Fnd_Gen_InputForm)
Fnd.IO.listWindow:=0  // No Fnd_Out list to tell about a save

Fnd_Wnd_Title(Fnd_IO_GetWindowTitle($child_ptr; Choose($index_i<0; New record; Record number($child_ptr->))))
Fnd_Wnd_Position(Fnd_Wnd_StackedOnWindow)
Fnd_Wnd_CloseBox(True)

If (Fnd_Shell_DoesMethodExist("Fnd_Hook_IO_DisplayRecord")=1)
	EXECUTE METHOD("Fnd_Hook_IO_DisplayRecord"; *)
End if

Fnd_Wnd_Type(Movable form dialog box)  // After the hook: a window that is not modal would leave the parent usable
$window_i:=Fnd_Wnd_OpenFormWindow($child_ptr; Fnd_IO_InputFormShown)

Case of
	: ($index_i<0)
		Fnd_IO_RecordDialog($child_ptr; True; $values_c)
	: ((Locked($child_ptr->)) | (Read only state($child_ptr->)))
		Fnd_IO_InputFormDialog($child_ptr)  // To read, as Fnd_IO_DisplayRecord2 shows it
	Else
		Fnd_IO_RecordDialog($child_ptr; False)
End case

CLOSE WINDOW($window_i)

USE NAMED SELECTION($childSelection_t)
CLEAR NAMED SELECTION($childSelection_t)
USE NAMED SELECTION($parentSelection_t)  // Reloads the parent's record, which is enough when it had no edits
CLEAR NAMED SELECTION($parentSelection_t)
If ($parentModified_b)
	POP RECORD($parent_ptr->)
End if

Fnd_Gen_CurrentTable($savedTable_ptr)
Fnd_Gen_CurrentFormType($savedFormType_i)
Fnd_Gen_MenuBar
Fnd.IO.InputFormName_t:=$savedForm_t
Fnd.IO.InputForm_o:=$savedForm_o
Fnd.IO.dialogMove:=$savedMove_t
Fnd.IO.listWindow:=$savedListWindow_i
OK:=$savedOK_i

Fnd_Incl_Load($list_t)
