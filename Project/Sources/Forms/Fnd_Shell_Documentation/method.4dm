var $o : Object
$o:=FORM Event

Case of 
	: ($o.code=On Load)
		WA SET PREFERENCE(*; "webAreaDocs"; WA enable Web inspector; True)
		
	: ($o.code=On Close Box)
		If (Macintosh option down)
			If (Form.foundationPresent)
				Fnd_Wnd_CloseAllWindows
			End if 
		End if 
		CANCEL
		
	: ((Form.foundationPresent) && ((Fnd_Wnd_CloseNow) | (Fnd_Gen_QuitNow)))
		CANCEL
		
End case 

