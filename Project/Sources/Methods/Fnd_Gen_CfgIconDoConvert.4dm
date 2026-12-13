//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconDoConvert

// What the icon converter's Convert button does: writes the toolbar files of every ticked icon into the
//   host's Resources/Foundation/Toolbar (Fnd_Gen_CfgIconRun), then says in Form.status how many icons
//   were converted and how many were skipped, and checks every name again. The dialog stays open. Call
//   it from the converter's Convert button and its Return trap only.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

var $status_t : Text
var $result_o; $icon_o : Object

If (Form.icons.query("convert = :1"; True).length>0)
	For each ($icon_o; Form.icons)
		Fnd_Gen_CfgIconCheck($icon_o)  // A name still being edited is taken as it stands
	End for each 
	
	$result_o:=Fnd_Gen_CfgIconRun(Form.icons)
	
	$status_t:=String($result_o.converted)+" icon"+Choose($result_o.converted=1; ""; "s")+" converted"
	
	If ($result_o.skipped>0)
		$status_t:=$status_t+", "+String($result_o.skipped)+" skipped"
	End if 
	
	If ($result_o.failed>0)
		$status_t:=$status_t+", "+String($result_o.failed)+" failed"
	End if 
	
	Form.status:=($status_t+".")
	
	For each ($icon_o; Form.icons)
		Fnd_Gen_CfgIconCheck($icon_o)
	End for each 
	
	If ($result_o.failed>0)
		ALERT(String($result_o.failed)+" icon"+Choose($result_o.failed=1; " wrote"; "s wrote")+" no files. Check that the pictures are PNG files and that the Resources folder can be written to.")
	End if 
End if 

Fnd_Gen_CfgIconUpdate
