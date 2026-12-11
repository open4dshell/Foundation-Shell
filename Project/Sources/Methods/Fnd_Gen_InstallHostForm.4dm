//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_InstallHostForm ($formName_t : Text) --> Boolean

// Copies one of the forms Foundation's windows are built on into the host's Forms folder, from
//   the archive Resources/Fnd_Shell_Installer/HostForms.zip. A form whose folder is already in
//   the host is never touched, and counts as installed. When the form is copied, every picture
//   the archive carries is copied into the host's Resources folder too, except those already
//   there under the same name, which are never replaced; the one exception is README.txt, which
//   is rewritten each time. Returns False if the form could not be written. Call it in an
//   interpreted project host, after the developer has agreed.

// Access: Private

// Parameters:
//   $formName_t : Text : The form's name

// Returns:
//   $installed_b : Boolean : True if the form is now in the host's Forms folder

// Created by Wayne Stewart (Claude) on 2026-11-16
// Wayne Stewart (Claude), 2026-12-12 - pictures in subfolders of the archive's Resources are copied too
// ----------------------------------------------------

#DECLARE($formName_t : Text)->$installed_b : Boolean

var $oldHandler_t; $relative_t : Text
var $zip_file; $picture_file : 4D.File
var $forms_folder; $form_folder; $destination_folder : 4D.Folder
var $archive_o : 4D.ZipArchive

$forms_folder:=Folder("/PROJECT/"; *).folder("Sources/Forms")
$form_folder:=$forms_folder.folder($formName_t)
$zip_file:=File("/RESOURCES/Fnd_Shell_Installer/HostForms.zip")

If ($form_folder.exists)
	$installed_b:=True  // Never overwritten, even when only part of it is there

Else

	If ($zip_file.exists)
		$forms_folder.create()

		$oldHandler_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")
		$archive_o:=ZIP Read archive($zip_file)
		ON ERR CALL($oldHandler_t)

		If ($archive_o#Null)
			// A folder inside an archive reports exists as False, so success is judged on the host's copy
			ON ERR CALL("Fnd_Gen_SilentError")
			$archive_o.root.folder("Forms/"+$formName_t).copyTo($forms_folder)
			ON ERR CALL($oldHandler_t)

			$installed_b:=$form_folder.exists

			If ($installed_b)

				For each ($picture_file; $archive_o.root.folder("Resources").files(fk recursive))
					// An archive path is Resources/<folders>/<file>; the folders are kept, at any depth
					$relative_t:=Substring($picture_file.path; Length("Resources/")+1)
					$destination_folder:=Folder("/RESOURCES/"+Substring($relative_t; 1; Length($relative_t)-Length($picture_file.fullName)); *)
					$destination_folder.create()

					If ($picture_file.fullName="README.txt")
						$picture_file.copyTo($destination_folder; fk overwrite)  // Always replaced

					Else

						If (Not($destination_folder.file($picture_file.fullName).exists))
							$picture_file.copyTo($destination_folder)
						End if

					End if

				End for each

			End if
		End if
	End if
End if
