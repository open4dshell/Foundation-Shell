//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_CreateTable

// Method Type:    Private

// Access: Shared

// Parameters:    None Used


// Returns:    Nothing

// Created by Wayne Stewart (Feb 27, 2009)
//  Wayne Stewart (Jun 18, 2009) Added code to delay until table is created
//   Moved table detection to same process, previously this created a new process every time
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// Local Variables:
var $Found_b : Boolean
var $CurrentTableNumber_i; $Delay_i; $ProcessNumber_i; $lastTableNumber_i : Integer
var $SQLCommandText_t; $oldHandler_t : Text
var $table_ptr; $ownerFld_ptr; $nameFld_ptr : Pointer
ARRAY POINTER($FieldsToIndex_aptr; 0)


$Found_b:=False
$Delay_i:=180
$lastTableNumber_i:=Fnd_Shell_CommandWrapper("Get last table number")
For ($CurrentTableNumber_i; 1; $lastTableNumber_i)
	If (Is table number valid($CurrentTableNumber_i))
		If (Table name($CurrentTableNumber_i)="Fnd_Pref")
			$Found_b:=True
			$CurrentTableNumber_i:=$lastTableNumber_i+1
		End if 
	End if 
End for 

If ($Found_b)
Else 
	If (Current process=Process number("Application Process"))  //  Always do this in a new process
		Fnd_Gen_WaitToContinue(True)
		$ProcessNumber_i:=New process(Current method name; Fnd_Gen_DefaultStackSize; "Create Preferences Table")
		While (Fnd_Gen_WaitToContinue)
		End while 
	Else 
		If (Not($Found_b))
			$SQLCommandText_t:="CREATE TABLE Fnd_Pref ("
			$SQLCommandText_t:=$SQLCommandText_t+"ID INT32 PRIMARY KEY, "
			$SQLCommandText_t:=$SQLCommandText_t+"Owner VARCHAR(80), "
			$SQLCommandText_t:=$SQLCommandText_t+"Name VARCHAR(80), "
			$SQLCommandText_t:=$SQLCommandText_t+"Type INT16, "
			$SQLCommandText_t:=$SQLCommandText_t+"Value VARCHAR"
			$SQLCommandText_t:=$SQLCommandText_t+")"
			
			Begin SQL
				EXECUTE IMMEDIATE :$SQLCommandText_t;
			End SQL
			
			// SQL CREATE TABLE marks the table prevent_journaling; switch it back on. A failure leaves the table in place.
			$SQLCommandText_t:="ALTER TABLE Fnd_Pref ENABLE LOG"
			$oldHandler_t:=Method called on error
			ON ERR CALL("Fnd_Gen_SilentError")
			Begin SQL
				EXECUTE IMMEDIATE :$SQLCommandText_t;
			End SQL
			ON ERR CALL($oldHandler_t)
			DELAY PROCESS(Current process; $Delay_i)
			
			// Was three EXECUTE FORMULA lines assigning to interprocess pointers.
			//   EXECUTE FORMULA cannot see a local, which is why they had to be
			//   interprocess at all; Fnd_Gen_VerifyStructureItem returns the
			//   pointer instead, so these are locals and nothing outside this
			//   method needs to know the table exists.
			$table_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_Pref"; "[Fnd_Pref]")
			$ownerFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_Pref"; "[Fnd_Pref]Owner")
			$nameFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_Pref"; "[Fnd_Pref]Name")
			
			// The indexes stay as CREATE INDEX rather than becoming SQL. There
			//   was a reason; it is not written down, so it is not undone here.
			ARRAY POINTER($FieldsToIndex_aptr; 1)
			$FieldsToIndex_aptr{1}:=$ownerFld_ptr
			CREATE INDEX($table_ptr->; $FieldsToIndex_aptr; Cluster BTree index; "Fnd_Pref_Owner_Cluster")
			
			ARRAY POINTER($FieldsToIndex_aptr; 1)
			$FieldsToIndex_aptr{1}:=$nameFld_ptr
			CREATE INDEX($table_ptr->; $FieldsToIndex_aptr; Standard BTree index; "Fnd_Pref_Name_BTree")
			
			ARRAY POINTER($FieldsToIndex_aptr; 2)
			$FieldsToIndex_aptr{1}:=$ownerFld_ptr
			$FieldsToIndex_aptr{2}:=$nameFld_ptr
			CREATE INDEX($table_ptr->; $FieldsToIndex_aptr; Standard BTree index; "Fnd_Pref_OwnerName_Btree")
			
		End if 
		Fnd_Gen_WaitToContinue(False)
	End if 
End if 
