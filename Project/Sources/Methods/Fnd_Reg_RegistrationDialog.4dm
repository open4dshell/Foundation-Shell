//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_RegistrationDialog ({feature code})

// Displays the registration dialog. Works even if the product has been registered.
// Sets the OK button if a valid registration number was entered.

// Access: Shared

// Parameters: 
//   $inFeatureCode_t : Text : Feature code (optional)

// Returns: Nothing

// Created by Dave Batton on Apr 27, 2005
// Should not use Fnd_Host_ExecuteFormula since the form Fnd_Reg_RegisterDialog
// in the component now - fix by - Barclay Barry on Nov 18, 2009
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text)

var $featureCode_t; $formula_t : Text
var $nil_ptr : Pointer
var $width_i; $height_i : Integer
var $form_o : Object

Fnd_Reg_Init

If (Fnd_Reg_IsActive)  // False without a [Fnd_Reg] table
	// Currently the feature code is ignored. I'll get back to this in a future version.
	If (Count parameters>=1)
		Fnd.Reg.dialogFeatureCode:=$inFeatureCode_t
		If (String(Fnd.Reg.dialogFeatureCode)="")
			Fnd.Reg.dialogFeatureCode:=String(Storage.Fnd.Reg.defaultFeatureCode)
		End if 
	Else 
		Fnd.Reg.dialogFeatureCode:=String(Storage.Fnd.Reg.defaultFeatureCode)
	End if 
	
	If (Fnd_Reg_RegistrationState(String(Fnd.Reg.dialogFeatureCode))#Fnd_Reg_Registered)  // Not shown once a valid code is entered (FND-93)
		Fnd_Gen_MenuBar
		
		If (Fnd_Wnd_Type=-1)
			Fnd_Wnd_Type(Movable form dialog box)
		End if 
		
		// old code wwn Nov 18, 2009
		//Fnd_Wnd_OpenFormWindow ($nil_ptr;"Fnd_Reg_RegisterDialog")
		//$formula_t:=Command name(40)+"(\"Fnd_Reg_RegisterDialog\")"  ` 40 = DIALOG
		//EXECUTE METHOD("Fnd_Host_ExecuteFormula";*;$formula_t)
		//
		//EXECUTE METHOD("Fnd_Host_GetIntegerValue";$ok_i;"OK")
		//◊Fnd_Reg_DoneWithDemoDialog_b:=($ok_i=1)
		
		// new code Nov 18, 2009
		FORM GET PROPERTIES("Fnd_Reg_RegisterDialog"; $width_i; $height_i)
		Fnd_Wnd_OpenWindow($width_i; $height_i)
		$form_o:=New object("Message1_t"; ""; "Label1_t"; ""; "Label2_t"; ""; "UserName_t"; ""; "UnlockCode_t"; ""; "okClicked_b"; False)
		DIALOG("Fnd_Reg_RegisterDialog"; $form_o)
		Fnd.Reg.doneWithDemoDialog:=Bool($form_o.okClicked_b)  // As the OK button variable was: set by any click on OK, even one the entry checks refused.
		// end new code Nov 18, 2009
		
		CLOSE WINDOW
	End if 
End if 
