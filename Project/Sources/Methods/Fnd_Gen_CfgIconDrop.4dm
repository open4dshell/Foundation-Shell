//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconDrop

// Takes what was dropped on the icon converter, files and folders from the Finder (or the paths given), into its list,
//   Form.icons: the files in the folders are found (Fnd_Gen_CfgIconFiles), grouped into icons
//   (Fnd_Gen_CfgIconGroup), checked against what is in the host (Fnd_Gen_CfgIconCheck) and previewed
//   (Fnd_Gen_CfgIconPreview), and Form.status says what was done. Call it from On Drop, or from
//   Fnd_Gen_CfgIconHostLoad with paths. With fromHost the rows are marked fromHost.

// Access: Private

// Parameters:
//   $given_c : Collection : The platform paths to take, instead of the pasteboard (optional)
//   $fromHost_b : Boolean : True when the pictures are the host's own toolbar pictures (optional, default False)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($given_c : Collection; $fromHost_b : Boolean)

var $path_t; $status_t : Text
var $number_i; $progress_i; $done_i; $warned_i : Integer
var $paths_c; $files_c : Collection
var $result_o; $icon_o : Object

If ($given_c#Null)
	$paths_c:=$given_c
Else 
	$paths_c:=New collection
	$number_i:=1
	
	Repeat 
		$path_t:=Get file from pasteboard($number_i)
		If ($path_t#"")
			$paths_c.push($path_t)
			$number_i+=1
		End if 
	Until ($path_t="")
End if 

$files_c:=Fnd_Gen_CfgIconFiles($paths_c)
$result_o:=Fnd_Gen_CfgIconGroup($files_c; Form.icons)

$progress_i:=0
If ($result_o.rows.length>10)
	$progress_i:=Fnd_Gen_CfgProgressNew("Reading toolbar icons"; 0)
End if 

$done_i:=0
For each ($icon_o; $result_o.rows)
	If ($progress_i>0)
		Progress SET PROGRESS($progress_i; ($done_i/$result_o.rows.length); String($icon_o.base))
	End if 
	
	If ($fromHost_b)
		$icon_o.fromHost:=True
	End if 
	
	Fnd_Gen_CfgIconCheck($icon_o)
	Fnd_Gen_CfgIconPreview($icon_o)
	$done_i+=1
End for each 

If ($progress_i>0)
	Progress QUIT($progress_i)
End if 

$status_t:=String($result_o.added)+" picture"+Choose($result_o.added=1; ""; "s")+" added"

If ($result_o.skipped>0)
	$status_t:=$status_t+", "+String($result_o.skipped)+" file"+Choose($result_o.skipped=1; ""; "s")+" skipped (not PNG)"
End if 

If ($result_o.unreadable>0)
	$status_t:=$status_t+", "+String($result_o.unreadable)+" PNG file"+Choose($result_o.unreadable=1; ""; "s")+" could not be read"
End if 

If ($result_o.unused>0)
	$status_t:=$status_t+", "+String($result_o.unused)+" _c picture"+Choose($result_o.unused=1; ""; "s")+" not used"
End if 

$warned_i:=Form.icons.query("warnText # :1"; "").length
If ($warned_i>0)
	$status_t:=$status_t+"; "+String($warned_i)+" with warnings"
End if 

Form.status:=($status_t+".")
Fnd_Gen_CfgIconUpdate
