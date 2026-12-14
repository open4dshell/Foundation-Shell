//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_ChoiceList (prompt; ->text array) --> Number

// Allows the user to select an element from a list.

// Access: Shared

// Parameters:
//   $prompt_t : Text : The prompt
//   $pointerTextArray_ptr : Pointer : A pointer to a text array

// Returns:
//   $selectedElement_i : Longint : The selected element number

// Created by Dave Batton on Sep 2, 2003
// Modified by Dave Batton on Mar 4, 2004
//   Added support for the Fnd_Grid component.
// Mod by Wayne Stewart, (2019-11-11) - Remove Gid component call
// Use font details obtained from font discovery
// allowed for type-ahead
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-14 - Cancel reaches the caller as OK=0 again
// ----------------------------------------------------

#DECLARE($prompt_t : Text; $pointerTextArray_ptr : Pointer)->$selectedElement_i : Integer


var $Maxed_b : Boolean
var $adjustHeight_i; $bottom_i; $fontSize_i; $fontStyle_i; $height_i; $left_i; $newButtonWidth_i; $newLabelWidth_i; $ok_i; $right_i : Integer
var $RowHeight_i; $ScreenBottom_i; $ScreenLeft_i; $ScreenRight_i; $ScreenTop_i; $top_i; $width_i; $numRows : Integer
var $fontName_t; $formula_t : Text
var $formData_o : Object
var $sortedMethods_c : Collection
ARRAY TEXT($choices_at; 0)
ARRAY TEXT($methods_at; 0)


Fnd_List_Init

Fnd.List.Prompt:=$prompt_t

COPY ARRAY($pointerTextArray_ptr->; $choices_at)

// If they want type-ahead the list MUST be sorted
If (Fnd.List.useTypeAhead)
	If (Size of array($choices_at)=Fnd.List.Methods.length)
		COLLECTION TO ARRAY(Fnd.List.Methods; $methods_at)
		SORT ARRAY($choices_at; $methods_at; >)
		$sortedMethods_c:=New collection
		ARRAY TO COLLECTION($sortedMethods_c; $methods_at)
		Fnd.List.Methods:=$sortedMethods_c
	Else 
		SORT ARRAY($choices_at; >)
	End if 
	
End if 

// The dialog's list box shows Form.Choices; Form.Position is the row the user selects (1-based, 0 for none).
$formData_o:=New object("Choices"; New collection; "Position"; 0; "TypeAheadString"; "")
ARRAY TO COLLECTION($formData_o.Choices; $choices_at)

$fontName_t:=Storage.font.largeName
$fontSize_i:=Storage.font.largeSize
$fontStyle_i:=Storage.font.largeStyle

$newButtonWidth_i:=Fnd_Ext_TextWidth(Fnd.List.NewButtonLabel; $fontName_t; $fontSize_i; $fontStyle_i)+20  // 20 is the extra width needed for the button caps.
If ($newButtonWidth_i<69)
	$newButtonWidth_i:=69
End if 

// added this code so that the choice list would grow to accomodate the title
$newLabelWidth_i:=Fnd_Ext_TextWidth(Fnd.List.Prompt; $fontName_t; $fontSize_i; $fontStyle_i)  // Guy Algot 02/27/09
If ($newLabelWidth_i<219)
	$newLabelWidth_i:=219
End if 

FORM GET PROPERTIES("Fnd_List_ChoiceList"; $width_i; $height_i)
$width_i:=$width_i+($newButtonWidth_i-62)+($newLabelWidth_i-216)  // Guy Algot, 02/27/09

// interesting line? ` Modified by: Guy Algot (08/22/23)

If (True)  // & (False)  // start Guy's code for resizing choice list window based on contents
	
	$numRows:=8
	// can't use this calculation if its a sheet window on Mac
	If (Size of array($choices_at)>$numRows)  // should this limit be a pref?
		$Maxed_b:=False
		$left_i:=0
		$top_i:=100
		$right_i:=0
		$bottom_i:=$top_i+$height_i
		$RowHeight_i:=20  // 159/8 = 19.8  ` height of area on dialog / number of rows showing
		
		$adjustHeight_i:=(Size of array($choices_at)*$RowHeight_i)-($numRows*$RowHeight_i)
		//$adjustHeight_i:=(Size of array($choices_at)-$numRows)*$RowHeight_i
		
		
		$bottom_i:=$bottom_i+($adjustHeight_i/2)
		$top_i:=$top_i-($adjustHeight_i/2)
		
		SCREEN COORDINATES($ScreenLeft_i; $ScreenTop_i; $ScreenRight_i; $ScreenBottom_i)
		
		If ($bottom_i>$ScreenBottom_i)  // | ($adjustHeight_i>$bottom_i)
			$bottom_i:=$ScreenBottom_i-120
			$Maxed_b:=True
			//If ($vL_adjustHeight<0)
			//$vL_adjustHeight:=0
			//End if 
		Else 
			// $bottom_i:=$SC_bottom_i-20  // adjust the bottom to account for dock
		End if 
		
		If ($top_i<40)  // we have gone above the menu bar
			$top_i:=$ScreenTop_i+100
			$Maxed_b:=True
			//If ($vL_adjustHeight<0)
			//$vL_adjustHeight:=0
			//End if 
		Else 
			// $bottom_i:=$SC_bottom_i-20  // adjust the bottom to account for dock
		End if 
		
		//$bottom_i:=$bottom_i+($adjustHeight_i/3)
		//SCREEN COORDINATES($ScreenLeft_i; $ScreenTop_i; $ScreenRight_i; $ScreenBottom_i)
		
		$height_i:=$bottom_i-$top_i
		
		If ($height_i>1000)  // greater than this and the window goes above the toolbar. Need to check Fnd_Wnd_OpenWindow
			$height_i:=1000
		End if 
		
		//SET WINDOW RECT($vL_left;$vL_top;$vL_right;$vL_bottom;Frontmost window)  // 10;50;950;740 ; this size window fits 1024x768 rez
	End if 
	
	
End if   // end Guy's code

Fnd_Wnd_OpenWindow($width_i; $height_i)

Fnd_Menu_DisableAll

DIALOG("Fnd_List_ChoiceList"; $formData_o)

CLOSE WINDOW

If (OK=1)
	If (Fnd.List.newButton=1)
		OK:=2
		$selectedElement_i:=-2
	Else 
		$selectedElement_i:=Fnd.List.SelectedElement
	End if 
Else 
	$selectedElement_i:=0
End if 

// Set the value of the OK variable in the host database to match the
//   value of the OK variable in this component.
$ok_i:=OK  // Saved first: the method lookup and EXECUTE METHOD can both change OK.
If (Fnd_Shell_DoesMethodExist("Fnd_Host_ExecuteFormula")=1)
	$formula_t:="OK:="+String($ok_i)
	EXECUTE METHOD("Fnd_Host_ExecuteFormula"; *; $formula_t)
End if 
OK:=$ok_i
