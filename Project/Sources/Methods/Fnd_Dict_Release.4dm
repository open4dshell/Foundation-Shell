//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_Release (dict ID)

// Decrements the retain count of a dictionary and deletes it when the retain count reaches 0.

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID

// Returns: Nothing

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer)

var $count_i; $index_i : Integer


Fnd_Dict_LockInternalState(True)

If (Fnd_Dict_IsValid($dictionary_i))
	
	// Decrement the retain count
	If (<>Fnd_Dict_RetainCounts_ai{$dictionary_i}>0)
		<>Fnd_Dict_RetainCounts_ai{$dictionary_i}:=<>Fnd_Dict_RetainCounts_ai{$dictionary_i}-1
	End if 
	
	// If the retain count is 0, delete the dictionary
	If (<>Fnd_Dict_RetainCounts_ai{$dictionary_i}=0)
		
		// Delete the items in the dictionary
		$count_i:=Size of array(<>Fnd_Dict_Keys_at{$dictionary_i})
		If ($count_i>0)
			DELETE FROM ARRAY(<>Fnd_Dict_Keys_at{$dictionary_i}; 1; $count_i)
			DELETE FROM ARRAY(<>Fnd_Dict_Values_at{$dictionary_i}; 1; $count_i)
			DELETE FROM ARRAY(<>Fnd_Dict_DataTypes_ai{$dictionary_i}; 1; $count_i)
		End if 
		
		// Remove all deleted dictionaries at the end
		// Since the index is the reference, we can only remove at the end
		$index_i:=Size of array(<>Fnd_Dict_RetainCounts_ai)
		While ($index_i>0)
			If (<>Fnd_Dict_RetainCounts_ai{$index_i}=0)
				DELETE FROM ARRAY(<>Fnd_Dict_Names_at; $index_i)
				DELETE FROM ARRAY(<>Fnd_Dict_RetainCounts_ai; $index_i)
				DELETE FROM ARRAY(<>Fnd_Dict_Keys_at; $index_i)
				DELETE FROM ARRAY(<>Fnd_Dict_Values_at; $index_i)
				DELETE FROM ARRAY(<>Fnd_Dict_DataTypes_ai; $index_i)
				$index_i:=$index_i-1
			Else 
				$index_i:=0
			End if 
		End while 
		
	End if 
	
End if 

Fnd_Dict_LockInternalState(False)
