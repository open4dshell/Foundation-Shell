//%attributes = {"invisible":true,"lang":"en"}
// ----------------------------------------------------
// Project Method: Gen_IO_DisplayParent (parentTable; foreignKey)

// Opens the linked parent record in its own window. Does nothing when the
//   foreign key names no parent.

// Called from the Display button, or the display field itself, beside a
//   non-enterable parent-name field on a Foundation input form.
// Fnd_IO_DisplayRecord unloads the related record, which would leave the display
//   field blank on return; the second RELATE ONE restores it. Both statements are
//   only correct together, which is why they live here rather than at every call site.

// Access: Private — Foundation input forms only

// Parameters:
//   $parentTable_ptr : Pointer : The parent (one-side) table
//   $foreignKey_ptr : Pointer : The foreign key field on the current form's table

// Created by Wayne Stewart (2026-08-07)
// ----------------------------------------------------

#DECLARE($parentTable_ptr : Pointer; $foreignKey_ptr : Pointer)

//  Testing the current record after RELATE ONE, not Records in selection: the
//  latter describes whatever selection the table happens to be carrying.
RELATE ONE($foreignKey_ptr->)

If (Record number($parentTable_ptr->)#No current record)
	
	Fnd_IO_DisplayRecord($parentTable_ptr)  // Opens the parent in a new window (new process)
	RELATE ONE($foreignKey_ptr->)  // Reload the display field, which the above unloaded
	
End if 
