var $formEventCode_i : Integer

$formEventCode_i:=Form event code

Case of 
	: ($formEventCode_i=On Double Clicked)
		Fnd_Gen_HookReviewAct("open")
		
	: ($formEventCode_i=On Selection Change)
		Fnd_Gen_HookReviewAct("show")
End case 
