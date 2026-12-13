//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgFormsReinstall --> Object

// Replaces the host's copies of the forms Foundation's windows are built on with Foundation's
//   current ones (the "form" items of Fnd_Gen_InstallerItems, written by Fnd_Gen_InstallHostForm
//   from Resources/Fnd_Shell_Installer/HostForms.zip), then reloads the project. Each form
//   the host already has is first copied into <host database folder>/Foundation Backups/Host forms
//   <yyyy-mm-dd hh-mm-ss>/, and is replaced only once that copy is there; if the new form cannot be
//   written, the copy is put back. A host that uses the modern toolbar keeps it: Fnd_Tlbr_Toolbar is
//   made a copy of Fnd_Tlbr_ToolbarModern again. A form the host lacks is simply installed. Pictures
//   already in the host's Resources folder are not replaced (see Fnd_Gen_InstallHostForm). Backups
//   older than thirty days are tidied away (see Fnd_Gen_HookBackupTidy). Changes nothing in a
//   compiled host, in a host that is not a project, or when the archive is missing. Call it only
//   after the developer has agreed.

// Access: Private

// Parameters: None

// Returns:
//   $result_o : Object : ok (Boolean, True if every form is now Foundation's), message (Text, why not), replaced (Collection of form names written), failed (Collection of form names not written) and backup (Text, the backup folder's path, empty if none was made)

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE()->$result_o : Object

var $oldHandler_t; $stamp_t; $name_t; $mode_t : Text
var $forms_c : Collection
var $item_o : Object
var $forms_folder; $backups_folder; $backup_folder; $host_folder; $kept_folder; $modern_folder : 4D.Folder
var $backupMade_b; $written_b : Boolean

$result_o:=New object("ok"; False; "message"; ""; "replaced"; New collection; "failed"; New collection; "backup"; "")

Case of
	: (Not(Fnd_Gen_RunningInHost))
		$result_o.message:="Foundation is not running in a host database."

	: (Is compiled mode(*))
		$result_o.message:="The database is compiled."

	: (Not(Folder("/PROJECT/"; *).folder("Sources").exists))
		$result_o.message:="This database is not a project, so it has no Forms folder."

	: (Not(File("/RESOURCES/Fnd_Shell_Installer/HostForms.zip").exists))
		$result_o.message:="Foundation's archive of forms (HostForms.zip) is missing."

	Else
		$forms_folder:=Folder("/PROJECT/"; *).folder("Sources/Forms")
		$mode_t:=Fnd_Gen_CfgToolbarMode
		$stamp_t:=Replace string(Replace string(String(Current date; ISO date; Current time); "T"; " "); ":"; "-")
		$backups_folder:=Folder(Get 4D folder(Database folder; *); fk platform path).folder("Foundation Backups")
		$backup_folder:=$backups_folder.folder("Host forms "+$stamp_t)

		For each ($item_o; Fnd_Gen_InstallerItems.query("kind = :1"; "form"))
			$name_t:=$item_o.name
			$host_folder:=$forms_folder.folder($name_t)
			$backupMade_b:=True

			If ($host_folder.exists)
				// The backup comes first, and is checked before anything is replaced
				$oldHandler_t:=Method called on error
				ON ERR CALL("Fnd_Gen_SilentError")
				$backup_folder.create()
				$host_folder.copyTo($backup_folder)
				ON ERR CALL($oldHandler_t)

				$kept_folder:=$backup_folder.folder($name_t)
				$backupMade_b:=$kept_folder.exists

				If ($backupMade_b)
					$result_o.backup:=$backup_folder.platformPath
					$oldHandler_t:=Method called on error
					ON ERR CALL("Fnd_Gen_SilentError")
					$host_folder.delete(Delete with contents)
					ON ERR CALL($oldHandler_t)
				End if
			End if

			If ($backupMade_b)
				$written_b:=Fnd_Gen_InstallHostForm($name_t)

				If ((Not($written_b)) && ($kept_folder#Null))
					// Put the host's own form back
					$oldHandler_t:=Method called on error
					ON ERR CALL("Fnd_Gen_SilentError")
					If ($host_folder.exists)
						$host_folder.delete(Delete with contents)
					End if
					$kept_folder.copyTo($forms_folder)
					ON ERR CALL($oldHandler_t)
				End if

				If ($written_b)
					$result_o.replaced.push($name_t)
				Else
					$result_o.failed.push($name_t)
				End if

			Else
				$result_o.failed.push($name_t)
			End if

			$kept_folder:=Null
		End for each

		// The archive's Fnd_Tlbr_Toolbar is the classic one; a host on the modern toolbar stays on it
		If (($mode_t="modern") && ($result_o.replaced.indexOf("Fnd_Tlbr_Toolbar")>=0))
			$modern_folder:=$forms_folder.folder("Fnd_Tlbr_ToolbarModern")

			If ($modern_folder.exists)
				$oldHandler_t:=Method called on error
				ON ERR CALL("Fnd_Gen_SilentError")
				$forms_folder.folder("Fnd_Tlbr_Toolbar").delete(Delete with contents)
				$modern_folder.copyTo($forms_folder; "Fnd_Tlbr_Toolbar")
				ON ERR CALL($oldHandler_t)

				If (Not($forms_folder.folder("Fnd_Tlbr_Toolbar").exists))
					$result_o.failed.push("Fnd_Tlbr_Toolbar")
				End if
			End if
		End if

		If ($backup_folder.exists)
			Fnd_Gen_HookBackupTidy  // Its .gitignore, and backups past their thirty days
		End if

		RELOAD PROJECT

		$result_o.ok:=($result_o.failed.length=0)

		If (Not($result_o.ok))
			$result_o.message:="These forms could not be written: "+$result_o.failed.join(", ")+"."
		End if
End case
