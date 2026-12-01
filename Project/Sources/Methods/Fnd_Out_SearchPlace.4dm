//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SearchPlace

// Places the host's Fnd_Out_Search box in the list's toolbar band: against the
//   window's right edge, centred in the band, and never over the toolbar
//   buttons. Hides it when the window is too narrow to fit it or the list shows no
//   toolbar band. Call it from the Fnd_Out form after the toolbar is drawn and on
//   every resize.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-04
// ----------------------------------------------------

var $i; $left_i; $top_i; $right_i; $bottom_i : Integer
var $bandTop_i; $bandBottom_i; $buttonsRight_i; $boxLeft_i; $boxTop_i; $boxRight_i : Integer
var $windowLeft_i; $windowTop_i; $windowRight_i; $windowBottom_i : Integer
var $name_t : Text

If (OBJECT Get type(*; "Fnd_Out_Search")#Object type unknown) && (Fnd.out.searchFields.length>0)
	GET WINDOW RECT($windowLeft_i; $windowTop_i; $windowRight_i; $windowBottom_i; Current form window)

	// The band is whichever toolbar background Fnd_Tlbr_UpdateBackground left visible
	For each ($name_t; New collection("Fnd_Tlbr_Tlbr_MacLarge"; "Fnd_Tlbr_Tlbr_MacSmall"; "Fnd_Tlbr_Tlbr_WinLarge"; "Fnd_Tlbr_Tlbr_WinSmall"))
		If (OBJECT Get visible(*; $name_t))
			OBJECT GET COORDINATES(*; $name_t; $left_i; $bandTop_i; $right_i; $bandBottom_i)
		End if
	End for each

	// The buttons' pictures carry their labels, so the right edge of the last visible one is the toolbar's
	$i:=1
	$name_t:="Fnd_Tlbr_PictureButton1_i"
	While (OBJECT Get type(*; $name_t)#Object type unknown)
		If (OBJECT Get visible(*; $name_t))
			OBJECT GET COORDINATES(*; $name_t; $left_i; $top_i; $right_i; $bottom_i)
			If ($right_i>$buttonsRight_i)
				$buttonsRight_i:=$right_i
			End if
		End if
		$i:=$i+1
		$name_t:="Fnd_Tlbr_PictureButton"+String($i)+"_i"
	End while

	$boxRight_i:=($windowRight_i-$windowLeft_i)-10
	$boxLeft_i:=$boxRight_i-198
	If ($boxLeft_i<($buttonsRight_i+10))
		$boxLeft_i:=$buttonsRight_i+10
	End if
	$boxTop_i:=$bandTop_i+(($bandBottom_i-$bandTop_i-31)\2)

	OBJECT SET COORDINATES(*; "Fnd_Out_Search"; $boxLeft_i; $boxTop_i; $boxRight_i; $boxTop_i+31)
	OBJECT SET VISIBLE(*; "Fnd_Out_Search"; (($boxRight_i-$boxLeft_i)>=100) && ($bandBottom_i>0))
End if
