//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Loc_Editor_Import


// Imports Foundation localization lists.

// Designed to be called from the Localization Editor dialog.  Don't call directly.


// Access: Private


// Parameters: None


// Returns: Nothing


// Created by Dave Batton on Jul 16, 2003

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


var $import_t; $folderPath_t; $docPath_t; $directorySeparator_t; $languageCode_t; $listName_t; $rootFolderName_t : Text
var $docRef_time : Time
var $documentNumber_i; $listElement_i; $folderNumber_i; $languageNumber_i : Integer
var $validFolder_b : Boolean
ARRAY TEXT($tempStringsEN_at; 0)

$rootFolderName_t:="Foundation Localization"  // Also used in Fnd_Loc_Editor_Export.


$directorySeparator_t:=Folder separator
$folderPath_t:=Select folder("Select the \""+$rootFolderName_t+"\" folder...")

If (OK=1)
	FOLDER LIST($folderPath_t; $languageFolders_at)
	
	// Make sure we' have a valid localizations folder.  Each of the enclosed
	
	//   folders should have two character names, except for the one named Lookup Codes.
	
	$validFolder_b:=Size of array($languageFolders_at)>0
	For ($folderNumber_i; 1; Size of array($languageFolders_at))
		Case of 
			: ($languageFolders_at{$folderNumber_i}="Lookup Codes")
			: (Length($languageFolders_at{$folderNumber_i})=2)
			Else 
				$validFolder_b:=False
		End case 
	End for 
	
	If ($validFolder_b)
		For ($languageNumber_i; 1; Size of array($languageFolders_at))
			$languageCode_t:=$languageFolders_at{$folderNumber_i}
			
			If (OK=1)
				DOCUMENT LIST($folderPath_t+$languageFolders_at{$folderNumber_i}+$directorySeparator_t; $fileNames_at)
				
				For ($documentNumber_i; 1; Size of array($fileNames_at))
					ARRAY TEXT($tempStringsEN_at; 0)
					$docPath_t:=$folderPath_t+$languageFolders_at{$folderNumber_i}+$fileNames_at{$documentNumber_i}
					
					If (Test path name($docPath_t)=Is a document)
						$docRef_time:=Open document($docPath_t; "TEXT"; Read mode)
						
						If (OK=1)
							$listElement_i:=0
							Repeat 
								RECEIVE PACKET($docRef_time; $import_t; Char(Carriage return))
								If ((OK=1) & ($import_t#""))
									$import_t:=Replace string($import_t; Char(Line feed); "")
									$listElement_i:=$listElement_i+1
									INSERT IN ARRAY($tempStringsEN_at; $listElement_i)
									$tempStringsEN_at{$listElement_i}:=$import_t
								End if 
							Until ((OK#1) | ($import_t=""))
							CLOSE DOCUMENT($docRef_time)
						End if 
						
						$listName_t:=$fileNames_at{$documentNumber_i}
						$listName_t:=Replace string($listName_t; ".TXT"; "")
						
						Fnd_Loc_Editor_ArrayToList(->$tempStringsEN_at; $listName_t)
					End if 
				End for 
				
				ARRAY TEXT($tempStringsEN_at; 0)  // Clear our temporary array.
				
				
				ALERT("The localization files have been imported.")
			End if 
		End for 
		
	Else 
		ALERT("This is not a valid Foundation Localizations folder.")
	End if 
End if 
