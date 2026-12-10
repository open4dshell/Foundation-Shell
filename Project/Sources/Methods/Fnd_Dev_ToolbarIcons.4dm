//%attributes = {"shared":true,"folder":"Fnd_Dev","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dev_ToolbarIcons ({set{; names}}) --> Integer

// Copies one of Foundation's toolbar icon sets into your database's Resources folder,
//   at Resources/Foundation/Toolbar/<set>/, where the modern toolbar finds it. 4D then
//   picks the sharp and dark-mode pictures itself, which it cannot do for the copy
//   inside Foundation. Files already there are replaced; the set's licence comes too.
// Pass a collection of icon names to copy only those, every size and variant of each.
//   A name may be given as "Fess", "Fnd_Bttn_Fess" or "Fnd_Bttn_24_Fess".
// Pictures of your own in the alternative picture folder are not touched, and still
//   take precedence.

// To use it, run it from the Execute dialog while developing, for example
//   Fnd_Dev_ToolbarIcons("Lucide"; New collection("GreenPlus"; "RedX"))

// Access: Shared

// Parameters:
//   $set_t : Text : Fnd_Tlbr_IconsLucide or Fnd_Tlbr_IconsPhosphor (optional, default the set in use)
//   $names_c : Collection : The icons to copy (optional, default all)

// Returns:
//   $count_i : Integer : The number of picture files copied

// Created by Wayne Stewart (Claude) on 2026-12-11
// ----------------------------------------------------

#DECLARE($set_t : Text; $names_c : Collection)->$count_i : Integer

var $colour_t; $name_t : Text
var $wanted_c : Collection
var $source_d; $target_d : 4D.Folder
var $file_f : 4D.File

If ($set_t="")
	$set_t:=Fnd_Tlbr_Appearance(Fnd_Tlbr_Icons)
End if 

$source_d:=Folder("/RESOURCES/Foundation/Toolbar/"+$set_t)

If ($source_d.exists)
	If ($names_c#Null)
		$wanted_c:=New collection
		For each ($name_t; $names_c)
			$wanted_c.push(Fnd_Tlbr_IconStem($name_t))
		End for each 
	End if 
	
	$target_d:=Folder("/RESOURCES/Foundation/Toolbar/"+$set_t; *)
	$target_d.create()
	If ($source_d.file("LICENSE.txt").exists)
		$source_d.file("LICENSE.txt").copyTo($target_d; fk overwrite)
	End if 
	
	For each ($colour_t; New collection("Single"; "Tinted"))
		$target_d.folder($colour_t).create()
		For each ($file_f; $source_d.folder($colour_t).files(fk ignore invisible))
			If ($names_c=Null)
				$file_f.copyTo($target_d.folder($colour_t); fk overwrite)
				$count_i:=$count_i+1
			Else 
				If ($wanted_c.indexOf(Fnd_Tlbr_IconStem($file_f.name))>=0)
					$file_f.copyTo($target_d.folder($colour_t); fk overwrite)
					$count_i:=$count_i+1
				End if 
			End if 
		End for each 
	End for each 
	
Else 
	Fnd_Gen_BugAlert(Current method name; "Foundation has no icon set called "+$set_t+".")
End if 
