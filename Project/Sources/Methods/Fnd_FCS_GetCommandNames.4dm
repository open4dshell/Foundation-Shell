//%attributes = {"invisible":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_GetCommandNames ({$writeFile_b : Boolean}) --> Object

// Reads every command name out of the running 4D, as { number : name }.

// Pass True to also write <project root>/Development/<version key>.txt in the listing format
// the tables were originally captured in: the version key on the first line,
// then one name per line, blank where a number is unused.

// Access: Private

// Parameters:
//   $writeFile_b : Boolean : True to also write the .txt listing (optional)

// Returns:
//   $commands_o : Object : { commandNumber : name } for every number in use

// Created by Wayne Stewart (2025-06-23)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($writeFile_b : Boolean)->$commands_o : Object

var $capabilities_o; $folder_o : Object
var $name_t; $listing_t; $lineFeed_t; $path_t : Text
var $number_i; $highest_i : Integer

$highest_i:=2000  // comfortably above the highest number in any shipped version

$capabilities_o:=Fnd_FCS_VersionCapabilities
$commands_o:=New object
$lineFeed_t:=Char(Line feed)
$listing_t:=$capabilities_o.key+$lineFeed_t

For ($number_i; 1; $highest_i)
	$name_t:=Command name($number_i)
	
	If ($name_t#"")
		$commands_o[String($number_i)]:=$name_t
	End if 
	
	$listing_t:=$listing_t+$name_t+$lineFeed_t
End for 

If (Count parameters>=1)
	
	If ($writeFile_b)
		$folder_o:=Folder(Folder("/PROJECT/").platformPath; fk platform path).parent.folder("Development")
		$folder_o.create()
		$path_t:=$folder_o.file($capabilities_o.key+".txt").platformPath
		TEXT TO DOCUMENT($path_t; Substring($listing_t; 1; Length($listing_t)-1))
	End if 
	
End if 
