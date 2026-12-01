//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_AddToSelection (record number)

// Called from Fnd_Rec_AddToSelection

// Access: Private

// Parameters: 
//   $recordNumber_i : Longint : Record number in Fnd_Gen_CurrentTable

// Returns: Nothing

// Created by Dave Batton on Mar 2, 2006
// Wayne Stewart 2022-04-21: Rewrite for ORDA
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($recordNumber_i : Integer)

var $row_i; $tableNumber_i : Integer
var $currentTable_ptr : Pointer
var $wasReadOnly_b : Boolean
var $oldHandler_t : Text
var $es; $thisRecord_e : Object

Fnd_Out_Init

$es:=Form.listData

If (($recordNumber_i#No current record) && ($es#Null))
	$tableNumber_i:=$es.getDataClass().getInfo().tableNumber
	
	// The record number belongs to Fnd_Gen_CurrentTable (see Fnd_IO_RecordEdited);
	//   it means nothing to a list of any other table.
	If ($tableNumber_i=Table(Fnd_Gen_CurrentTable))
		$currentTable_ptr:=Table($tableNumber_i)
		$wasReadOnly_b:=Read only state($currentTable_ptr->)
		READ ONLY($currentTable_ptr->)
		
		$oldHandler_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")
		GOTO RECORD($currentTable_ptr->; $recordNumber_i)  // A deleted or out-of-range record leaves the selection empty
		ON ERR CALL($oldHandler_t)
		
		$thisRecord_e:=Create entity selection($currentTable_ptr->).first()
		
		If ($thisRecord_e#Null)
			If (Not($es.contains($thisRecord_e)))
				$es:=$es.copy()
				$es.add($thisRecord_e)
				Form.listData:=$es
			End if 
			
			Fnd_Out_Update
			
			$row_i:=$thisRecord_e.indexOf($es)+1
			
			LISTBOX SELECT ROW(*; "Fnd_Out_ListBox"; $row_i; lk replace selection)
		End if 
		
		If (Not($wasReadOnly_b))
			READ WRITE($currentTable_ptr->)
		End if 
	End if 
End if 
