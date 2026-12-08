//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_HandleError

// Special Error handling for the Virtual Structure component.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Feb 13, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Case of 
	: (Error=36)  // Invalid table name error.
		If (Fnd.VS.CurrentTable_t="")
			ALERT("Foundation Virtual Structure Component Error\r\r"+"One of the table names is not valid.")
		Else 
			ALERT("Foundation Virtual Structure Component Error\r\r"+"One of the field names in the ["+Fnd.VS.CurrentTable_t+"] table is not valid.")
		End if 
		Error:=0  // So we don't trigger another error message.
		
	Else 
		// If it's not our error, call the previously installed error handler (if any).
		If (Fnd.VS.OldErrorHandler_t#"")
			EXECUTE FORMULA(Fnd.VS.OldErrorHandler_t)
		End if 
End case 