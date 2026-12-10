//%attributes = {"shared":true,"folder":"Fnd_Dev","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dev_ToolbarIcons ({set{; names}}) --> Integer

// Copies one of Foundation's toolbar icon sets into your database's Resources folder,
//   at Resources/Foundation/Toolbar/<set>/, where the modern toolbar finds it. 4D then
//   picks the sharp and dark-mode pictures itself, which it cannot do for the copy
//   inside Foundation. Files already there are replaced; the set's licence comes too.
// The installer offers the sets when it runs; this does the same at any other time.
// Pass a collection of icon names to copy only those, every size and variant of each.
//   A name may be given as "Fess", "Fnd_Bttn_Fess" or "Fnd_Bttn_24_Fess".
// Pictures of your own in the alternative picture folder are not touched, and still
//   take precedence.

// To use it, run it from the Execute dialog while developing, for example
//   Fnd_Dev_ToolbarIcons("Lucide"; New collection("GreenPlus"; "RedX"))

// Access: Shared

// Parameters:
//   $set_t : Text : Fnd_Tlbr_IconsLucide, Fnd_Tlbr_IconsPhosphor or Fnd_Tlbr_IconsClassic (optional,
//     default the set Fnd_Tlbr_Appearance sets)
//   $names_c : Collection : The icons to copy (optional, default all)

// Returns:
//   $count_i : Integer : The number of picture files copied

// Created by Wayne Stewart (Claude) on 2026-12-11
// ----------------------------------------------------

#DECLARE($set_t : Text; $names_c : Collection)->$count_i : Integer

var $colour_t; $name_t : Text
var $wanted_c : Collection
var $source_d; $target_d; $from_d; $to_d : 4D.Folder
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
	
	For each ($colour_t; New collection(""; "Single"; "Tinted"))  // Classic has one colouring, so no colour folders
		If ($colour_t="")
			$from_d:=$source_d
		Else 
			$from_d:=$source_d.folder($colour_t)
		End if 
		If ($from_d.exists)
			If ($colour_t="")
				$to_d:=$target_d
			Else 
				$to_d:=$target_d.folder($colour_t)
			End if 
			$to_d.create()
			For each ($file_f; $from_d.files(fk ignore invisible))
				If ($file_f.extension=".png")
					If ($names_c=Null)
						$file_f.copyTo($to_d; fk overwrite)
						$count_i:=$count_i+1
					Else 
						If ($wanted_c.indexOf(Fnd_Tlbr_IconStem($file_f.name))>=0)
							$file_f.copyTo($to_d; fk overwrite)
							$count_i:=$count_i+1
						End if 
					End if 
				End if 
			End for each 
		End if 
	End for each 
	
Else 
	Fnd_Gen_BugAlert(Current method name; "Foundation has no icon set called "+$set_t+".")
End if 
