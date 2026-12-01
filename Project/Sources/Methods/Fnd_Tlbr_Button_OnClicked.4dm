//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Button_OnClicked (->form button object)

// Called whenever a button is clicked.  Each button in the toolbar has the 
//  following script for their On Clicked event....
//        Fnd_Tlbr_Button_OnClicked (Self)

// Access: Shared

// Parameters: 
//   $buttonClicked_ptr : Pointer : A pointer to the clicked picture button object

// Returns: Nothing

// Created by Dave Batton on Feb 17, 2004
// Based on a routine from Mark Mitchenall's Toolbar Component.
// Modified by Dave Batton on May 10, 2005
//   Removed the unused If statement after the EXECUTE.
// Modified by Dave Batton on Nov 18, 2005
//   Added support for menu buttons.
// Modified by: Walt Nelson (3/1/10) - per Dave Nasralla toolbar fails to resolve the "Self" pointer 
//    to get the variable name for some Windows users - on occasion
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($buttonClicked_ptr : Pointer; $buttonVariableName_t : Text)

var $buttonNumber_i; $item_i; $left_i; $top_i; $right_i; $bottom_i; $ignore_i : Integer
var $buttonNumber_t; $statement_t; $items_t; $command_t : Text

// Figure out the button number from the variable name.
//RESOLVE POINTER($buttonClicked_ptr;$buttonVariableName_t;$ignore_i;$ignore_i)
$buttonVariableName_t:=$buttonVariableName_t  // Modified by: Walt Nelson (3/1/10)

$buttonNumber_t:=Replace string($buttonVariableName_t; "Fnd_Tlbr_PictureButton"; "")
$buttonNumber_t:=Replace string($buttonNumber_t; "_i"; "")
$buttonNumber_i:=Num($buttonNumber_t)

If ($buttonNumber_i>0)  // Element 0 of an array was readable; element -1 of a collection is an error.
	$statement_t:=String(Fnd.Tlbr.Methods_c[$buttonNumber_i-1])
	$statement_t:=Replace string($statement_t; "<FndButtonName>"; String(Fnd.Tlbr.Names_c[$buttonNumber_i-1]))
	$statement_t:=Replace string($statement_t; "<FndButtonLabel>"; String(Fnd.Tlbr.Labels_c[$buttonNumber_i-1]))
End if 

Case of 
	: ($buttonNumber_i<=0)
		// Nothing to do.
		
		
	: (Fnd.Tlbr.Style_t="prefs")  // DB051118
		Fnd_Tlbr_CurrentButton(String(Fnd.Tlbr.Names_c[$buttonNumber_i-1]))
		$statement_t:=Replace string($statement_t; "<FndMenuNumber>"; "")
		$statement_t:=Replace string($statement_t; "<FndMenuLabel>"; "")
		EXECUTE FORMULA($statement_t)
		
		
	: ((Fnd.Tlbr.Style_t#"prefs") & (Fnd.Tlbr.MenuItems_c[$buttonNumber_i-1].length>0))  // DB051118
		$items_t:=""
		For ($item_i; 1; Fnd.Tlbr.MenuItems_c[$buttonNumber_i-1].length)
			$items_t:=$items_t+String(Fnd.Tlbr.MenuItems_c[$buttonNumber_i-1][$item_i-1])+";"
		End for 
		
		// Mod by Wayne Stewart, 2016-11-24 - via pointer was not getting the correct position
		OBJECT GET COORDINATES(*; $buttonVariableName_t; $left_i; $top_i; $right_i; $bottom_i)
		//OBJECT GET COORDINATES($buttonClicked_ptr->;$left_i;$top_i;$right_i;$bottom_i)
		$command_t:="Fnd.Tlbr.Result_i:="+Command name(542)+"(\""+$items_t+"\";0;"+String($left_i+1)+";"+String($top_i+Fnd.Tlbr.MenuTopOffset_i)+")"  // 542=Pop up menu
		EXECUTE FORMULA($command_t)  // We can't call Pop up menu with extra parameters directly, since this won't compile in 4D 2003.x.
		
		If (Fnd.Tlbr.Result_i>0)
			$statement_t:=Replace string($statement_t; "<FndMenuNumber>"; String(Fnd.Tlbr.Result_i))
			$statement_t:=Replace string($statement_t; "<FndMenuLabel>"; String(Fnd.Tlbr.MenuItems_c[$buttonNumber_i-1][Fnd.Tlbr.Result_i-1]))
			EXECUTE FORMULA($statement_t)
		End if 
		
		
	Else 
		//Normal picture button clicked... run the installed method.
		$statement_t:=Replace string($statement_t; "<FndMenuNumber>"; "")
		$statement_t:=Replace string($statement_t; "<FndMenuLabel>"; "")
		EXECUTE FORMULA($statement_t)
End case 
