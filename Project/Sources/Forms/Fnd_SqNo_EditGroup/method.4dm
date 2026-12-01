// ----------------------------------------------------
// Form Method: [Fnd_SqNo].Fnd_SqNo_EditGroup

// Created by Dave Batton on Nov 27, 2003
// Modified by Dave Batton on Aug 2, 2004
//   The Fnd_Gen_ButtonText calls now moves the Cancel button directly.
// Modified by Dave Batton on Feb 28, 2006
//   Changed the call to Fnd_VS_TableName to Fnd_SqNo_TableName.
//   Changed the Fnd_Gen_GetString calls to Fnd_Gen_GetString and wrapped
//      the Fnd_Loc_FixButtonWidths call in an EXECUTE so the Localization
//      component isn't required.
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $groupName_t : Text
var $tableNumber_i : Integer
var $table_ptr; $groupNameFld_ptr; $nextNumberFld_ptr; $recycleBinFld_ptr; $designerOnlyFld_ptr : Pointer
var $reuse_c : Collection

$table_ptr:=Fnd.SqNo.Table_ptr
$groupNameFld_ptr:=Fnd.SqNo.GroupNameFld_ptr
$nextNumberFld_ptr:=Fnd.SqNo.NextNumberFld_ptr
$recycleBinFld_ptr:=Fnd.SqNo.RecycleBinFld_ptr
$designerOnlyFld_ptr:=Fnd.SqNo.DesignerOnlyFld_ptr

Case of 
	: (Form event code=On Load)
		Form.Label2_t:=Fnd_Gen_GetString("Fnd_SqNo"; "GroupNameLabel")
		Form.Label3_t:=Fnd_Gen_GetString("Fnd_SqNo"; "NextNumberLabel")
		Form.Label4_t:=Fnd_Gen_GetString("Fnd_SqNo"; "ReuseLabel")
		
		Fnd_Gen_ButtonText("Fnd_SqNo_AutoFixButton_i"; Fnd_Gen_GetString("Fnd_SqNo"; "AutoFixButton"); Align left)
		Fnd_Gen_ButtonText("Fnd_SqNo_AddNumButton_i"; Fnd_Gen_GetString("Fnd_SqNo"; "AddNumButton"); Align left)
		Fnd_Gen_ButtonText("Fnd_SqNo_DeleteNumButton_i"; Fnd_Gen_GetString("Fnd_SqNo"; "DeleteNumButton"); Align left)
		
		// Make all of the buttons the same size again. 
		If (Fnd_Gen_ComponentAvailable("Fnd_Loc"))  // DB060228
			EXECUTE METHOD("Fnd_Loc_FixButtonWidths"; *; OBJECT Get pointer(Object named; "Fnd_SqNo_AutoFixButton_i"); OBJECT Get pointer(Object named; "Fnd_SqNo_AddNumButton_i"); OBJECT Get pointer(Object named; "Fnd_SqNo_DeleteNumButton_i"))
		End if 
		
		OBJECT SET TITLE(*; "Fnd_SqNo_DesignerOnlyCheckbox_"; Fnd_Gen_GetString("Fnd_SqNo"; "DesignerOnlyCheckbox"))  // Fnd_Gen_ButtonText only ever set the title here: it moved an object named after the old variable, which does not exist.
		
		Fnd_Gen_ButtonText("Fnd_SqNo_OKButton_i"; Fnd_Gen_GetString("Fnd_SqNo"; "OKButton"); Align right; "Fnd_SqNo_CancelButton_i")
		Fnd_Gen_ButtonText("Fnd_SqNo_CancelButton_i"; Fnd_Gen_GetString("Fnd_SqNo"; "CancelButton"); Align right)
		
		// Set the group name variable. If the group name starts with "*Table" then we 
		//   need to replace the actual name with the name of the table.
		$groupName_t:=$groupNameFld_ptr->
		If ($groupName_t="*Table #@")
			$tableNumber_i:=Num(Substring($groupName_t; (Position("#"; $groupName_t)+1)))
			$groupName_t:=Fnd_Gen_GetString("Fnd_SqNo"; "IDFieldGroupName"; Fnd_SqNo_TableName(Table($tableNumber_i)))
		End if 
		Form.GroupName_t:=$groupName_t
		
		// Disable nearly everything if it's a table group, or just some stuff if
		//   the current user isn't a member of the design team.
		// ### 3.7.2 Modification - More stuff disabled for table numbers.
		Case of 
			: ($groupNameFld_ptr->="*Table #@")
				OBJECT SET ENABLED(*; "Fnd_SqNo_AddNumButton_i"; False)
				OBJECT SET ENTERABLE(*; "Fnd_SqNo_Disable@"; False)
				OBJECT SET RGB COLORS(*; "Fnd_SqNo_Disable@"; Foreground color; Background color)
			: (Not(Fnd_SqNo_IsInDesignGroup))
				OBJECT SET ENTERABLE(*; "Fnd_SqNo_DisableField"; False)
				OBJECT SET RGB COLORS(*; "Fnd_SqNo_DisableField"; Foreground color; Background color)
		End case 
		
		// If it's not a table group, disable the Auto Fix button.
		If ($groupNameFld_ptr->#"*Table #@")
			OBJECT SET VISIBLE(*; "Fnd_SqNo_AutoFixButton_i"; False)
		End if 
		
		Form.NextNumber_i:=$nextNumberFld_ptr->
		
		// Load the list of numbers to reuse.
		ARRAY LONGINT($reuse_ai; 0)
		BLOB TO VARIABLE($recycleBinFld_ptr->; $reuse_ai)
		SORT ARRAY($reuse_ai; >)  // We don't bother to sort the array until we need something. That's now.
		$reuse_c:=New collection
		ARRAY TO COLLECTION($reuse_c; $reuse_ai)
		Form.Reuse:=$reuse_c  // Nothing is selected yet: Form.ReusePos stays 0.
		
		Form.DesignerOnly_i:=Num($designerOnlyFld_ptr->)
		If (Not(Fnd_SqNo_IsInDesignGroup))
			OBJECT SET VISIBLE(*; "Fnd_SqNo_DesignerOnlyCheckbox_"; False)
		End if 
End case 


If ((Form.Reuse.length>0) && (Form.ReusePos>0))
	OBJECT SET ENABLED(*; "Fnd_SqNo_DeleteNumButton_i"; True)
Else 
	OBJECT SET ENABLED(*; "Fnd_SqNo_DeleteNumButton_i"; False)
End if 