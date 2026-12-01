//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HostFileStates ({$formsFolder_folder : 4D.Folder {; $resourcesFolder_folder : 4D.Folder}}) --> Collection

// Compares the host's copies of the forms and pictures in Resources/Fnd_Shell_Installer/
//   HostForms.zip with the hashes Foundation has shipped (HostFormHashes.json) and returns one
//   object per form or picture the host already has, with "kind" ("form" or "picture"), "name"
//   (the form's name, or the picture's path under Resources, such as Foundation/Fnd_IO_FirstRec.png)
//   and "state":
//     "current"    : every file is the version in this Foundation
//     "superseded" : every file is a version Foundation shipped earlier, none edited
//     "edited"     : a file matches no shipped version, or a file of the form is missing
//   A form is judged file by file and takes the worst state of its files. Forms and pictures the
//   host lacks are not listed (Fnd_Gen_InstallerItems lists missing forms), and files in the
//   host's form folder that the archive does not carry are ignored, as is README.txt, which is
//   not a picture. Reads only; nothing is
//   written. Returns an empty collection in a binary host, or when the archive or the hash list
//   is missing or unreadable. Both folders default to the host's Sources/Forms and Resources.

// Access: Private

// Parameters:
//   $formsFolder_folder     : 4D.Folder : The folder holding the host's forms (optional, default the host's Sources/Forms)
//   $resourcesFolder_folder : 4D.Folder : The host's Resources folder (optional, default the host's)

// Returns:
//   $states_c : Collection : Objects with kind, name and state

// Created by Wayne Stewart (Claude) on 2026-11-18
// ----------------------------------------------------

#DECLARE($formsFolder_folder : 4D.Folder; $resourcesFolder_folder : 4D.Folder)->$states_c : Collection

var $numberOfParameters_i; $index_i : Integer
var $oldHandler_t; $hash_t; $state_t : Text
var $zip_file; $json_file; $host_file; $archive_file : 4D.File
var $archive_o : 4D.ZipArchive
var $hashes_o : Object
var $formFolder_folder : 4D.Folder

$states_c:=New collection
$numberOfParameters_i:=Count parameters

If ($numberOfParameters_i<1)
	$formsFolder_folder:=Folder("/PROJECT/"; *).folder("Sources/Forms")
End if

If ($numberOfParameters_i<2)
	$resourcesFolder_folder:=Folder("/RESOURCES/"; *)
End if

$zip_file:=File("/RESOURCES/Fnd_Shell_Installer/HostForms.zip")
$json_file:=File("/RESOURCES/Fnd_Shell_Installer/HostFormHashes.json")

If ($formsFolder_folder.exists && $zip_file.exists && $json_file.exists)
	$oldHandler_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	$hashes_o:=JSON Parse($json_file.getText("UTF-8"))
	$archive_o:=ZIP Read archive($zip_file)
	ON ERR CALL($oldHandler_t)

	If (($hashes_o#Null) && ($archive_o#Null))

		For each ($formFolder_folder; $archive_o.root.folder("Forms").folders())

			If ($formsFolder_folder.folder($formFolder_folder.name).exists)
				$state_t:="current"

				For each ($archive_file; $formFolder_folder.files(fk recursive))
					// An archive path is Forms/<form>/..., which is also the key in the hash list
					$host_file:=$formsFolder_folder.file(Substring($archive_file.path; 7))
					$hash_t:=Fnd_Gen_HostFileHash($host_file)
					$index_i:=-1

					If (($hash_t#"") && ($hashes_o[$archive_file.path]#Null))
						$index_i:=$hashes_o[$archive_file.path].indexOf($hash_t)
					End if

					Case of
						: ($index_i<0)
							$state_t:="edited"  // Missing, or matches no version shipped

						: (($index_i>0) && ($state_t="current"))
							$state_t:="superseded"
					End case

				End for each

				$states_c.push(New object("kind"; "form"; "name"; $formFolder_folder.name; "state"; $state_t))
			End if

		End for each

		For each ($archive_file; $archive_o.root.folder("Resources").files(fk recursive))
			$host_file:=$resourcesFolder_folder.file(Substring($archive_file.path; 11))

			If ($host_file.exists && ($archive_file.fullName#"README.txt"))
				$hash_t:=Fnd_Gen_HostFileHash($host_file)
				$index_i:=-1

				If ($hashes_o[$archive_file.path]#Null)
					$index_i:=$hashes_o[$archive_file.path].indexOf($hash_t)
				End if

				Case of
					: ($index_i<0)
						$state_t:="edited"

					: ($index_i=0)
						$state_t:="current"

					Else
						$state_t:="superseded"
				End case

				$states_c.push(New object("kind"; "picture"; "name"; Substring($archive_file.path; 11); "state"; $state_t))
			End if

		End for each

	End if
End if
