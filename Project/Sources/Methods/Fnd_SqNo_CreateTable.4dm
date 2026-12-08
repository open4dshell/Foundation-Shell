//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_CreateTable

// Creates the [Fnd_SqNo] table in the host when it does not exist yet, and waits
//   until it can be used. Does nothing when Foundation runs on its own rather than
//   in a host. Called from the Application process, it does the work in a new
//   process and waits for it.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Feb 27, 2009)
//  Wayne Stewart (Jun 18, 2009) Added code to delay until table is created
//   Moved table detection to same process, previously this created a new process every time
// Wayne Stewart (2017-03-24)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// Local Variables:
var $Found_b; $madeState_b : Boolean
var $table_ptr; $groupNameFld_ptr; $designerOnlyFld_ptr : Pointer
var $CurrentTableNumber_i; $Delay_i; $ProcessNumber_i; $lastTableNumber_i : Integer
var $SQLCommandText_t; $oldHandler_t : Text
ARRAY POINTER($FieldsToIndex_aptr; 0)

$lastTableNumber_i:=Fnd_Shell_CommandWrapper("Get last table number")


$Found_b:=False
$Delay_i:=180

For ($CurrentTableNumber_i; 1; $lastTableNumber_i)
	If (Is table number valid($CurrentTableNumber_i))
		If (Table name($CurrentTableNumber_i)="Fnd_SqNo")
			$Found_b:=True
			$CurrentTableNumber_i:=$lastTableNumber_i+1
		End if 
	End if 
End for 

// Only a host gets the table: Foundation running on its own (the tests, the build) must not alter its own structure.
If ($Found_b | Not(Fnd_Gen_RunningInHost))
Else 
	If (Current process=Process number("Application Process"))
		Fnd_Gen_WaitToContinue(True)
		$ProcessNumber_i:=New process(Current method name; 0; "Create Sequence Number Table")
		While (Fnd_Gen_WaitToContinue)
		End while 
	Else 
		
		If (Not($Found_b))
			$SQLCommandText_t:="CREATE TABLE Fnd_SqNo ("
			$SQLCommandText_t:=$SQLCommandText_t+"ID INT32 PRIMARY KEY, "
			$SQLCommandText_t:=$SQLCommandText_t+"Group_Name VARCHAR(80), "
			$SQLCommandText_t:=$SQLCommandText_t+"Next_Number INT32, "
			$SQLCommandText_t:=$SQLCommandText_t+"Recycle_Bin BLOB, "
			$SQLCommandText_t:=$SQLCommandText_t+"Designer_Only BOOLEAN"
			$SQLCommandText_t:=$SQLCommandText_t+")"
			
			Begin SQL
				EXECUTE IMMEDIATE :$SQLCommandText_t;
			End SQL
			
			// SQL CREATE TABLE marks the table prevent_journaling; switch it back on. A failure leaves the table in place.
			$SQLCommandText_t:="ALTER TABLE Fnd_SqNo ENABLE LOG"
			$oldHandler_t:=Method called on error
			ON ERR CALL("Fnd_Gen_SilentError")
			Begin SQL
				EXECUTE IMMEDIATE :$SQLCommandText_t;
			End SQL
			ON ERR CALL($oldHandler_t)
			
			DELAY PROCESS(Current process; $Delay_i)
			
			
			Fnd_Init  // Makes Fnd in this process; the new-process branch above has not run it.
			// Fnd.SqNo is borrowed for the three pointers below (EXECUTE FORMULA can reach a process variable, not a local),
			//   and removed again if this method made it, so Fnd_SqNo_Init still builds the full set.
			$madeState_b:=(Fnd.SqNo=Null)
			If ($madeState_b)
				Fnd.SqNo:=New object
			End if 
			EXECUTE FORMULA("Fnd.SqNo.Table_ptr:=->[Fnd_SqNo]")
			EXECUTE FORMULA("Fnd.SqNo.GroupNameFld_ptr:=->[Fnd_SqNo]Group_Name")
			EXECUTE FORMULA("Fnd.SqNo.DesignerOnlyFld_ptr:=->[Fnd_SqNo]Designer_Only")
			$table_ptr:=Fnd.SqNo.Table_ptr
			$groupNameFld_ptr:=Fnd.SqNo.GroupNameFld_ptr
			$designerOnlyFld_ptr:=Fnd.SqNo.DesignerOnlyFld_ptr
			
			ARRAY POINTER($FieldsToIndex_aptr; 1)
			$FieldsToIndex_aptr{1}:=$designerOnlyFld_ptr
			CREATE INDEX($table_ptr->; $FieldsToIndex_aptr; Cluster BTree index; "Fnd_SqNo_DesignerOnly_Cluster")
			
			ARRAY POINTER($FieldsToIndex_aptr; 1)
			$FieldsToIndex_aptr{1}:=$groupNameFld_ptr
			CREATE INDEX($table_ptr->; $FieldsToIndex_aptr; Standard BTree index; "Fnd_SqNo_GroupName_BTree")
			
			If ($madeState_b)
				Fnd.SqNo:=Null  // Fnd_SqNo_Init builds the real one.
			End if 
			
			
		End if 
		Fnd_Gen_WaitToContinue(False)
		
	End if 
End if 
