// ----------------------------------------------------
// Form Method: [Fnd_Dlg].Fnd_Dlg_OSX_Dialog

// Created by Dave Batton on Jul 5, 2003
// Modified by Dave Batton on Jun 2, 2004
//   Fixed a bug that caused the Cancel button to move the wrong way
//   if the OK button was resized due to localization.
// Modified by Dave Batton on Aug 2, 2004
//   The Fnd_Gen_ButtonText calls now moves the Cancel button directly.
// Modified by Dave Batton on May 15, 2005
//   Removed some unused assignments to the $maxWidth_i variable.
//   Rewrote to use the icon picture library name rather than an icon number.
// Modified by Dave Batton on Jul 21, 2005
//   Added code to move the static text objects out of the way if the entry field is visible.
// [1] Added by: John Craig (7/2/09) Added this to check if the picture is in the host database's library.
// [2] Added by: John Craig (12/10/09) - to use external image library
// Mod by Wayne Stewart, (2021-04-05) - Add support for loading icon from Fnd_Bttn_AlternativePicturePath folder if present
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $move_i; $lines_i; $pixels_i; $winLeft_i; $winTop_i; $winRight_i; $winBottom_i; $left_i; $top_i; $right_i; $bottom_i : Integer
var $formEvent_o : Object

var $message_t; $heading_t; $details_t : Text


$formEvent_o:=FORM Event

Case of 
	: ($formEvent_o.code=On Clicked)
		Case of 
			: (($formEvent_o.objectName="Fnd_Dlg_Text1_t") | ($formEvent_o.objectName="Fnd_Dlg_Text2_t"))
				
				If (Bool(Storage.Fnd.Dlg.ClickToCopy_b))  // Off unless the host called Fnd_Dlg_SetClickToCopy(True)
					
					$heading_t:=OBJECT Get value("Fnd_Dlg_Text1_t")
					$details_t:=OBJECT Get value("Fnd_Dlg_Text2_t")
					$message_t:=$heading_t
					
					If ((Length($heading_t)>0) & (Length($details_t)>0))  // A blank line between the two, only when there are two
						$message_t+=(2*Char(13))
					End if 
					
					$message_t+=$details_t
					
					SET TEXT TO PASTEBOARD($message_t)
					
				End if 
				
			: ($formEvent_o.objectName="Fnd_Dlg_OtherButton_i")
				Form.buttonClicked_i:=2
				CANCEL
				
				
			: ($formEvent_o.objectName="Fnd_Dlg_CancelButton_i")
				Form.buttonClicked_i:=0
				CANCEL
				
				
			: ($formEvent_o.objectName="Fnd_Dlg_OKButton_i")
				Form.buttonClicked_i:=1
				ACCEPT
				
			: ($formEvent_o.objectName="Fnd_Dlg_OffscreenButton_i")
				Form.buttonClicked_i:=1
				ACCEPT
				
			: ($formEvent_o.objectName="Fnd_Dlg_OffscreenButton_i1")
				Form.buttonClicked_i:=0
				CANCEL
				
		End case 
		
		
	: ($formEvent_o.code=On Load)
		
		Fnd_Dlg_FixButtonTexts  // Set the button texts.
		
		Fnd_Gen_ButtonText("Fnd_Dlg_OKButton_i"; Form.Button1_t; Align right; "Fnd_Dlg_CancelButton_i")
		
		If (Form.Button2_t="")
			OBJECT SET VISIBLE(*; "Fnd_Dlg_CancelButton_i"; False)
		Else 
			Fnd_Gen_ButtonText("Fnd_Dlg_CancelButton_i"; Form.Button2_t; Align right)
		End if 
		
		If (Form.Button3_t="")
			OBJECT SET VISIBLE(*; "Fnd_Dlg_OtherButton_i"; False)
		Else 
			Fnd_Gen_ButtonText("Fnd_Dlg_OtherButton_i"; Form.Button3_t; Align left)
		End if 
		
		$lines_i:=Fnd_Ext_TextLines(Form.Text1_t; 372; Storage.Fnd.Dlg.FontName_t; Storage.Fnd.Dlg.FontSize_i; Storage.Fnd.Dlg.FontStyle_i)
		
		$pixels_i:=($lines_i*Storage.Fnd.Dlg.FontHeight_i)-Storage.Fnd.Dlg.FontHeight_i
		
		OBJECT MOVE(*; "Fnd_Dlg_Text2_t"; 0; $pixels_i)
		
		Case of 
			: (Form.RequestDefault_t="")  // Not a Request dialog.
				OBJECT SET VISIBLE(*; "Fnd_Dlg_RequestValue_t"; False)
			: (Form.RequestDefault_t="*")  // It's a password entry.
				Form.RequestValue_t:=""
				OBJECT SET FONT(*; "Fnd_Dlg_RequestValue_t"; "%Password")
			: (Form.RequestDefault_t="**")  // A Request dialog with no default.
				Form.RequestValue_t:=""
			Else 
				Form.RequestValue_t:=Form.RequestDefault_t
		End case 
		
		// If we are displaying the entry field we need to move the other objects
		//   so they don't block it.  - DB050721
		If (Form.RequestDefault_t#"")
			GET WINDOW RECT($winLeft_i; $winTop_i; $winRight_i; $winBottom_i)
			OBJECT GET COORDINATES(*; "Fnd_Dlg_Text1_t"; $left_i; $top_i; $right_i; $bottom_i)
			$bottom_i:=($winBottom_i-$winTop_i)-80
			OBJECT MOVE(*; "Fnd_Dlg_Text1_t"; $left_i; $top_i; $right_i; $bottom_i; *)
			OBJECT GET COORDINATES(*; "Fnd_Dlg_Text2_t"; $left_i; $top_i; $right_i; $bottom_i)
			$bottom_i:=($winBottom_i-$winTop_i)-80
			OBJECT MOVE(*; "Fnd_Dlg_Text2_t"; $left_i; $top_i; $right_i; $bottom_i; *)
		End if 
End case 
