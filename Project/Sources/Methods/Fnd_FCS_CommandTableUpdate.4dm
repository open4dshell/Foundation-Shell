//%attributes = {"invisible":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_CommandTableUpdate --> Object

// Makes sure <project root>/Development/commands.json knows the running 4D, adding it if not.
// Called at startup from Fnd_FCS_DeveloperTools; safe to call by hand.

// Does nothing when the version already has a table, or is already recorded as
// an alias of one. Otherwise it reads the running 4D's command names and
// compares them with every table already held:

//   identical to one   an alias is recorded in "_aliases", costing 30 bytes
//                      rather than another 30,000 - 21 R3 is 21 LTS exactly
//   different          the full table is added under the version key

// So a new R release costs nothing until 4D actually changes a name, and when
// it does the change is captured the first time that version opens the project.

// "_aliases" sits beside the version keys and is skipped by anything reading
// the file for tables; the leading underscore marks it as not a version.

// Access: Private

// Parameters: None

// Returns:
//   $report_o : Object : { key ; outcome ; aliasOf ; commandCount ; written }
//      outcome is "known", "alias recorded", "table added" or "no file"

// Created by Wayne Stewart (Claude) on 2026-08-10
// ----------------------------------------------------

#DECLARE->$report_o : Object

var $capabilities_o; $file_o; $aliases_o; $current_o; $table_o : Object
var $path_t; $key_t; $version_t; $match_t : Text
var $versions_c : Collection
var $identical_b : Boolean

$path_t:=Folder(Folder("/PROJECT/").platformPath; fk platform path).parent.file("Development/commands.json").platformPath

$capabilities_o:=Fnd_FCS_VersionCapabilities
$key_t:=$capabilities_o.key

$report_o:=New object
$report_o.key:=$key_t
$report_o.written:=False

If (Test path name($path_t)#Is a document)
	$report_o.outcome:="no file"
	
Else 
	
	$file_o:=JSON Parse(Document to text($path_t))
	
	$aliases_o:=($file_o["_aliases"]=Null) ? New object : $file_o["_aliases"]
	
	Case of 
			
		: ($file_o[$key_t]#Null)
			$report_o.outcome:="known"
			
		: ($aliases_o[$key_t]#Null)
			$report_o.outcome:="known"
			$report_o.aliasOf:=$aliases_o[$key_t]
			
		Else 
			
			$current_o:=Fnd_FCS_GetCommandNames
			$report_o.commandCount:=OB Keys($current_o).length
			
			// Compare against every table held, in the order they were added,
			//   so the alias points at the earliest identical version.
			$versions_c:=OB Keys($file_o)
			$match_t:=""
			
			For each ($version_t; $versions_c) Until ($match_t#"")
				
				If ($version_t#"_aliases")
					$table_o:=$file_o[$version_t].en
					
					If ($table_o#Null)
						$identical_b:=(JSON Stringify($table_o)=JSON Stringify($current_o))
						
						If ($identical_b)
							$match_t:=$version_t
						End if 
						
					End if 
					
				End if 
				
			End for each 
			
			If ($match_t#"")
				$aliases_o[$key_t]:=$match_t
				$file_o["_aliases"]:=$aliases_o
				$report_o.outcome:="alias recorded"
				$report_o.aliasOf:=$match_t
				
			Else 
				$file_o[$key_t]:=New object("en"; $current_o)
				$report_o.outcome:="table added"
				
			End if 
			
			TEXT TO DOCUMENT($path_t; JSON Stringify($file_o; *))
			$report_o.written:=True
			
	End case 
	
End if 
