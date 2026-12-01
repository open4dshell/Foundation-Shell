//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_ListToRecord (list name)

// Saves the list as a 4D list and as a record.

// Access: Private

// Parameters: 
//   $listName_t : Text : The name of the list to save

// Returns: Nothing

// Created by Dave Batton on Oct 11, 2003
// Modified by Dave Batton on Jun 16, 2004
//   Localized the error message.
// Modified by Walt Nelson (2/19/10) fixed when component is compiled and host is intrepreted
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-02 - Host hands the list reference back through Fnd_List_SetLoadedList
// ----------------------------------------------------

#DECLARE($listName_t : Text)

var $formula_t : Text
var $listRef_i : Integer
var $list_blob : Blob
var $dataclass_o; $selection_o; $entity_o : Object

Fnd_List_Init

$dataclass_o:=Fnd_List_Dataclass
If ($dataclass_o#Null)  // Otherwise the host has no table to save into, and Fnd_List_Init has said so.
	Fnd.List.loadedListRef:=0
	$formula_t:="Fnd_List_SetLoadedList("+Command name(383)+"(\""+$listName_t+"\"))"  // 383 = Load list
	EXECUTE METHOD("Fnd_Host_ExecuteFormula"; *; $formula_t)
	$listRef_i:=Fnd.List.loadedListRef
	
	If (Is a list($listRef_i))
		LIST TO BLOB($listRef_i; $list_blob)
		If (OK#1)
			Fnd_Gen_BugAlert(Current method name; "Unable to convert the (\""+$listName_t+"\") list to a blob.")
		End if 
		
		// Find any existing record with this list name.
		$selection_o:=$dataclass_o.query("List_Name = :1"; $listName_t)
		Case of 
			: ($selection_o.length=0)  // There is no record to modify, so create a new one.
				$entity_o:=$dataclass_o.new()
				$entity_o.ID:=Sequence number(Table($dataclass_o.getInfo().tableNumber)->)
			: ($selection_o.length>1)  // There are too many records for this list. This should never happen.
				Fnd_Gen_BugAlert(Current method name; "The data file contains "+String($selection_o.length)+" records for the list named \""+$listName_t+"\".")
			Else 
				$entity_o:=$selection_o.first()
		End case 
		
		If ($entity_o#Null)
			$entity_o.List_Name:=$listName_t  // Even for an existing record, in case the capitalisation changed.
			$entity_o.List_Blob:=$list_blob
			If (Not(Fnd_List_SaveEntity($entity_o; 15)))  // Wait up to 15 seconds for the record to be available.
				Fnd_Dlg_SetIcon(Fnd_Dlg_WarnIcon)
				Fnd_Dlg_Alert(Fnd_Gen_GetString("Fnd_List"; "UnableToSaveRecord"; $listName_t))
			End if 
		End if 
	Else 
		Fnd_Gen_BugAlert(Current method name; "An invalid list name (\""+$listName_t+"\") was specified.")
	End if 
End if 
