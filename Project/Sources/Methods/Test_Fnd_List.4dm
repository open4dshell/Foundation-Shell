//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_List

// Unit tests for what Fnd_List exposes without a host: the session state on
//   Storage.Fnd.List, the process and editor state on Fnd.List, the editable-lists
//   list, and the dataclass lookup. The record methods need the host's [Fnd_List]
//   table and the Fnd_Host_ methods, so they are exercised in FPS, not here.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-09
// ----------------------------------------------------

var $dataclass_o : Object
var $result_t : Text

Fnd_List_Init

//MARK:- Storage.Fnd.List
Fnd_Test_Assert(Storage.Fnd.List#Null; "Storage.Fnd.List should exist after Fnd_List_Init")
Fnd_Test_Assert(Bool(Storage.Fnd.List.Initialized); "Storage.Fnd.List.Initialized should be True")
Fnd_Test_Assert(Storage.Fnd.List.infoName="Fnd_List_LastExit"; "infoName should be Fnd_List_LastExit but is "+String(Storage.Fnd.List.infoName))

//MARK:- Fnd.List carries the editor state
Fnd_Test_Assert(Fnd.List#Null; "Fnd.List should exist")
Fnd_Test_Assert(Fnd.List.selectedListName=""; "selectedListName should start empty")
Fnd_Test_Assert(Not(Bool(Fnd.List.listItemsModified)); "listItemsModified should start False")

//MARK:- Fnd_List_AddToListEditor makes the list and appends to it
If (Is a list(Fnd.List.listOfLists))
	CLEAR LIST(Fnd.List.listOfLists; *)
	Fnd.List.listOfLists:=0
End if 
Fnd_List_AddToListEditor("Test list one")
Fnd_List_AddToListEditor("Test list two")
Fnd_Test_Assert(Is a list(Fnd.List.listOfLists); "listOfLists should be a list after the first append")
Fnd_Test_Assert(Count list items(Fnd.List.listOfLists)=2; "listOfLists should hold 2 items but holds "+String(Count list items(Fnd.List.listOfLists)))
CLEAR LIST(Fnd.List.listOfLists; *)
Fnd.List.listOfLists:=0

//MARK:- Fnd_List_Dataclass is the host's table or Null
$dataclass_o:=Fnd_List_Dataclass
If ($dataclass_o=Null)
	Fnd_Test_Assert(True; "no [Fnd_List] table here, so the record methods stay quiet")
Else 
	$result_t:=String($dataclass_o.getInfo().name)
	Fnd_Test_Assert($result_t="Fnd_List"; "the dataclass should be Fnd_List but is "+$result_t)
End if 

//MARK:- Fnd_List_Info
$result_t:=Fnd_List_Info("version")
Fnd_Test_Assert($result_t#""; "Fnd_List_Info(\"version\") should return something")

//MARK:- done
Fnd_Test_End
