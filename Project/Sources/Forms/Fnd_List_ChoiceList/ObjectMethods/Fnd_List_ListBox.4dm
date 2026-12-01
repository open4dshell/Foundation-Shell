Case of 
	: (Form event code=On Double Clicked)
		ACCEPT
		
	: (Form event code=On Selection Change)
		OBJECT SET ENABLED(*; "Fnd_List_OKButton_i"; (Form.Position>0))
		Fnd.List.SelectedElement:=Form.Position
		
End case 


