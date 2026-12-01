//%attributes = {"invisible":true,"folder":"Fnd_Rec","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Rec_AddToEntitySelection ($info_o)

// Called with CALL FORM by Fnd_IO_NotifyList, so it runs in the Fnd_Out list's process. Redraws the list for
//   the saved record, fetched by key. A record new to the list is added and its row selected.

// Access: Private

// Parameters:
//   $info_o : Object : {tableNumber; key} of the saved record, key being its primary key value

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($info_o : Object)

var $es; $local_e : Object
var $oldHandler_t : Text
var $row_i : Integer
var $added_b : Boolean

If ((Form#Null) && (Form.listData#Null) && ($info_o#Null))
	$es:=Form.listData
	
	If (($es.getDataClass().getInfo().tableNumber=$info_o.tableNumber) && ($info_o.key#Null))
		$local_e:=Null
		$oldHandler_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")
		$local_e:=$es.getDataClass().get($info_o.key)
		ON ERR CALL($oldHandler_t)
		
		If ($local_e#Null)
			$added_b:=Not($es.contains($local_e))
			If ($added_b)
				$es:=$es.copy()
				$es.add($local_e)
				Form.listData:=$es
			End if 
			
			Fnd_Out_Update
			
			// Only a record new to the list is selected; an edited one leaves the user's selection alone.
			If ($added_b)
				$row_i:=$local_e.indexOf($es)+1
				LISTBOX SELECT ROW(*; "Fnd_Out_ListBox"; $row_i; lk replace selection)
			End if 
		End if 
	End if 
End if 
