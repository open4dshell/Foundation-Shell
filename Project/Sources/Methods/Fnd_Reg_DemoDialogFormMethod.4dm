//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_DemoDialogFormMethod

// We call this from a protected method because a public form can't
//   call private methods.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Aug 16, 2003
// ◊Fnd_Reg_FeatureName_t was not getting properly set
// fix by - Barclay Barry on Nov 18, 2009
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $secondsLeft_i; $daysLeft_i; $left_i; $top_i; $right_i; $bottom_i; $ignore_i; $regState_i : Integer
var $hostFeatureName_ptr; $hostMessage1_ptr; $hostMessage2_ptr; $hostCountDown_ptr; $hostOKButton_ptr; $hostRegisterButton_ptr; $hostBuyNowButton_ptr : Pointer

$hostFeatureName_ptr:=Fnd.Reg.HostFeatureName_ptr
$hostMessage1_ptr:=Fnd.Reg.HostMessage1_ptr
$hostMessage2_ptr:=Fnd.Reg.HostMessage2_ptr
$hostCountDown_ptr:=Fnd.Reg.HostCountDown_ptr
$hostOKButton_ptr:=Fnd.Reg.HostOKButton_ptr
$hostRegisterButton_ptr:=Fnd.Reg.HostRegisterButton_ptr
$hostBuyNowButton_ptr:=Fnd.Reg.HostBuyNowButton_ptr

Case of 
	: (Form event code=On Load)
		// This method may get called before Fnd_Shell can set the About Box.
		//If (Fnd_Gen_ComponentAvailable ("Fnd_Shell"))
		//SET ABOUT(Fnd_Gen_GetString ("Fnd_Shell";"AboutMenu")+" "+Fnd_Gen_GetDatabaseInfo ("DatabaseName");"Fnd_Menu_About")  ` Install the custom About Box.
		//End if 
		
		SET WINDOW TITLE(Fnd_Gen_GetString("Fnd_Reg"; "DemoWindowTitle"))
		
		//If (Fnd_Gen_ComponentAvailable("Fnd_Menu"))
		//EXECUTE METHOD("Fnd_Menu_DisableAll"; *)
		//End if 
		Fnd_Menu_DisableAll
		
		//◊Fnd_Reg_FeatureName_t:=Fnd_Reg_FeatureName (String(Fnd.Reg.dialogFeatureCode))
		// new code Nov 18, 2009
		$hostFeatureName_ptr->:=Fnd_Reg_FeatureName(String(Fnd.Reg.dialogFeatureCode))
		// end new code Nov 18, 2009
		
		$hostMessage1_ptr->:=Fnd_Reg_DemoMessage(String(Fnd.Reg.dialogFeatureCode))
		If ($hostMessage1_ptr->="")
			If (String(Fnd.Reg.dialogFeatureCode)=String(Storage.Fnd.Reg.defaultFeatureCode))
				$hostMessage1_ptr->:=Fnd_Gen_GetString("Fnd_Reg"; "ApplicationDemoMessage"; String(Fnd_Reg_DemoDays(String(Fnd.Reg.dialogFeatureCode))))
			Else 
				$hostMessage1_ptr->:=Fnd_Gen_GetString("Fnd_Reg"; "FeatureDemoMessage"; String(Fnd_Reg_DemoDays(String(Fnd.Reg.dialogFeatureCode))))
			End if 
		End if 
		
		// Set the button texts and move the buttons if needed.
		Fnd_Gen_ButtonText($hostOKButton_ptr; Fnd_Gen_GetString("Fnd_Reg"; "DemoContinueButton"); Align right; ->Fnd_Reg_RegisterButton_i)
		OBJECT GET COORDINATES($hostOKButton_ptr->; $left_i; $ignore_i; $right_i; $ignore_i)
		OBJECT GET COORDINATES($hostCountDown_ptr->; $ignore_i; $top_i; $ignore_i; $bottom_i)
		OBJECT MOVE($hostCountDown_ptr; $left_i; $top_i; $right_i; $bottom_i; *)
		
		Fnd_Gen_ButtonText($hostRegisterButton_ptr; Fnd_Gen_GetString("Fnd_Reg"; "DemoRegisterButton"); Align right)
		
		Fnd.Reg.buyNowURL:=Fnd_Reg_BuyNowURL(String(Fnd.Reg.dialogFeatureCode))
		If (String(Fnd.Reg.buyNowURL)="")
			OBJECT SET VISIBLE($hostBuyNowButton_ptr->; False)
		Else 
			Fnd_Gen_ButtonText($hostBuyNowButton_ptr; Fnd_Gen_GetString("Fnd_Reg"; "DemoBuyNowButton"); Align left)
		End if 
		
		// Start a timer to count down for the delay.
		SET TIMER(5)
		$hostCountDown_ptr->:=""
		
		$daysLeft_i:=Fnd_Reg_GetDemoDaysRemaining(String(Fnd.Reg.dialogFeatureCode))
		$regState_i:=Fnd_Reg_RegistrationState(String(Fnd.Reg.dialogFeatureCode))
		
		Case of 
			: ($regState_i=Fnd_Reg_PreDemo)
				$hostMessage2_ptr->:=""
			: ($daysLeft_i=1)
				$hostMessage2_ptr->:=Fnd_Gen_GetString("Fnd_Reg"; "DemoExpiresTomorrow")
			: ($regState_i=Fnd_Reg_Expired)
				$hostMessage2_ptr->:=Fnd_Gen_GetString("Fnd_Reg"; "DemoHasExpired")
			Else 
				$hostMessage2_ptr->:=Fnd_Gen_GetString("Fnd_Reg"; "DemoExpiresInDays"; String($daysLeft_i))
		End case 
		
		Case of 
			: ($regState_i=Fnd_Reg_PreDemo)
				Fnd.Reg.finishTime:=Tickcount  // No delay.
			: (($daysLeft_i<=0) | ($regState_i=Fnd_Reg_Expired))
				OBJECT SET RGB COLORS($hostMessage2_ptr->; 0x00FF0000; 0x00FFFFFF)  // was _O_OBJECT SET COLOR, Red on White
				Fnd.Reg.finishTime:=Tickcount+(8*60)  // 8 second delay.
				OBJECT SET TITLE($hostOKButton_ptr->; "")
				OBJECT SET ENABLED($hostOKButton_ptr->; False)
			: ($daysLeft_i<=7)
				OBJECT SET RGB COLORS($hostMessage2_ptr->; 0x00FF0000; 0x00FFFFFF)  // was _O_OBJECT SET COLOR, Red on White
				Fnd.Reg.finishTime:=Tickcount+(5*60)  // 5 second delay.
				OBJECT SET TITLE($hostOKButton_ptr->; "")
				OBJECT SET ENABLED($hostOKButton_ptr->; False)
			Else 
				Fnd.Reg.finishTime:=Tickcount  // No delay.
		End case 
		
		
	: (Form event code=On Timer)
		$secondsLeft_i:=(Num(Fnd.Reg.finishTime)-Tickcount)/60
		Case of 
			: ($secondsLeft_i<=0)
				OBJECT SET VISIBLE($hostCountDown_ptr->; False)
				OBJECT SET TITLE($hostOKButton_ptr->; Fnd_Gen_GetString("Fnd_Reg"; "DemoContinueButton"))
				OBJECT SET ENABLED($hostOKButton_ptr->; True)
				SET TIMER(0)
			: ($secondsLeft_i<=7)
				$hostCountDown_ptr->:=String($secondsLeft_i)
		End case 
End case 

Fnd_Gen_FormMethod
