// ----------------------------------------------------
// Object Method: Fnd_Rec_FieldNames_at

// Created by Dave Batton on Dec 4, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $field_ptr : Pointer

$field_ptr:=Fnd.Rec.Fields_c[Form.Fields.index]

Case of 
	: (Type($field_ptr->)=Is boolean)
		OBJECT SET VISIBLE(*; "Fnd_Rec_Value_t"; False)
		OBJECT SET VISIBLE(*; "Fnd_Rec_Values_at"; True)
		
	Else 
		OBJECT SET VISIBLE(*; "Fnd_Rec_Value_t"; True)
		OBJECT SET VISIBLE(*; "Fnd_Rec_Values_at"; False)
		GOTO OBJECT(*; "Fnd_Rec_Value_t")
End case 
