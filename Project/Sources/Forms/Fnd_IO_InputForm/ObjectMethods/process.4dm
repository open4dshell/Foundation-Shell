var $Text_t : Text

If (Form event code=On Load)
	OBJECT SET VISIBLE(*; "process"; (Not(Is compiled mode) | (Shift down)))
	
Else 
	If (Fnd#Null)
		$Text_t:=JSON Stringify(Fnd; *)
	Else 
		$Text_t:="Fnd not present"  //JSON Stringify(New object)
	End if 
	SET TEXT TO PASTEBOARD($Text_t)
	
End if 