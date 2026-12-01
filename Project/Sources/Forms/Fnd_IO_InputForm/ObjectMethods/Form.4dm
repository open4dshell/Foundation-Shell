var $Text_t : Text

If (Form event code=On Load)
	OBJECT SET VISIBLE(*; "Form"; (Not(Is compiled mode) | (Shift down)))
	
Else 
	If (Form#Null)
		$Text_t:=JSON Stringify(Form; *)
	Else 
		$Text_t:="Form object not present"  //JSON Stringify(New object)
	End if 
	
	SET TEXT TO PASTEBOARD($Text_t)
	
End if 