//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookBackupTidy ({$backup_folder : 4D.Folder {; $days_i : Integer}})

// Looks after the folder hook methods are backed up in before they are changed (Foundation
//   Backups, in the host database's folder; see Fnd_Gen_HookApply). Writes a .gitignore file
//   in it, if there is none, so that a host kept in git does not commit the backups. Then
//   deletes what Foundation wrote there more than $days_i days ago: the .4dm backup files
//   and the "Hook review <date>" and "Host forms <date>" folders. Nothing else in the folder is touched. Does nothing
//   if the folder does not exist.

// Access: Private

// Parameters:
//   $backup_folder : 4D.Folder : The folder (optional, default the host's Foundation Backups)
//   $days_i        : Integer   : Backups older than this many days are deleted (optional, default 30)

// Created by Wayne Stewart (Claude) on 2026-11-29
// Wayne Stewart (Claude), 2026-12-12 - Tidies the "Host forms <date>" folders too
// ----------------------------------------------------

#DECLARE($backup_folder : 4D.Folder; $days_i : Integer)

var $numberOfParameters_i : Integer
var $oldHandler_t : Text
var $cutoff_d : Date
var $old_file; $ignore_file : 4D.File
var $old_folder : 4D.Folder

$numberOfParameters_i:=Count parameters

If ($backup_folder=Null)
	$backup_folder:=Folder(Get 4D folder(Database folder; *); fk platform path).folder("Foundation Backups")
End if 

If ($numberOfParameters_i<2)
	$days_i:=30
End if 

If ($backup_folder.exists)
	$cutoff_d:=Add to date(Current date; 0; 0; -$days_i)
	$ignore_file:=$backup_folder.file(".gitignore")
	
	$oldHandler_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	
	If (Not($ignore_file.exists))
		$ignore_file.setText("# Written by Foundation: these backups do not belong in a repository\n*\n"; "UTF-8-no-bom"; Document with LF)
	End if 
	
	For each ($old_file; $backup_folder.files())
		
		If (($old_file.extension=".4dm") && ($old_file.modificationDate<$cutoff_d))
			$old_file.delete()
		End if 
		
	End for each 
	
	For each ($old_folder; $backup_folder.folders())
		
		If ((($old_folder.name="Hook review @") || ($old_folder.name="Host forms @")) && ($old_folder.modificationDate<$cutoff_d))
			$old_folder.delete(Delete with contents)
		End if 
		
	End for each 
	
	ON ERR CALL($oldHandler_t)
End if 
