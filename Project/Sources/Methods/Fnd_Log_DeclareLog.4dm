//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_DeclareLog (label{; fileName{; folderPath{; options{; dedicatedWorker}}}})

// Allows the declaration of a different log
// Omitted or empty filenames use the label and preferred extension.
// Filenames without an extension acquire the preference; explicit extensions win.
// Re-declaring an existing label leaves its filename and folder unchanged.

// Access: Shared

// Parameters: 
//   $Label_t : Text : Log Label
//   $inFileName_t : Text : Log filename (optional)
//   $inFolderPath_t : Text : Folder path (optional)
//   $options_o : Object : Destination, batching and output settings (optional)
//   $dedicated_b : Boolean : Request a dedicated worker; default False (optional)

// Created by Wayne Stewart (2018-08-04)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($Label_t : Text; $inFileName_t : Text; $inFolderPath_t : Text; $options_o : Object; $dedicated_b : Boolean)
Fnd_Log_Init
var $log_o; $merged_o; $settings_o : Object
var $file_t; $folder_t; $key_t; $worker_t : Text
If ((Length($Label_t)>0) && (Storage.Fnd.Logs[$Label_t]=Null))
	$file_t:=$inFileName_t
	If ($file_t="")
		$file_t:=$Label_t+Storage.Fnd.Log.extension
	End if 
	$file_t:=Fnd_Log_ResolveFileName($file_t)
	$folder_t:=$inFolderPath_t
	If ($folder_t="")
		$folder_t:=Storage.Fnd.Log.logsFolder
	End if 
	$folder_t:=Folder($folder_t; fk platform path).platformPath
	$merged_o:=Fnd_Log_Config
	If ((Count parameters>=4) && ($options_o#Null))
		For each ($key_t; $options_o)
			$merged_o[$key_t]:=$options_o[$key_t]
		End for each 
	End if 
	$settings_o:=Fnd_Log_Settings($merged_o)
	Use (Storage.Fnd.Logs)
		If (Storage.Fnd.Logs[$Label_t]=Null)
			$log_o:=OB Copy(New object("folderPath"; $folder_t; "fileName"; $file_t; "settings"; $settings_o; "dedicated"; $dedicated_b); ck shared; Storage.Fnd.Logs)
			Storage.Fnd.Logs[$Label_t]:=$log_o
		End if 
	End use 
	$log_o:=Storage.Fnd.Logs[$Label_t]
	// Allocate local ownership at declaration; server ownership is resolved there.
	If ($log_o.dedicated && ((($log_o.settings.destinations%2)=1) || (Application type#4D Remote mode)))
		$worker_t:=Fnd_Log_WorkerFor($log_o.folderPath; $log_o.fileName; True)
	End if 
	If ($log_o.dedicated && (Application type=4D Remote mode) && ($log_o.settings.destinations>=2))
		Fnd_Log_DeclareServer($Label_t; OB Copy($log_o.settings); True)
	End if 
End if 
