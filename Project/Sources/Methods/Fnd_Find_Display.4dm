//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Find_Display

// Displays a Find dialog and performs the query.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by David Robbins many years ago.
// Modified by Dave Batton on Jun 25, 2003.
// Modified by Dave Batton on Jan 24, 2004
//   Now uses Fnd_VS_TableName if the VS component is available.
//   No longer does anything (including cause errors) if the pointer is nil.
// Modified by Dave Batton on May 30, 2004
//   Changed the Fnd_Loc_GetString calls to Fnd_Gen_GetString calls.
// Modified by Dave Batton on Nov 6, 2004
//   Now saves and retrieves information from preferences if possible.
// Modified by Dave Batton on Jan 15, 2005
//   Moved the window setting commands into the Fnd_Init method so they
//      can be overridden by the developer before calling this command.
// Modified by Dave Batton on May 13, 2005
//   Moved a few lines of code aorund to fix a problem with resetting the previously used field name.
// Modified by Dave Batton on Jun 22, 2005
//   Moved the initialization of Fnd_Find_SearchString_t into the Find dialog's On Load phase.
//Modified by Mike Erickson on Oct 4 2005
//   Added a hook for ASG's QueryPack component.
// Modified by Dave Batton on Mar 3, 2006
//   Added support for the Fnd_Out component.
// Modified by Dave Batton on May 14, 2006
//   Set manipulation is now done for the "Search Selection" option. It isn't needed for Foundation's
//   search routines, but I realized it should be done for custom searches, since the other set
//   manipulations are being done for custom searches.
// Modified by: Walt Nelson (2/23/10) - to use preserve automatic relations status
// 2021-05-04 WBS - Remove Fnd_Gen_ComponentAvailable call before Fnd_VS

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $width_i; $height_i; $radioButton_i; $index_i : Integer
var $form_o : Object
var $table_ptr : Pointer
C_BOOLEAN($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)

Fnd_Find_Init

If (Fnd.Find.Table_ptr#Null)  // A nil pointer is held as Null on an object, and Is nil pointer rejects Null  // DB040330
	$table_ptr:=Fnd.Find.Table_ptr

	If (Fnd_Out_Active)  // If we are using Fnd_Out make certain the current selection matches the entity selection
		Fnd_Out_SynchroniseSelection
	End if 

	// Add the default search fields if the developer didn't add any.
	If (Fnd.Find.Fields_c.length=0)
		Fnd_Find_AddTable($table_ptr)  // Load the collections with field pointers and names.
	End if 

	Fnd.Find.TableName_t:=Fnd_VS_TableName($table_ptr)  // WBS 2021-05-05 Remove call to Fnd_Gen_ComponentAvailable

	FORM GET PROPERTIES("Fnd_Find_Dialog"; $width_i; $height_i)  // DB050512 - Moved this.
	$width_i:=600  // The real default or minimum size.
	$width_i:=$width_i+Fnd_Find_GetExtraWidth

	$index_i:=Fnd.Find.FieldNames_c.indexOf(Fnd_Find_PrefsGet("Fnd_Find: "+Fnd.Find.TableName_t+" Search Field"))  // DB041106 - Added
	If ($index_i<0)
		$index_i:=0  // Not found: the first field, as it always was.
	End if 

	Fnd.Find.Label_t:=Fnd_Gen_GetString("Fnd_Find"; "FindDialogLabel"; Fnd.Find.TableName_t)
	// DB050115 - Moved the window setting commands from here into the Fnd_Init routine.

	Fnd_Wnd_OpenWindow($width_i; $height_i)

	// The dialog's On Load completes the pop-ups and the search value.
	//   Fields and Operators are the pop-ups' objects: values are the names, index (0-based) the choice.
	$form_o:=New object("all"; 1; "selection"; 0; "add"; 0; "omit"; 0; "editor"; 0; \
		"Label_t"; Fnd.Find.Label_t; "SearchString_t"; ""; \
		"Fields"; New object("values"; Fnd.Find.FieldNames_c; "index"; $index_i); \
		"Operators"; New object("values"; New collection; "index"; 0))
	DIALOG("Fnd_Find_Dialog"; $form_o)
	CLOSE WINDOW

	If (OK=1)
		Fnd.Find.FieldIndex_i:=$form_o.Fields.index  // What the engines and Fnd_Find_Now read.
		Fnd.Find.OperatorIndex_i:=$form_o.Operators.index
		Fnd.Find.SearchString_t:=$form_o.SearchString_t

		$radioButton_i:=$form_o.all+($form_o.selection*2)+($form_o.add*3)+($form_o.omit*4)  // 1, 2, 3 or 4
		
		If (($form_o.all#1) && (Fnd_Out_Active))  // DB060303
			EXECUTE FORMULA("Fnd_Out_SynchroniseSelection")  // We need to synchronize first for every action except for a completely new search.
		End if 
		
		Case of 
			: ($form_o.editor=1)
				If (Fnd.Find.EditorButtonMethod_t="")  // If the developer hasn't overriden the default behavior.
					GET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)
					SET AUTOMATIC RELATIONS(True; True)
					QUERY($table_ptr->)
					SET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)
				Else 
					EXECUTE FORMULA(Fnd.Find.EditorButtonMethod_t)
				End if 
				
			: (($form_o.all=1) || ($form_o.add=1))  // Search entire table or add to selection
				If ($form_o.add=1)  // Add to selection.
					CREATE SET($table_ptr->; "Fnd_Find_CurrentSelection")  // Save current selection
				End if 
				Fnd_Find_Engine("Query"; $radioButton_i)
				Fnd_Find_Now("Query")
				If ($form_o.add=1)  // Add to selection.
					CREATE SET($table_ptr->; "Fnd_Find_AddSelection")  // Save new selection
					UNION("Fnd_Find_AddSelection"; "Fnd_Find_CurrentSelection"; "Fnd_Find_AddSelection")
					USE SET("Fnd_Find_AddSelection")
					CLEAR SET("Fnd_Find_AddSelection")
					CLEAR SET("Fnd_Find_CurrentSelection")
				End if 
				
			: (($form_o.selection=1) || ($form_o.omit=1))  // Search in selection or omit from selection
				// If (Fnd_Find_OmitRadioButton_i=1)  ` Omit from selection. ` DB060514 - We now do the set manipluation with both of these radio buttons.
				CREATE SET($table_ptr->; "Fnd_Find_CurrentSelection")  // Save current selection
				// End if
				Fnd_Find_Engine("Query Selection"; $radioButton_i)
				Fnd_Find_Now("Query Selection")
				CREATE SET($table_ptr->; "Fnd_Find_FoundSelection")  // Save new selection `DB060514 - Changed the set name.
				Case of 
					: ($form_o.omit=1)  // Omit from selection.
						DIFFERENCE("Fnd_Find_CurrentSelection"; "Fnd_Find_FoundSelection"; "Fnd_Find_CurrentSelection")
					: ($form_o.selection=1)  // DB060514 - Added this to better support custom search methods.
						INTERSECTION("Fnd_Find_CurrentSelection"; "Fnd_Find_FoundSelection"; "Fnd_Find_CurrentSelection")
				End case 
				USE SET("Fnd_Find_CurrentSelection")
				CLEAR SET("Fnd_Find_FoundSelection")
				CLEAR SET("Fnd_Find_CurrentSelection")
		End case 
		
		Fnd_Gen_SelectionChanged  // Always call this after changing the selection.
		
		// Save find preferences for this table.
		Fnd_Find_PrefsPut("Fnd_Find: "+Fnd.Find.TableName_t+" Search Field"; Fnd.Find.FieldNames_c[Fnd.Find.FieldIndex_i])  // DB041106 - Added
		Fnd_Find_PrefsPut("Fnd_Find: "+Fnd.Find.TableName_t+" Search Operator"; Fnd.Find.OperatorStrs_c[Fnd.Find.OperatorIndex_i])  // DB041106 - Added
		Fnd_Find_PrefsPut("Fnd_Find: "+Fnd.Find.TableName_t+" Search Value"; Fnd.Find.SearchString_t)  // DB041106 - Added
		//Fnd_Find_PrefsPut ("Search Option";String(Fnd_Find_AllRadioButton_i+(Fnd_Find_SelectionRadioButton_i*2)+(Fnd_Find_AddRadioButton_i*3)+(Fnd_Find_OmitRadioButton_i*4)))  ` Saves radio button selection as 1, 2, 3 or 4.
	End if   // (OK=1)
	
End if 

Fnd.Find:=Null  // So the collections and the editor button get set up again next time.
