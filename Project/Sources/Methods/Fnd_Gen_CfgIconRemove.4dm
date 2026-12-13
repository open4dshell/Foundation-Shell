//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconRemove ({all})

// Takes the selected rows out of the icon converter's list, Form.icons, or with all, every row. Call it
//   from the converter's Remove and Clear buttons only.

// Access: Private

// Parameters:
//   $all_b : Boolean : True to clear the list (optional, default False, the selected rows)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($all_b : Boolean)

var $i; $removed_i : Integer
var $keys_c : Collection
var $icon_o : Object

$removed_i:=0

If ($all_b)
	$removed_i:=Form.icons.length
	Form.icons.clear()
Else 
	If (Form.sel#Null)
		$keys_c:=New collection
		For each ($icon_o; Form.sel)
			$keys_c.push($icon_o.key)
		End for each 
		
		For ($i; (Form.icons.length-1); 0; -1)
			If ($keys_c.indexOf(Form.icons[$i].key)>=0)
				Form.icons.remove($i)
				$removed_i+=1
			End if 
		End for 
	End if 
End if 

LISTBOX SELECT ROW(*; "list_icons"; 0; lk remove from selection)
Form.status:=(String($removed_i)+" icon"+Choose($removed_i=1; ""; "s")+" removed.")
Fnd_Gen_CfgIconUpdate
