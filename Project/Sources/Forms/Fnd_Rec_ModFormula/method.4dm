// ----------------------------------------------------
// Form Method: Fnd_Rec_ModFormula

// Created by Dave Batton on Dec 8, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $table_ptr : Pointer

Case of 
	: (Form event code=On Load)
		$table_ptr:=Fnd.Rec.Table_ptr
		Form.Label_t:=Fnd_Gen_GetString("Fnd_Rec"; "ModFormulaTitle"; String(Records in selection($table_ptr->)); Fnd.Rec.TableName_t)
		
		// Localize the OK and Cancel buttons.
		Fnd_Gen_ButtonText("Fnd_Rec_OKButton_i"; Fnd_Gen_GetString("Fnd_Rec"; "ModOKButton"); Align right; "Fnd_Rec_CancelButton_i")
		Fnd_Gen_ButtonText("Fnd_Rec_CancelButton_i"; Fnd_Gen_GetString("Fnd_Rec"; "ModCancelButton"); Align right)
End case 
