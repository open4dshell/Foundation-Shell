//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_CreateTable --> Object

// Creates the [Fnd_Reg] table the Registration component needs, in an
//   interpreted host. Fnd_Reg_Init offers to call it; a developer can also call
//   it directly. If the table already exists, nothing is changed.

// The table it creates:
//   ID               Longint, primary key
//   Feature_Code     Alpha 80 (Fnd_Reg_Init indexes it)
//   Demo_Days        Integer
//   Demo_Start_Date  Date
//   Unlock_Code      Alpha 40
//   User_Name        Alpha 80
//   License_Info     Alpha 80
//   Checksum         Alpha 40

// In a compiled host, or on a remote client, it changes nothing and returns
//   success False with a message. After it creates the table, restart the host
//   before using Fnd_Reg.

// Access: Shared

// Parameters: None

// Returns:
//   $result_o : Object : { success : Boolean ; created : Boolean ; restartRequired : Boolean ; message : Text }

// Created by Wayne Stewart (Claude) on 2026-10-27
// ----------------------------------------------------

#DECLARE()->$result_o : Object

var $sql_t; $oldHandler_t : Text
var $journalFailed_b : Boolean

$result_o:=New object("success"; False; "created"; False; "restartRequired"; False; "message"; "")

Case of
	: (Is compiled mode(*))
		$result_o.message:="Fnd_Reg_CreateTable needs an interpreted host. Nothing was changed."

	: (Application type=4D Remote mode)
		$result_o.message:="Run Fnd_Reg_CreateTable on the interpreted server or a local host. Nothing was changed."

	: (Fnd_Reg_TableExists)
		$result_o.success:=True
		$result_o.message:="The [Fnd_Reg] table already exists. Nothing was changed."

	Else
		// SQL TIMESTAMP makes a 4D Date field; VARCHAR(n) makes an Alpha field.
		$sql_t:="CREATE TABLE Fnd_Reg (ID INT32 PRIMARY KEY, Feature_Code VARCHAR(80), Demo_Days INT16, Demo_Start_Date TIMESTAMP, Unlock_Code VARCHAR(40), User_Name VARCHAR(80), License_Info VARCHAR(80), Checksum VARCHAR(40))"

		$oldHandler_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")
		Begin SQL
			EXECUTE IMMEDIATE :$sql_t;
		End SQL
		ON ERR CALL($oldHandler_t)

		// The silent handler hides the error, so the table itself is the evidence.
		$result_o.created:=Fnd_Reg_TableExists
		$result_o.success:=$result_o.created
		$result_o.restartRequired:=$result_o.created

		If ($result_o.created)
			// SQL CREATE TABLE marks the table prevent_journaling; switch it back on so the host's journal records it.
			//   A failure here leaves the table in place, so it only changes the message.
			$sql_t:="ALTER TABLE Fnd_Reg ENABLE LOG"
			$oldHandler_t:=Method called on error
			ON ERR CALL("Fnd_Gen_SilentError")
			Begin SQL
				EXECUTE IMMEDIATE :$sql_t;
			End SQL
			$journalFailed_b:=(Last errors#Null)
			ON ERR CALL($oldHandler_t)
			
			$result_o.message:="The [Fnd_Reg] table was created. Restart the database before using Fnd_Reg."
			If ($journalFailed_b)
				$result_o.message:=($result_o.message+" Journaling could not be enabled for it.")
			End if 
		Else
			$result_o.message:="The [Fnd_Reg] table could not be created. Check that the structure can be modified."
		End if

End case
