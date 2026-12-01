// ----------------------------------------------------
// Object Method: [Fnd_SqNo].Fnd_SqNo_EditGroup.Fnd_SqNo_AddNumButton_i

// Created by Dave Batton on Nov 27, 2003
// Modified by Dave Batton on Jan 15, 2005
//   Now calls Fnd_Wnd_SetPosition rather than Fnd_Dlg_SetPosition.
// Modified by Dave Batton on May 28, 2005
//   Updated to use the new Fnd_Wnd methods.
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $newNum_i; $element_i : Integer
var $newNum_str : Text
var $nextNumberFld_ptr : Pointer

$nextNumberFld_ptr:=Fnd.SqNo.NextNumberFld_ptr

Case of 
	: (Form event code=On Clicked)
		Fnd_Wnd_Position(Fnd_Wnd_CenterOnWindow)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
		$newNum_str:=Fnd_Dlg_Request(Fnd_Gen_GetString("Fnd_SqNo"; "AddNumberPrompt"))
		//$newNum_str:=Fnd_Dlg_GetRequest 
		$newNum_i:=Num($newNum_str)
		
		$element_i:=Form.Reuse.indexOf($newNum_i)  // 0-based; -1 when not in the list.
		
		Case of 
			: (OK=0)
				
			: ($newNum_str#(String($newNum_i)))
				Fnd_Wnd_Position(Fnd_Wnd_CenterOnWindow)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
				Fnd_Dlg_SetIcon(Fnd_Dlg_StopIcon)
				Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_SqNo"; "InvalidNumber"; $newNum_str))
				OK:=0
				
			: ($newNum_i<=0)
				Fnd_Wnd_Position(Fnd_Wnd_CenterOnWindow)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
				Fnd_Dlg_SetIcon(Fnd_Dlg_StopIcon)
				Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_SqNo"; "GreaterThanZero"))
				OK:=0
				
			: ($newNum_i>=$nextNumberFld_ptr->)
				Fnd_Wnd_Position(Fnd_Wnd_CenterOnWindow)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
				Fnd_Dlg_SetIcon(Fnd_Dlg_StopIcon)
				Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_SqNo"; "TooHigh"))
				OK:=0
				
			: ($element_i>=0)
				Fnd_Wnd_Position(Fnd_Wnd_CenterOnWindow)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
				Fnd_Dlg_SetIcon(Fnd_Dlg_StopIcon)
				Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_SqNo"; "AlreadyInList"; $newNum_str))
				OK:=0
		End case 
		
		If (OK=1)
			Form.Reuse.push($newNum_i)
			Form.Reuse.sort()
			Form.Reuse:=Form.Reuse  // The list box does not refresh when a collection is changed in place.
			$element_i:=Form.Reuse.indexOf($newNum_i)
			If ($element_i>=0)
				LISTBOX SELECT ROW(*; "Fnd_SqNo_DisableList"; $element_i+1; lk replace selection)  // The list box counts from 1.
				Form.ReusePos:=($element_i+1)
			End if 
		End if 
End case 
