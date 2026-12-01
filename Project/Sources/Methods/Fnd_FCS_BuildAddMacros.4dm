//%attributes = {"invisible":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_BuildAddMacros ($component_folder : 4D.Folder; $buildSettingsPath_t : Text) --> $ok_b : Boolean

// Copies the Macros v2 folder at the root of the database into a built component,
//   beside Foundation.4DZ, where 4D loads a component's macros: in Contents when the
//   build is a signed bundle, at the top of a flat build. On macOS, when the build
//   is a bundle and the settings ask for a Mac signature, the component is then signed
//   again with the certificate they name, and the signature verified. Alerts and returns False on
//   failure. With no Macros v2 folder there is nothing to do, and it returns True.

// Access: Private

// Parameters:
//   $component_folder : 4D.Folder : The built Foundation.4dbase
//   $buildSettingsPath_t : Text : Platform path of the buildApp-<target>.4DSettings the build used

// Returns:
//   $ok_b : Boolean : True if the macros are in place and the signature verifies

// Created by Wayne Stewart (Claude) on 2026-12-02
// ----------------------------------------------------

#DECLARE($component_folder : 4D.Folder; $buildSettingsPath_t : Text)->$ok_b : Boolean

var $macros_folder; $target_folder; $copied_folder : 4D.Folder
var $file_o : 4D.File
var $settings_t; $certificate_t; $bundle_t; $failure_t : Text
var $worker_o : 4D.SystemWorker
var $pos_i; $len_i : Integer
var $bundle_b : Boolean

ARRAY LONGINT($pos_ai; 0)
ARRAY LONGINT($len_ai; 0)

$macros_folder:=Folder(Get 4D folder(Database folder)+"Macros v2"; fk platform path)
$target_folder:=$component_folder.folder("Contents")
$bundle_b:=$target_folder.exists  // Some targets build a signed bundle (Contents, Info.plist), others a flat folder whose only signed code is the Libraries dylib
If (Not($bundle_b))
	$target_folder:=$component_folder
End if
$failure_t:=""

If ($macros_folder.exists)
	$copied_folder:=$macros_folder.copyTo($target_folder; "Macros v2"; fk overwrite)
	For each ($file_o; $copied_folder.files(fk recursive))  // A Finder .DS_Store would be sealed into the signature
		If ($file_o.fullName=".DS_Store")
			$file_o.delete()
		End if
	End for each

	$settings_t:=Document to text($buildSettingsPath_t)
	If (Is macOS && $bundle_b && Match regex("<MacSignature>True</MacSignature>"; $settings_t; 1; $pos_i; $len_i))

		// BUILD APPLICATION sealed the bundle before the macros arrived, so it is signed
		//   again. Without --deep the nested code (Libraries) keeps its own signature.
		If (Match regex("<MacCertificate>([^<]+)</MacCertificate>"; $settings_t; 1; $pos_ai; $len_ai))
			$certificate_t:=Substring($settings_t; $pos_ai{1}; $len_ai{1})
			$bundle_t:=Convert path system to POSIX($component_folder.platformPath)  // codesign needs a POSIX path; platformPath is HFS on macOS
			If ($bundle_t="@/")
				$bundle_t:=Substring($bundle_t; 1; Length($bundle_t)-1)
			End if

			$worker_o:=4D.SystemWorker.new("/usr/bin/codesign --force --timestamp --options runtime --sign \""+$certificate_t+"\" \""+$bundle_t+"\"")
			$worker_o.wait(300)
			If ($worker_o.terminated && ($worker_o.exitCode=0))  // terminated is False if the wait timed out
				$worker_o:=4D.SystemWorker.new("/usr/bin/codesign --verify --strict \""+$bundle_t+"\"")
				$worker_o.wait(120)
				If (Not($worker_o.terminated) || ($worker_o.exitCode#0))
					$failure_t:="the signature does not verify after adding Macros v2 ("+$worker_o.responseError+")"
				End if
			Else
				$failure_t:="codesign could not sign the component after adding Macros v2 ("+$worker_o.responseError+")"
			End if

		Else
			$failure_t:="the build settings ask for a Mac signature but name no MacCertificate"
		End if
	End if
End if

$ok_b:=($failure_t="")
If (Not($ok_b))
	ALERT("Component Build Failed: "+$failure_t)
End if
