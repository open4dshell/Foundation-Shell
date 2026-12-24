//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_CreateNameLists

// Creates the 4D lists that Fnd_VS_UseNameLists reads: one for each of the host's tables, holding
//   the table and field names for you to edit. Asks for the language first.
// Names already in a list are kept, so run it again after adding a table or a field.
// Foundation's own tables (Fnd_...) are left out.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jun 7, 2004
// Modified by: Walt Nelson (12/08/09) cannot use LIST TO ARRAY from component
// Modified by : Vincent TOURNIER(12/9/11) to use interprocess arrays instead of local arrays
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart, 2026-12-24 - offers the languages, leaves out Foundation's tables, no longer saves the lists in the data file
// ----------------------------------------------------

var $tableNumber_i; $fieldNumber_i; $fieldCount_i; $lastTableNumber_i; $choice_i : Integer
var $languageCode_t; $listName_t : Text
ARRAY TEXT($languages_at; 3)
ARRAY TEXT($tmpFieldNames_at; 0)
ARRAY TEXT($existFieldNames_at; 0)  // Modified by : Vincent TOURNIER(9/12/11)

$languages_at{1}:="English (EN)"
$languages_at{2}:="French (FR)"
$languages_at{3}:="Another language..."

$choice_i:=Fnd_List_ChoiceList("Create virtual structure lists in which language?"; ->$languages_at)

If (OK=1)
	Case of 
		: ($choice_i=1)
			$languageCode_t:="EN"
			
		: ($choice_i=2)
			$languageCode_t:="FR"
			
		Else 
			$languageCode_t:=Uppercase(Request("Enter the two-letter language code, such as DE for German:"))
	End case 
	
	If ((OK=1) & (Length($languageCode_t)#2))
		ALERT("A language code has two letters. No lists were created.")
		OK:=0
	End if 
	
	If (OK=1)
		$lastTableNumber_i:=Fnd_Shell_CommandWrapper("Get last table number")
		
		For ($tableNumber_i; 1; $lastTableNumber_i)
			If ((Is table number valid($tableNumber_i)) && (Table name($tableNumber_i)#"Fnd_@"))
				$listName_t:="VS_Table"+String($tableNumber_i; "000")+"_"+$languageCode_t
				$fieldCount_i:=Fnd_Shell_CommandWrapper("Get last field number"; $tableNumber_i)
				
				
				EXECUTE METHOD("Fnd_Host_ListToArray"; *; $listName_t; ->$existFieldNames_at)  // LIST TO ARRAY cannot reach the host's lists from a component (12/8/9) wwn
				
				ARRAY TEXT($existFieldNames_at; $fieldCount_i+3)  // Resize it to avoid errors below.
				
				ARRAY TEXT($tmpFieldNames_at; $fieldCount_i+3)
				$tmpFieldNames_at{1}:="  ` Table Name"
				If ($existFieldNames_at{2}#"")
					$tmpFieldNames_at{2}:=$existFieldNames_at{2}
				Else 
					$tmpFieldNames_at{2}:=Table name($tableNumber_i)
				End if 
				$tmpFieldNames_at{3}:="  ` Field Names"
				
				For ($fieldNumber_i; 1; $fieldCount_i)
					Case of 
						: (Not(Is field number valid($tableNumber_i; $fieldNumber_i)))
							$tmpFieldNames_at{$fieldNumber_i+3}:=" -- Deleted Field --"
						: ($existFieldNames_at{$fieldNumber_i+3}#"")
							$tmpFieldNames_at{$fieldNumber_i+3}:=$existFieldNames_at{$fieldNumber_i+3}
						Else 
							$tmpFieldNames_at{$fieldNumber_i+3}:=Field name($tableNumber_i; $fieldNumber_i)
					End case 
				End for 
				
				// ARRAY TO LIST and LIST TO ARRAY cannot reach the host's lists from a component (12/08/09) wwn
				
				EXECUTE METHOD("Fnd_Host_ArrayToList"; *; ->$tmpFieldNames_at; $listName_t)
			End if 
		End for 
		
		ALERT("The "+$languageCode_t+" virtual structure lists have been created or updated.")
	End if 
End if 
