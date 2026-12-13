//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconHostSet ({target}) --> Object

// Describes the host database's own classic toolbar pictures, the folder it set with
//   Fnd_Bttn_AlternativePicturePath: the icons in it (a <name>_a.png picture, with its <name>_b.png
//   pressed picture when there is one, and its hand-made _dark_a, _dark_b or _dark pictures; a name
//   ending _dark is never an icon of its own, and _c pictures and the Foundation's own Fnd_Bttn_ names
//   are left out) and how many of them already have modern files in the target folder. The Configurator's
//   icon converter page and the converter's pre-load use it. The folder is not read recursively.
//   With no folder set, or one that is missing, path is "" and the counts are 0.

// Access: Private

// Parameters:
//   $target_d : 4D.Folder : The folder the converted files are written to (optional, default the host's Resources/Foundation/Toolbar)

// Returns:
//   $result_o : Object : {path; relative; icons; converted; files; names}: the folder's platform path,
//     the path shown to the user (relative to the host's Resources folder when inside it, else the
//     full path without the closing separator), the icons, those already converted, the platform
//     paths of the _a, _b and dark pictures of the icons, and the icons' names (Fnd_Gen_CfgIconName)

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($target_d : 4D.Folder)->$result_o : Object

var $source_t; $shown_t; $resources_t; $stem_t; $name_t : Text
var $source_d; $folder_d : 4D.Folder
var $file_f; $pressed_f; $dark_f : 4D.File

$result_o:=New object("path"; ""; "relative"; ""; "icons"; 0; "converted"; 0; "files"; New collection; "names"; New collection)

Fnd_Bttn_Init
$source_t:=String(Storage.Fnd.Bttn.altPicturePath)

If ($source_t#"")
	$source_d:=Folder($source_t; fk platform path)
	
	If ($source_d.exists)
		If ($target_d#Null)
			$folder_d:=$target_d
		Else 
			$folder_d:=Folder("/RESOURCES/Foundation/Toolbar"; *)
		End if 
		
		$result_o.path:=$source_d.platformPath
		
		$shown_t:=$source_d.platformPath
		If (Substring($shown_t; Length($shown_t))=Folder separator)
			$shown_t:=Substring($shown_t; 1; Length($shown_t)-1)
		End if 
		
		$resources_t:=Folder("/RESOURCES"; *).platformPath
		If (Compare strings(Substring($shown_t+Folder separator; 1; Length($resources_t)); $resources_t; sk char codes)=0)
			$shown_t:="Resources"+Replace string(Substring($shown_t; Length($resources_t)); Folder separator; "/"; *)
		End if 
		$result_o.relative:=$shown_t
		
		For each ($file_f; $source_d.files(fk ignore invisible))
			If (($file_f.extension=".png") && (Length($file_f.name)>2) && (Substring($file_f.name; Length($file_f.name)-1)="_a"))
				$stem_t:=Substring($file_f.name; 1; Length($file_f.name)-2)
				
				If (($stem_t#"Fnd_Bttn_@") & (Lowercase(Substring($stem_t; Length($stem_t)-4))#"_dark"))
					$name_t:=Fnd_Gen_CfgIconName($stem_t)
					$result_o.icons+=1
					$result_o.names.push($name_t)
					$result_o.files.push($file_f.platformPath)
					
					$pressed_f:=$source_d.file($stem_t+"_b.png")
					If ($pressed_f.exists)
						$result_o.files.push($pressed_f.platformPath)
					End if 
					
					$dark_f:=$source_d.file($stem_t+"_dark_a.png")
					If (Not($dark_f.exists))
						$dark_f:=$source_d.file($stem_t+"_dark.png")
					End if 
					If ($dark_f.exists)
						$result_o.files.push($dark_f.platformPath)
					End if 
					
					$dark_f:=$source_d.file($stem_t+"_dark_b.png")
					If ($dark_f.exists)
						$result_o.files.push($dark_f.platformPath)
					End if 
					
					If (Fnd_Gen_CfgIconExists($name_t; $folder_d))
						$result_o.converted+=1
					End if 
				End if 
			End if 
		End for each 
	End if 
End if
