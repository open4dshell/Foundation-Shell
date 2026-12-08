//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_ApplyTableTitles

// Gives 4D the table titles held in Storage.Fnd.VS.tables, so the virtual
//   structure shows in the editors (the * of SET TABLE TITLES).

// Access: Private

// Parameters:
//   None

// Returns:
//   Nothing

// Created by Wayne Stewart (Claude) on 2026-11-10 - FND-35
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

ARRAY TEXT($names_at; 0)
ARRAY INTEGER($numbers_ai; 0)

If (Fnd_Shell_IsPreemptive)
	Fnd_Gen_AskCooperative(Current method name)
	
Else 
	COLLECTION TO ARRAY(Storage.Fnd.VS.tables; $names_at; "name"; $numbers_ai; "number")
	//%T-
	SET TABLE TITLES($names_at; $numbers_ai; *)
	//%T+
End if 
