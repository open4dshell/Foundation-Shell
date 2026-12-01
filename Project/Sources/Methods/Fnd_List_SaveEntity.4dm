//%attributes = {"invisible":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_SaveEntity ($entity_o : Object {; $secondsToWait_i : Integer}) --> $saved_b : Boolean

// Saves an [Fnd_List] entity, waiting for a locked record for up to the number
//   of seconds given (30 by default) and telling the user meanwhile. The ORDA
//   successor to Fnd_List_RecordLoaded, which stays for hosts that call it.

// Access: Private

// Parameters:
//   $entity_o         : Object  : The entity to save
//   $inSecondsToWait_i : Integer : How long to wait for a lock to clear (optional, 30)

// Returns:
//   $saved_b : Boolean : True if the entity was saved

// Created by Wayne Stewart (Claude) (2026-11-09)
//     FND-35
// ----------------------------------------------------

#DECLARE($entity_o : Object; $inSecondsToWait_i : Integer)->$saved_b : Boolean

var $status_o : Object
var $secondsToWait_i; $giveUpTime_i : Integer
var $messageOpened_b : Boolean

$secondsToWait_i:=(Count parameters>1) ? $inSecondsToWait_i : 30
$giveUpTime_i:=Tickcount+($secondsToWait_i*60)

Repeat 
	$status_o:=$entity_o.save(dk auto merge)
	$saved_b:=Bool($status_o.success)
	If (Not($saved_b))
		If (($status_o.status=dk status locked) & (Tickcount<$giveUpTime_i))
			$messageOpened_b:=True
			Fnd_Dlg_Message(Fnd_Gen_GetString("Fnd_List"; "WaitingForRecord"))
			DELAY PROCESS(Current process; 10)
		Else 
			$giveUpTime_i:=0  // Not a lock, or out of time: stop trying.
		End if 
	End if 
Until ($saved_b | (Tickcount>=$giveUpTime_i))

// Only close the message if this method opened it, so a message window opened before we got here is left alone.
If ($messageOpened_b)
	Fnd_Dlg_MessageClose
End if 
