//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconFiles (paths) --> Collection

// Turns what was dropped on the icon converter into the files in it: a file stands for itself, and a
//   folder for every file inside it, however deep. Invisible files, such as .DS_Store, are left out,
//   and so is a path that does not exist. The result is sorted, with each file once.

// Access: Private

// Parameters:
//   $paths_c : Collection : The platform paths of the files and folders

// Returns:
//   $files_c : Collection : The platform paths of the files

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($paths_c : Collection)->$files_c : Collection

var $path_t : Text
var $pending_c : Collection
var $folder_d; $subfolder_d : 4D.Folder
var $file_f : 4D.File

$files_c:=New collection

If ($paths_c#Null)
	$pending_c:=$paths_c.copy()
	
	While ($pending_c.length>0)
		$path_t:=String($pending_c.shift())
		
		If ($path_t#"")
			$folder_d:=Folder($path_t; fk platform path)
			
			If ($folder_d.exists)
				For each ($file_f; $folder_d.files(fk ignore invisible))
					If ($files_c.indexOf($file_f.platformPath)<0)
						$files_c.push($file_f.platformPath)
					End if 
				End for each 
				
				For each ($subfolder_d; $folder_d.folders(fk ignore invisible))
					$pending_c.push($subfolder_d.platformPath)
				End for each 
				
			Else 
				$file_f:=File($path_t; fk platform path)
				
				If (($file_f.exists) & ($files_c.indexOf($file_f.platformPath)<0))
					$files_c.push($file_f.platformPath)
				End if 
			End if 
		End if 
	End while 
	
	$files_c:=$files_c.sort()
End if 
