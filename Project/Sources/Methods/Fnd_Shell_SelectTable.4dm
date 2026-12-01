//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_SelectTable --> Pointer

// Displays a choice list of available tables.  Returns a pointer to the
//   selected table (if any).  Sets the OK variable to 1 if a table is selected.

// Access: Private

// Parameters: None

// Returns: 
//   $table_ptr : Pointer : A pointer to the selected table

// Created by Dave Batton on Sep 2, 2003
// Modified by Dave Batton on Jan 1, 2005
//   The list of tables is now sorted alphabetically.
// Modified by Dave Batton on May 28, 2005
//   Updated to use the new Fnd_Wnd methods.
// Modified by Guy Algot on (07/02/09)
//   Allow the choice list window to be resized.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$table_ptr : Pointer

var $element_i : Integer
var $prompt_t : Text
ARRAY POINTER($tablePtrs_aptr; 0)
ARRAY TEXT($tableNames_at; 0)

// We can assume Fnd_Shell_Init has been called by one of our protected methods. 

// If the developer didn't specify the tables in the Fnd_aa_Shell_OpenTable
//   hook, use all of the visible tables.
If (Fnd.Shell.TablePtrs.length=0)
	Fnd_VS_GetTables(->$tablePtrs_aptr; ->$tableNames_at)
	SORT ARRAY($tableNames_at; $tablePtrs_aptr; >)
Else 
	COLLECTION TO ARRAY(Fnd.Shell.TablePtrs; $tablePtrs_aptr)
	COLLECTION TO ARRAY(Fnd.Shell.TableNames; $tableNames_at)
End if 

Fnd_Wnd_Title(Fnd_Loc_GetString("Fnd_Shell"; "OpenTableWindowTitle"))
$prompt_t:=Fnd_Loc_GetString("Fnd_Shell"; "OpenTablePrompt")

Fnd_Wnd_Type(Movable dialog box)  //  Guy Algot (07/02/09) this allows the choice list window to be resized

$element_i:=Fnd_List_ChoiceList($prompt_t; ->$tableNames_at)

If ($element_i>0)  // OK isn't set since we called another component.
	$table_ptr:=$tablePtrs_aptr{$element_i}
End if 

// Clear the list.  We're done with it.
Fnd.Shell.TablePtrs:=New collection
Fnd.Shell.TableNames:=New collection

