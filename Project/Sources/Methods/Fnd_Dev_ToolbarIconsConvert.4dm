//%attributes = {"shared":true,"folder":"Fnd_Dev","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dev_ToolbarIconsConvert ({source{; names}}) --> Integer

// Turns your database's own classic toolbar pictures into the modern toolbar's pictures.
//   A classic icon is a pair of files, <name>_a.png (normal) and <name>_b.png (pressed),
//   usually 32 by 32. For each one this writes twelve files in your Resources folder,
//   at Resources/Foundation/Toolbar/: Round_<name>.png, <name>.png and 16_<name>.png,
//   each with @2x, _dark and @2x_dark versions. Files already there are replaced.
// The modern toolbar then uses them for a button whose icon is not one of Foundation's,
//   in the Round, Plain and Small styles, with sharp pictures and dark mode. Without
//   a _b picture, the normal one stands in for the clicked frame; _c files are not used.
// Icons named Fnd_Bttn_ are skipped, because Foundation has its own sets of those.

// To use it, run it from the Execute dialog while developing, for example
//   Fnd_Dev_ToolbarIconsConvert
//   Fnd_Dev_ToolbarIconsConvert(""; New collection("Invoice"; "Refund"))

// Access: Shared

// Parameters:
//   $source_t : Text : The platform path of the folder holding the classic pictures
//     (optional, default Foundation's alternative picture folder, Fnd_Bttn_AlternativePicturePath)
//   $names_c : Collection : The icon names, without _a.png (optional, default every _a.png in the folder)

// Returns:
//   $count_i : Integer : The number of picture files written

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($source_t : Text; $names_c : Collection)->$count_i : Integer

var $stem_t; $name_t : Text
var $stems_c : Collection
var $source_d; $target_d : 4D.Folder
var $file_f : 4D.File

$count_i:=0

If ($source_t="")
	Fnd_Bttn_Init
	$source_t:=String(Storage.Fnd.Bttn.altPicturePath)
End if 

If ($source_t#"")
	$source_d:=Folder($source_t; fk platform path)
	
	If ($source_d.exists)
		$stems_c:=New collection
		If ($names_c#Null)
			For each ($name_t; $names_c)
				$stems_c.push($name_t)
			End for each 
		Else 
			For each ($file_f; $source_d.files(fk ignore invisible))
				If (($file_f.extension=".png") & ($file_f.name="@_a"))
					$stems_c.push(Substring($file_f.name; 1; Length($file_f.name)-2))
				End if 
			End for each 
		End if 
		
		$target_d:=Folder("/RESOURCES/Foundation/Toolbar"; *)
		For each ($stem_t; $stems_c)
			If ($stem_t#"Fnd_Bttn_@")
				$count_i:=$count_i+Fnd_Tlbr_IconConvert($source_d; $stem_t; $target_d)
			End if 
		End for each 
		
	Else 
		Fnd_Gen_BugAlert(Current method name; "The folder "+$source_t+" does not exist.")
	End if 
Else 
	Fnd_Gen_BugAlert(Current method name; "No folder was given and Foundation has no alternative picture folder.")
End if 
