//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Ext","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Ext_TextLines
// $lines_i:=Fnd_Ext_TextLines (Fnd_Dlg_Text1_t;372;◊Fnd_Dlg_FontName_t;◊Fnd_Dlg_FontSize_i;◊Fnd_Dlg_FontStyle_i)

// Replaces functionality of plugin Extras

// Access: Shared

// Parameters: $widthOfObject_i;◊Fnd_Dlg_FontName_t;◊Fnd_Dlg_FontSize_i;◊Fnd_Dlg_FontStyle_i

// Returns:
//   $linesOfText_i : Long Integer : number of lines of text

// Created by Walt Nelson on 10/27/10
// 120125: wwn modified to do away with 4D Chart which is deprecated in v13
// 2021-05-22 WBS : Remove call to Fnd_SVG_GetStringWidth which doesn't account for embedded carraiage returns
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

#DECLARE($theText_t : Text; $widthOfObject_i : Integer; $Fnd_Bttn_FontName_t : Text; $Fnd_Bttn_FontSize_i : Integer; $Fnd_Bttn_FontStyle_i : Integer)->$linesOfText_i : Integer

ARRAY TEXT($Temp_at; 0)

var $lengthOfText_i : Integer

If (Fnd_Shell_IsPreemptive)
	$linesOfText_i:=Fnd_Gen_AskCooperative(Current method name; New collection($theText_t; $widthOfObject_i; $Fnd_Bttn_FontName_t; $Fnd_Bttn_FontSize_i; $Fnd_Bttn_FontStyle_i))
	
Else 
	//%T-
	TEXT TO ARRAY($theText_t; $Temp_at; $widthOfObject_i; $Fnd_Bttn_FontName_t; $Fnd_Bttn_FontSize_i; $Fnd_Bttn_FontStyle_i)
	//%T+
	$linesOfText_i:=Size of array($Temp_at)
End if 

// End of code