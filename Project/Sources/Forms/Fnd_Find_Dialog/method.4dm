// ----------------------------------------------------
// Form Method: [Fnd_Find].Fnd_Find_Dialog

// Created by Dave Batton on Jul 14, 2003
// Modified by Dave Batton on May 30, 2004
//   Changed some Fnd_Loc calls to Fnd_Gen calls so the Localization
//   component is now optional.
// Modified by Dave Batton on Aug 2, 2004
//   The Fnd_Gen_ButtonText calls now moves the Cancel button directly.
// Modified by Dave Batton on Nov 6, 2004
//   Now tries to use the last operator value stored in the prefs file.
// Modified by Dave Batton on Feb 27, 2005
//   Removed the call to Fnd_Find_ResizeWindow.
//   Changed the Fnd_Gen_SizeArrayObject calls to Fnd_Find_SizeArrayObject calls.
// Modified by Dave Batton on May 13, 2005
//   Some of the MOVE OBJECT calls are no longer called when using 4D 2004.1.
// Modified by Dave Batton on Jun 22, 2005
//   Moved the initialization of the Fnd_Find_SearchString_t here.
// Modified by Dave Batton on Jul 9, 2005
//   More tweaking to get the resized objects to play well with 4D 2004.x.
// Modified by Dave Batton on Oct 4, 2005
//   More tweaking to get the resized objects to play well with 4D 2004.x.
// Modified by Dave Batton on May 17, 2006
//   Fixed the OK and Cancel buttons so they resize properly when localized.
// Modified by Dave Batton on Feb 19, 2007
//   Fixed a bug that caused the Find button to be sized incorrectly.
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $fieldType_i; $move_i; $move1_i; $move2_i; $left_i; $top_i; $right_i; $bottom_i; $element_i; $index_i : Integer
var $nil_ptr; $table_ptr : Pointer
var $width_i; $height_i; $winLeft_i; $winTop_i; $winRight_i; $winBottom_i; $buttonWidth_i; $okButtonLeft_i : Integer

Case of 
	: (Form event code=On Load)
		$move1_i:=Fnd_Find_SizeArrayObject($nil_ptr; Align left; "Fnd_Find_FieldNames_at")
		OBJECT MOVE(*; "Fnd_Find_OperatorStrs_at"; $move1_i; 0)
		
		$move2_i:=Fnd_Find_SizeArrayObject($nil_ptr; Align left; "Fnd_Find_OperatorStrs_at")
		OBJECT MOVE(*; "Fnd_Find_SearchString_t"; $move1_i+$move2_i; 0)
		
		$move_i:=$move1_i+$move2_i
		
		If ($move_i>0)
			OBJECT MOVE(*; "@RadioButton_i"; ($move_i\2); 0)
			// DB050227 - Removed the call to Fnd_Find_ResizeWindow.
			// DB050709 - Moved the code below out of this If statement.
		End if 
		
		Form.SearchString_t:=Fnd_Find_PrefsGet("Fnd_Find: "+Fnd.Find.TableName_t+" Search Value")  // DB050622

		// ### - Still need to check for different field type and separator.
		$index_i:=Form.Fields.index
		If (($index_i<0) || ($index_i>=Fnd.Find.FieldNames_c.length))
			$index_i:=0
		End if 
		Form.Fields.index:=$index_i
		If (Fnd.Find.FieldNames_c.length>0)
			Form.Fields.currentValue:=Fnd.Find.FieldNames_c[$index_i]
		End if 
		Form.FieldIndex_i:=$index_i  // The field the operators now suit.
		Fnd_Find_UpdateOperators($index_i; Form)
		$element_i:=Form.Operators.values.indexOf(Fnd_Find_PrefsGet("Fnd_Find: "+Fnd.Find.TableName_t+" Search Operator"))
		If ($element_i>=0)
			Form.Operators.index:=$element_i
			Form.Operators.currentValue:=Form.Operators.values[$element_i]
		End if 

		// Localize and resize the radio buttons on the left.
		$move1_i:=Fnd_Gen_ButtonText("Fnd_Find_AllRadioButton_i"; Fnd_Gen_GetString("Fnd_Find"; "SearchAll"); Align left)
		$move2_i:=Fnd_Gen_ButtonText("Fnd_Find_AddRadioButton_i"; Fnd_Gen_GetString("Fnd_Find"; "AddToSelection"); Align left)
		// Move the buttons on the right so they make room for the ones on the left.
		If ($move1_i>$move2_i)
			$move_i:=$move1_i
		Else 
			$move_i:=$move2_i
		End if 
		OBJECT MOVE(*; "Fnd_Find_SelectionRadioButton_i"; $move_i; 0)
		OBJECT MOVE(*; "Fnd_Find_OmitRadioButton_i"; $move_i; 0)
		// Localize and resize the radio buttons on the right.
		$move1_i:=Fnd_Gen_ButtonText("Fnd_Find_SelectionRadioButton_i"; Fnd_Gen_GetString("Fnd_Find"; "SearchSelection"); Align left)
		$move2_i:=Fnd_Gen_ButtonText("Fnd_Find_OmitRadioButton_i"; Fnd_Gen_GetString("Fnd_Find"; "OmitFromSelection"); Align left)
		// Now move all of the buttons so they're centered again.
		If ($move2_i>$move1_i)
			$move1_i:=$move2_i
		End if 
		$move_i:=($move_i+$move1_i)/2
		OBJECT MOVE(*; "Fnd_Find_AllRadioButton_i"; -$move_i; 0)
		OBJECT MOVE(*; "Fnd_Find_AddRadioButton_i"; -$move_i; 0)
		OBJECT MOVE(*; "Fnd_Find_SelectionRadioButton_i"; -$move_i; 0)
		OBJECT MOVE(*; "Fnd_Find_OmitRadioButton_i"; -$move_i; 0)
		
		// Localize the buttons at the bottom of the dialog.
		Fnd_Gen_ButtonText("Fnd_Find_OKButton_i"; Fnd_Gen_GetString("Fnd_Find"; "FindButton"); Align right; "Fnd_Find_CancelButton_i")  // DB040802
		Fnd_Gen_ButtonText("Fnd_Find_CancelButton_i"; Fnd_Gen_GetString("Fnd_Find"; "CancelButton"); Align right)
		
		// Set or hide the Query Editor button.
		If (Fnd.Find.EditorButtonLabel_t="")
			OBJECT SET VISIBLE(*; "Fnd_Find_EditorButton_i"; False)
		Else 
			Fnd_Gen_ButtonText("Fnd_Find_EditorButton_i"; Fnd.Find.EditorButtonLabel_t; Align left)
		End if 
		
		// If there are no records in the current selection, only the first option
		//   makes sense.
		$table_ptr:=Fnd.Find.Table_ptr
		If (Records in selection($table_ptr->)=0)
			OBJECT SET ENABLED(*; "Fnd_Find_SelectionRadioButton_i"; False)
			OBJECT SET ENABLED(*; "Fnd_Find_AddRadioButton_i"; False)
			OBJECT SET ENABLED(*; "Fnd_Find_OmitRadioButton_i"; False)
		End if 
		
		$fieldType_i:=Num(Fnd.Find.FieldTypes_c[$index_i])  // Custom items hold no field pointer, so the type is read from the collection.
		
		If ($fieldType_i=Is boolean)
			Form.SearchString_t:=""
			OBJECT SET VISIBLE(*; "Fnd_Find_SearchString_t"; False)  //no need to enter value for Boolean
		Else 
			OBJECT SET VISIBLE(*; "Fnd_Find_SearchString_t"; True)
			GOTO OBJECT(*; "Fnd_Find_SearchString_t")
		End if 
End case 

// This part we need to do in the On Load form event in 4D 2003, but in the On Resize event in 4D 2004.
If (((Application version<"0800") & (Form event code=On Load)) | ((Application version>="0800") & (Form event code=On Resize)))
	GET WINDOW RECT($winLeft_i; $winTop_i; $winRight_i; $winBottom_i)
	$width_i:=$winRight_i-$winLeft_i
	$height_i:=$winBottom_i-$winTop_i
	
	OBJECT GET COORDINATES(*; "Fnd_Find_SearchString_t"; $left_i; $top_i; $right_i; $bottom_i)
	$right_i:=$width_i-22
	OBJECT MOVE(*; "Fnd_Find_SearchString_t"; $left_i; $top_i; $right_i; $bottom_i; *)
	
	OBJECT GET COORDINATES(*; "Fnd_Find_Line1"; $left_i; $top_i; $right_i; $bottom_i)
	$right_i:=$width_i-20
	OBJECT MOVE(*; "Fnd_Find_Line1"; $left_i; $top_i; $right_i; $bottom_i; *)
	
	OBJECT GET COORDINATES(*; "Fnd_Find_Line2"; $left_i; $top_i; $right_i; $bottom_i)
	$right_i:=$width_i-20
	OBJECT MOVE(*; "Fnd_Find_Line2"; $left_i; $top_i; $right_i; $bottom_i; *)
	
	
	OBJECT GET COORDINATES(*; "Fnd_Find_OKButton_i"; $left_i; $top_i; $right_i; $bottom_i)  // DB060517 - Added.
	$buttonWidth_i:=$right_i-$left_i  // DB060517 - Added.
	$okButtonLeft_i:=$width_i-$buttonWidth_i-20  // DB060517 - Now uses $buttonWidth_i rather than 69.
	$right_i:=$okButtonLeft_i+$buttonWidth_i  // DB060517 - Now uses $buttonWidth_i rather than 69.
	OBJECT MOVE(*; "Fnd_Find_OKButton_i"; $okButtonLeft_i; $top_i; $right_i; $bottom_i; *)  // DB070219 - Fixed a bug. Changed $left_i to $okButtonLeft_i.
	
	OBJECT GET COORDINATES(*; "Fnd_Find_CancelButton_i"; $left_i; $top_i; $right_i; $bottom_i)  // DB060517 - Added.
	$buttonWidth_i:=$right_i-$left_i  // DB060517 - Added.
	$left_i:=$okButtonLeft_i-$buttonWidth_i-12  // DB060517 - Now uses $buttonWidth_i rather than 69.
	$right_i:=$left_i+$buttonWidth_i
	OBJECT MOVE(*; "Fnd_Find_CancelButton_i"; $left_i; $top_i; $right_i; $bottom_i; *)
End if 