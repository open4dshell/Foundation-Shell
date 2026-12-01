//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_Editor_Export

// Exports a text file and saves it as a 4D list.
// Designed to be called from the Localization Editor dialog.  Don't call directly.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 16, 2003
// Modified by Dave Batton on Jan 3, 2006
//   Now exports the developer override lists (they end with the * character) if they exist.
// Modified by : Vincent Tournier (9/12/2011)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $export_t; $rootFolderPath_t; $docPath_t; $languageFolderPath_t; $directorySeparator_t : Text
var $recordDelimiter; $listName_t; $rootFolderName_t : Text
var $docRef_time : Time
var $languageNumber_i; $listElement_i; $moduleNumber_i : Integer
ARRAY TEXT($listStrings_at; 0)
var $languageCodes_c : Collection

$rootFolderName_t:="Foundation Localization"  // Also used in Fnd_Loc_Editor_Import.

$directorySeparator_t:=Folder separator
$recordDelimiter:=Char(Carriage return)+(Char(Line feed)*Num(Is Windows))

$rootFolderPath_t:=Select folder("Where do you want to save the new folder?")

If (OK=1)
	$rootFolderPath_t:=$rootFolderPath_t+$rootFolderName_t+$directorySeparator_t
	
	If (Not(Test path name($rootFolderPath_t)=Is a folder))
		CREATE FOLDER($rootFolderPath_t)
		
		$languageCodes_c:=Form.LanguageCodes_c.copy()
		$languageCodes_c.insert(0; "Lookup Codes")  // Add an element for the look up codes.
		
		For ($languageNumber_i; 0; $languageCodes_c.length-1)  // A collection, so 0-based.
			$languageFolderPath_t:=$rootFolderPath_t+$languageCodes_c[$languageNumber_i]+$directorySeparator_t
			CREATE FOLDER($languageFolderPath_t)
			
			For ($moduleNumber_i; 0; Form.Modules_c.length-1)  // A collection, so 0-based.
				$listName_t:=Form.Modules_c[$moduleNumber_i]
				If ($languageCodes_c[$languageNumber_i]#"Lookup Codes")
					$listName_t:=$listName_t+"_"+$languageCodes_c[$languageNumber_i]
				End if 
				
				// DB060103-If the developer has created an overriding list, use it instead.
				
				// BEGIN modification by : Vincent TOURNIER(9/12/11)
				Fnd_Loc_ListToArray($listName_t+"*"; ->$listStrings_at)
				If (Size of array($listStrings_at)=0)
					Fnd_Loc_ListToArray($listName_t; ->$listStrings_at)
				End if 
				// END modification by : Vincent TOURNIER(9/12/11)
				
				$docPath_t:=$languageFolderPath_t+$listName_t+".TXT"
				$docRef_time:=Create document($docPath_t; "TEXT")
				If (OK=1)
					For ($listElement_i; 1; Size of array($listStrings_at))
						$export_t:=$listStrings_at{$listElement_i}+$recordDelimiter
						SEND PACKET($docRef_time; $export_t)
					End for 
					CLOSE DOCUMENT($docRef_time)
					
				End if 
			End for 
		End for 
		
		ALERT("The localization files have been created.")
		
	Else 
		ALERT("A folder named "+$rootFolderName_t+" already exists in this location.")
	End if 
End if 
