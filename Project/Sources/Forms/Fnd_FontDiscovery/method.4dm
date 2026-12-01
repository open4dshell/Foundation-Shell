// ----------------------------------------------------
// Form Method: Fnd_FontDiscovery

// This method discovers the names and sizes etc of the automatic fonts

// Access: Private

// Created by Wayne Stewart (2021-04-14)
// ----------------------------------------------------



var $Bottom_i; $Left_i; $Right_i; $Top_i : Integer

If (Form event code=On Load)
	
	Use (Storage)
		Storage.font:=New shared object
	End use 
	
	Use (Storage.font)
		Storage.font.largeName:=OBJECT Get font(*; "Fnd_Dlg_Text1_t")
		Storage.font.largeSize:=OBJECT Get font size(*; "Fnd_Dlg_Text1_t")
		Storage.font.largeStyle:=OBJECT Get font style(*; "Fnd_Dlg_Text1_t")
		OBJECT GET COORDINATES(*; "Fnd_Dlg_Text1_t"; $Left_i; $Top_i; $Right_i; $Bottom_i)
		Storage.font.largeHeight:=$Bottom_i-$Top_i
		
		Storage.font.smallName:=OBJECT Get font(*; "Fnd_Dlg_Text2_t")
		Storage.font.smallSize:=OBJECT Get font size(*; "Fnd_Dlg_Text2_t")
		Storage.font.smallStyle:=OBJECT Get font style(*; "Fnd_Dlg_Text2_t")
		OBJECT GET COORDINATES(*; "Fnd_Dlg_Text2_t"; $Left_i; $Top_i; $Right_i; $Bottom_i)
		Storage.font.smallHeight:=$Bottom_i-$Top_i
		
		Storage.font.listHeader:=11
		Storage.font.listItem:=12
		Storage.font.listRowHeight:=20
		
	End use 
	
	
	CANCEL
	
End if 