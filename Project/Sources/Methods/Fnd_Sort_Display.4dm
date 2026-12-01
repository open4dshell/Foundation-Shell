//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Sort","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Sort_Display ({->table})

// Displays the simple Sort dialog and sorts the table's selection by the field chosen.
//   A Fnd_Out list window showing that table is refreshed to the new order.

// Access: Shared

// Parameters: 
//   $inPointerTable_ptr : Pointer : A pointer to the table to use (optional)

// Returns: Nothing

// Created by Dave Batton on Nov 28, 2003
// Modified by Dave Batton on Mar 30, 2004
//   Now uses the optional parameter the documentation says it uses.
//   No longer does anything (including cause errors) if the pointer is nil.
// Modified by Dave Batton on May 30, 2004
//   Changed the Fnd_Loc_GetString calls to Fnd_Gen_GetString calls.
// Modified by Dave Batton on Nov 9, 2004
//   The Fnd_VS component is now optional.
// Modified by Dave Batton on Nov 19, 2004
//   Fixed a problem (4D bug I think) that causes 4D to crash when sorting on a text field.
//Modified by Mike Erickson on Oct 4 2005
//   Added a hook for ASG's QueryPack component. Fixed the dumb parameter declaration problem.
// Modified by Dave Batton on Mar 3, 2006
//   Added support for the Fnd_Out component.
// Modified by: Walt Nelson (2/23/10) - to use preserve automatic relations status
// Modified by: Walt W Nelson (5/30/17) - to fix memory allocation errors when sorting on Text fields - Dave Nasralla
// Mod by Wayne Stewart, 2018-04-16 - Removed calls to components that no longer exist
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inPointerTable_ptr : Pointer)

var $fieldType_i; $width_i; $height_i; $index_i : Integer
var $form_o : Object
var $table_ptr; $field_ptr : Pointer
var $fieldName_t : Text
C_BOOLEAN($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)

Fnd_Sort_Init

If (Count parameters>=1)
	Fnd.Sort.Table_ptr:=$inPointerTable_ptr  // DB040330
End if 

If (Fnd.Sort.Table_ptr#Null)  // A nil pointer is held as Null on an object, and Is nil pointer rejects Null  // DB040330
	$table_ptr:=Fnd.Sort.Table_ptr
	
	If (Fnd_Out_Active)  // The current selection must match the list before it is sorted, as Fnd_Find_Display does
		Fnd_Out_SynchroniseSelection
	End if 
	
	// Add the default search fields if the developer didn't add any.
	If (Fnd.Sort.Fields_c.length=0)
		Fnd_Sort_AddTable($table_ptr)  // Load the collections with field pointers and names.
	End if 
	
	// DB041108 - Get the table name.
	Fnd.Sort.TableName_t:=Fnd_VS_TableName($table_ptr)
	
	Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)  // Sheet or centered over window.
	Fnd_Wnd_Type(Movable form dialog box)
	Fnd_Wnd_Title(Fnd_Gen_GetString("Fnd_Sort"; "WindowTitle"))
	FORM GET PROPERTIES("Fnd_Sort_Dialog"; $width_i; $height_i)
	Fnd_Wnd_OpenWindow($width_i; $height_i)
	
	// The dialog's On Load sets the label, the selected field and the direction.
	//   Fields is the drop-down's object: its values are the field names, its index (0-based) the choice.
	$form_o:=New object("ascending"; 0; "descending"; 0; "Label_t"; ""; "Fields"; New object("values"; Fnd.Sort.FieldNames_c; "index"; 0))
	DIALOG("Fnd_Sort_Dialog"; $form_o)
	CLOSE WINDOW
	
	GET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)
	
	If (OK=1)
		
		SET AUTOMATIC RELATIONS(True; True)
		
		$index_i:=$form_o.Fields.index
		$field_ptr:=Fnd.Sort.Fields_c[$index_i]
		$fieldName_t:=Fnd.Sort.FieldNames_c[$index_i]
		$fieldType_i:=Fnd.Sort.FieldTypes_c[$index_i]
		If ($form_o.ascending=1)
			ORDER BY($table_ptr->; $field_ptr->; >)
		Else 
			ORDER BY($table_ptr->; $field_ptr->; <)
		End if 
		
		SET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)
		
		// Save the settings in the user's preferences file.
		Fnd_Sort_PrefsPut("Fnd_Sort: "+Fnd.Sort.TableName_t+" Sort Field"; $fieldName_t)
		Fnd_Sort_PrefsPut("Fnd_Sort: "+Fnd.Sort.TableName_t+" Sort Order"; ("Ascending"*$form_o.ascending)+("Descending"*$form_o.descending))
		
		// Save this value so the user can retrieve it from Fnd_Sort_SelectedField,
		//   and so we can use it again next time.
		Fnd.Sort.SelectedField_ptr:=$field_ptr
		Fnd.Sort.Direction_i:=$form_o.ascending-$form_o.descending  // Cool, eh? Gives us 1 or -1.
		
		If (Fnd_Out_Active && (Form#Null))  // The list shows its own entity selection: give it the new order, as Fnd_Menu_SortOrderEditor does
			Form.listData:=Create entity selection($table_ptr->).copy()
			Fnd_Out_Update
		End if 
		
		
	End if 
	
End if 

// Reset these items so we have a fresh palette for next time.
Fnd.Sort.Table_ptr:=Fnd_Gen_CurrentTable
Fnd.Sort.FieldNames_c:=New collection
Fnd.Sort.Fields_c:=New collection
Fnd.Sort.FieldTypes_c:=New collection
Fnd.Sort.MethodNames_c:=New collection
