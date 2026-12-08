//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_UseNameLists

// Uses the virtual structure 4D lists.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jun 7, 2004
// Modified by Dave Batton on Sep 16, 2004
//   Fixed a minor bug in the code.
// Cannot call LIST TO ARRAY to get info from the Host database lists wwn - (10/16/09)
// Fixed problems with deleted Tables/Fields wwn - (12/07/09) and (12/09/09)
// Modified by: Walt Nelson (2/11/10) - added * to SET TABLE TITLES & SET FIELD TITLES
// Modification : Vincent TOURNIER(12/9/11) changed local arrays to interprocess
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

var $tableCounter_i; $lastTableNumber_i; $fieldCounter_i; $lastFieldNumber_i; $fieldCount_i; $fieldNumber_i : Integer
var $listName_t : Text
var $entry_o : Object

ARRAY TEXT($hostFieldNames_at; 0)

If (Fnd_Shell_IsPreemptive)
	Fnd_Gen_AskCooperative(Current method name)  // The host's list method may not be thread-safe
	
Else 
	Fnd_VS_Init

	$lastTableNumber_i:=Fnd_Shell_CommandWrapper("Get last table number")

	For ($tableCounter_i; 1; $lastTableNumber_i)  // wwn(12/7/9) $tableCounter_i includes deleted tables
	
		If (Is table number valid($tableCounter_i))
			If (Fnd_VS_NbrValidFields($tableCounter_i)>0)  // Modification : Vincent TOURNIER(9/12/11)
				$entry_o:=Fnd_VS_TableEntry($tableCounter_i)
			
				// Try to use the localized language.
				$listName_t:="VS_Table"+String($tableCounter_i; "000")+"_"+Fnd_Gen_ComponentInfo("Fnd_Loc"; "language")
				ARRAY TEXT($hostFieldNames_at; 0)
				EXECUTE METHOD("Fnd_Host_ListToArray"; *; $listName_t; ->$hostFieldNames_at)  // LIST TO ARRAY cannot reach the host's lists from a component
			
				// If we don't have lists for the current language, try English.
				If (Size of array($hostFieldNames_at)=0)
					$listName_t:="VS_Table"+String($tableCounter_i; "000")+"_EN"
					EXECUTE METHOD("Fnd_Host_ListToArray"; *; $listName_t; ->$hostFieldNames_at)
				End if 
			
				If ((Size of array($hostFieldNames_at)>0) & ($entry_o#Null))
					$fieldCount_i:=Fnd_Shell_CommandWrapper("Get last field number"; $tableCounter_i)
					ARRAY TEXT($hostFieldNames_at; $fieldCount_i+3)  // Resize it to avoid runtime errors.
				
					Use (Storage.Fnd.VS)
						If ($hostFieldNames_at{2}#"")
							$entry_o.name:=$hostFieldNames_at{2}
						Else 
							$entry_o.name:=Table name($tableCounter_i)
						End if 
					
						// The list holds one line per field number, deleted ones included; the entry holds only the valid fields, in order.
						$fieldNumber_i:=0
						$lastFieldNumber_i:=Fnd_Shell_CommandWrapper("Get last field number"; $tableCounter_i)
						For ($fieldCounter_i; 1; $lastFieldNumber_i)
							If ($hostFieldNames_at{$fieldCounter_i+3}#" -- Deleted Field --")  // wwn(12/9/9) Deleted fields are marked and must be skipped
								$fieldNumber_i:=$fieldNumber_i+1
								If ($fieldNumber_i<=$entry_o.fields.length)
									If ($hostFieldNames_at{$fieldCounter_i+3}#"")
										$entry_o.fields[$fieldNumber_i-1].name:=$hostFieldNames_at{$fieldCounter_i+3}
									Else 
										$entry_o.fields[$fieldNumber_i-1].name:=Field name($tableCounter_i; $fieldCounter_i)
									End if 
								End if 
							End if 
						End for 
					End use 
				
					Fnd_VS_ApplyFieldTitles($tableCounter_i)
				End if 
			End if 
		End if 
	End for 

	Fnd_VS_ApplyTableTitles
End if 
