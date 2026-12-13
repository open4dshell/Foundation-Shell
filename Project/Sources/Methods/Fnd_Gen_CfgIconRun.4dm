//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconRun (icons {; target {; silent}}) --> Object

// Writes the toolbar files, twelve for each, of the icons of the icon converter's list that are ticked
//   to convert, named for the icon's name (see Fnd_Tlbr_IconConvert). An icon whose files already exist
//   is skipped unless it has replace ticked. Shows 4D's progress bar when there are more than four to do.

// Access: Private

// Parameters:
//   $icons_c : Collection : The icons (see Fnd_Gen_CfgIconGroup)
//   $target_d : 4D.Folder : The folder to write to (optional, default the host's Resources/Foundation/Toolbar)
//   $silent_b : Boolean : True to show no progress bar (optional, default False)

// Returns:
//   $result_o : Object : {converted; skipped; failed; files}, the icons written, the icons left alone
//     because their files exist, the icons that wrote nothing, and the number of files written

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($icons_c : Collection; $target_d : 4D.Folder; $silent_b : Boolean)->$result_o : Object

var $count_i; $progress_i; $done_i : Integer
var $todo_c : Collection
var $icon_o : Object
var $folder_d : 4D.Folder

$result_o:=New object("converted"; 0; "skipped"; 0; "failed"; 0; "files"; 0)

If ($icons_c#Null)
	If ($target_d#Null)
		$folder_d:=$target_d
	Else 
		$folder_d:=Folder("/RESOURCES/Foundation/Toolbar"; *)
	End if 
	
	$todo_c:=$icons_c.query("convert = :1"; True)
	$progress_i:=0
	
	If ((Not($silent_b)) && ($todo_c.length>4))
		$progress_i:=Fnd_Gen_CfgProgressNew("Converting toolbar icons"; 0)
	End if 
	
	$done_i:=0
	For each ($icon_o; $todo_c)
		If ($progress_i>0)
			Progress SET PROGRESS($progress_i; ($done_i/$todo_c.length); String($icon_o.name))
		End if 
		
		If ((Fnd_Gen_CfgIconExists(String($icon_o.name); $folder_d)) & (Not(Bool($icon_o.replace))))
			$result_o.skipped+=1
		Else 
			$count_i:=Fnd_Tlbr_IconConvert(Null; String($icon_o.name); $folder_d; $icon_o.sizes)
			
			If ($count_i>0)
				$result_o.converted+=1
				$result_o.files+=$count_i
			Else 
				$result_o.failed+=1
			End if 
		End if 
		$done_i+=1
	End for each 
	
	If ($progress_i>0)
		Progress QUIT($progress_i)
	End if 
End if 
