//%attributes = {"shared":true,"folder":"Fnd_Dev","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dev_ToolbarMode (mode)

// Switches the database between the classic and the modern toolbar, by replacing the form
//   Fnd_Tlbr_Toolbar with a copy of Fnd_Tlbr_ToolbarClassic or Fnd_Tlbr_ToolbarModern. The
//   forms that inherit Fnd_Tlbr_Toolbar need no change.
// If Fnd_Tlbr_Toolbar differs from the stored form of its own kind, you are asked whether to
//   save your changes into that stored form first or discard them. Asking for the mode you
//   already have replaces Fnd_Tlbr_Toolbar with a fresh copy, so an experiment can be undone.
// Windows already open keep their toolbar until they are closed and opened again.
// Run it from the Execute Method dialog, interpreted, with the sources on disk.
//   Fnd_Shell_Installer installs the two stored forms.

// Access: Shared

// Parameters:
//   $mode_t : Text : "classic" or "modern"

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($mode_t : Text)

var $current_t; $currentStore_t; $target_t; $message_t : Text
var $proceed_b : Boolean
var $forms_folder; $current_folder; $currentStore_folder; $target_folder : 4D.Folder
var $form_file : 4D.File

$mode_t:=Lowercase($mode_t)
$forms_folder:=Folder("/PROJECT/"; *).folder("Sources/Forms")
$current_folder:=$forms_folder.folder("Fnd_Tlbr_Toolbar")

Case of
	: (($mode_t#"classic") & ($mode_t#"modern"))
		ALERT("Fnd_Dev_ToolbarMode takes \"classic\" or \"modern\".")

	: (Is compiled mode(*))
		ALERT("Fnd_Dev_ToolbarMode works only in an interpreted database.")

	Else
		$target_t:=Choose($mode_t="modern"; "Fnd_Tlbr_ToolbarModern"; "Fnd_Tlbr_ToolbarClassic")
		$target_folder:=$forms_folder.folder($target_t)

		If (Not($target_folder.exists))
			ALERT("This database has no form "+$target_t+". Run Fnd_Shell_Installer to install it.")

		Else
			$proceed_b:=True

			If ($current_folder.exists)
				// Only the modern form has the object Fnd_Tlbr_TextSize
				$form_file:=$current_folder.file("form.4DForm")
				$current_t:="classic"
				If ($form_file.exists)
					If (Position("\"Fnd_Tlbr_TextSize\""; $form_file.getText())>0)
						$current_t:="modern"
					End if
				End if
				$currentStore_t:=Choose($current_t="modern"; "Fnd_Tlbr_ToolbarModern"; "Fnd_Tlbr_ToolbarClassic")
				$currentStore_folder:=$forms_folder.folder($currentStore_t)

				Case of
					: (Not($currentStore_folder.exists))  // No stored form of its kind yet, so it becomes one
						$current_folder.copyTo($forms_folder; $currentStore_t)

					: (Not(Fnd_Gen_HostFoldersMatch($current_folder; $currentStore_folder)))
						$message_t:="Fnd_Tlbr_Toolbar has changes that are not in "+$currentStore_t+"."
						$message_t:=$message_t+Char(Carriage return)+Char(Carriage return)
						$message_t:=$message_t+"Save them into "+$currentStore_t+", or discard them?"
						CONFIRM($message_t; "Save"; "Discard")
						If (OK=1)
							$currentStore_folder.delete(Delete with contents)
							$current_folder.copyTo($forms_folder; $currentStore_t)
						End if
				End case

				$current_folder.delete(Delete with contents)
				$proceed_b:=Not($current_folder.exists)
			End if

			If (Not($proceed_b))
				ALERT("Fnd_Tlbr_Toolbar could not be removed, so the toolbar was not changed.")

			Else
				$target_folder.copyTo($forms_folder; "Fnd_Tlbr_Toolbar")
				RELOAD PROJECT
				ALERT("The "+$mode_t+" toolbar is installed. Windows already open keep the old one until they are reopened.")
			End if
		End if
End case
