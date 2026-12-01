//%attributes = {"invisible":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_BuildSetAside ($restore_b : Boolean)

// Moves development material out of the project so BUILD APPLICATION never signs it
//   into the component, and moves it back afterwards. Call it with False before the
//   build and True after, whether or not the build succeeded.
// The material is the .md files under Project/Sources, the .DS_Store files under Project,
//   the shortcut and symlink to the .4DProject file, Project/Trash, the ___TestForm, ___TestFormLarge and _DemoForm forms,
//   Resources/Code Analysis and Documentation/Code.
// Items wait in Builds/SetAside/ under the same relative paths they have in the database
//   folder. A set-aside finding that folder non-empty (an earlier build died) restores it first.
//   A restore never overwrites: an item whose place is taken stays in Builds/SetAside/
//   and is logged. The folder is deleted once it holds no files.

// Access: Private

// Parameters:
//   $restore_b : Boolean : False sets the material aside, True puts it back

// Created by Wayne Stewart (Claude) on 2026-11-24
// ----------------------------------------------------

#DECLARE($restore_b : Boolean)

var $root_folder; $holding_folder; $from_folder; $to_folder : 4D.Folder
var $items_c : Collection
var $item_o; $destination_o; $source_o : Object
var $relative_t : Text
var $moved_i; $skipped_i : Integer

$root_folder:=Folder(Get 4D folder(Database folder); fk platform path)
$holding_folder:=$root_folder.folder("Builds/SetAside")
$items_c:=New collection
$moved_i:=0
$skipped_i:=0

If ($restore_b)
	$from_folder:=$holding_folder
	$to_folder:=$root_folder
	
	If ($holding_folder.exists)
		For each ($source_o; $holding_folder.folders(fk recursive))  // Empty folders come back too
			$relative_t:=Substring($source_o.path; Length($holding_folder.path)+1)
			$to_folder.folder($relative_t).create()
		End for each 
		$items_c:=$holding_folder.files(fk recursive)
	End if 
	
Else 
	$from_folder:=$root_folder
	$to_folder:=$holding_folder
	
	If (($holding_folder.exists) && (($holding_folder.files(fk recursive).length+$holding_folder.folders().length)>0))
		Fnd_FCS_BuildSetAside(True)  // An earlier build died holding material
	End if 
	
	For each ($relative_t; New collection("Project/Trash"; "Project/Sources/Forms/___TestForm"; "Project/Sources/Forms/___TestFormLarge"; "Project/Sources/Forms/_DemoForm"; "Resources/Code Analysis"; "Documentation/Code"))
		$source_o:=$root_folder.folder($relative_t)
		If ($source_o.exists)
			$items_c.push($source_o)
		End if 
	End for each 
	
	// Gathered before anything moves: a file inside a folder moved above no longer exists when its turn comes, and is skipped
	For each ($source_o; $root_folder.folder("Project/Sources").files(fk recursive))
		If ($source_o.extension=".md")
			$items_c.push($source_o)
		End if 
	End for each 
	For each ($source_o; $root_folder.folder("Project").files(fk recursive))
		If (($source_o.fullName=".DS_Store") || ($source_o.fullName="Foundation 6.4DProject - Shortcut.lnk") || ($source_o.fullName="Foundation 6.4DProject symlink"))
			$items_c.push($source_o)
		End if 
	End for each 
End if 

For each ($item_o; $items_c)
	If ($item_o.exists)
		$relative_t:=Substring($item_o.path; Length($from_folder.path)+1)
		If (OB Instance of($item_o; 4D.Folder))
			$destination_o:=$to_folder.folder($relative_t)
		Else 
			$destination_o:=$to_folder.file($relative_t)
		End if 
		
		If ($destination_o.exists)
			$skipped_i:=$skipped_i+1
			Fnd_Log_AddEntry("Fnd_FCS_BuildSetAside"; "Left in place, destination taken: "+$relative_t)
		Else 
			$destination_o.parent.create()
			$item_o.moveTo($destination_o.parent)
			$moved_i:=$moved_i+1
		End if 
	End if 
End for each 

If ($restore_b)
	If (($holding_folder.exists) && ($holding_folder.files(fk recursive).length=0))
		$holding_folder.delete(Delete with contents)  // Only empty folders remain
	End if 
	Fnd_Log_AddEntry("Fnd_FCS_BuildSetAside"; "Restored "+String($moved_i)+" item(s), "+String($skipped_i)+" left in place")
Else 
	Fnd_Log_AddEntry("Fnd_FCS_BuildSetAside"; "Set aside "+String($moved_i)+" item(s) into "+$holding_folder.path)
End if 
