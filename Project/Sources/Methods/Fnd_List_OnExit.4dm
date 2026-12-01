//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_OnExit

// Stores the current date and time in both the structure file (as a list) and the
//   data file (as a record).  We can compare these at startup to determine if the
//   structure file has been updated.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Oct 11, 2003
// Modified by Dave Batton on Mar 20, 2004
//   Removed the If(False) to enable this method.
// Modified by Dave Batton on Aug 20, 2004
//   Fixed a bug. Now the Text without length constant is passed when calling TEXT TO BLOB.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $date_t; $time_t; $dateTime_t; $problem_t : Text
var $dataclass_o; $selection_o; $entity_o : Object
var $blob_x : Blob

Fnd_List_Init

$dataclass_o:=Fnd_List_Dataclass
If ((Application type#4D Remote mode) & ($dataclass_o#Null))
	$problem_t:=""  // We'll stick some text in here if something goes wrong.
	$date_t:=String(Current date; ISO date)
	$date_t:=Replace string($date_t; "00:00:00"; "")
	$time_t:=String(Current time; ISO time)
	$time_t:=Replace string($time_t; "0000-00-00T"; "")
	$dateTime_t:=$date_t+$time_t

	// Update the date-time stored with the structure.
	Fnd_List_XML_SetDateTime($dateTime_t)

	// Find the date-time stamp we left in the data file.
	TEXT TO BLOB($dateTime_t; $blob_x; Mac text without length)  // DB040820; the same form Fnd_List_OnStartup reads
	$selection_o:=$dataclass_o.query("List_Name = :1"; Storage.Fnd.List.infoName)
	Case of 
		: ($selection_o.length=1)
			$entity_o:=$selection_o.first()
			$entity_o.List_Blob:=$blob_x
			If (Not(Fnd_List_SaveEntity($entity_o)))
				$problem_t:="Unable to save the Foundation List Info record."
			End if 
		: ($selection_o.length=0)
			$entity_o:=$dataclass_o.new()
			$entity_o.ID:=Sequence number(Table($dataclass_o.getInfo().tableNumber)->)
			$entity_o.List_Name:=Storage.Fnd.List.infoName
			$entity_o.List_Blob:=$blob_x
			If (Not(Fnd_List_SaveEntity($entity_o)))
				$problem_t:="Unable to create the Foundation List Info record."
			End if 
		Else 
			$problem_t:=String($selection_o.length)+" \"Last Exit\" records were found in the [Fnd_List] table."
	End case 

	If ($problem_t#"")
		Fnd_Gen_BugAlert(Current method name; $problem_t)
	End if 
End if 
