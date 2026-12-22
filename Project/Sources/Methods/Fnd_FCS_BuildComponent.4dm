//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_BuildComponent {($inVersionNumber_t : Text)} --> Object

// Builds the Foundation component. The version comes from CFBundleShortVersionString
//   in Resources/InfoPlist.json unless a version is passed. The target (20L, 20R, 21L or 21R)
//   is taken from the 4D running the build, which builds with
//   Release/BuildSettings/buildApp-<target>.4DSettings (nothing is built, and nothing
//   rewritten, if that file is missing). The built component is placed in
//   Builds/Components/Foundation-<target>/, a path that stays the same from release to release.
//   The Macros v2 folder is copied into the built component beside Foundation.4DZ.
//   Guide/ and Toolkit/ are copied into Documentation/ for the build and removed after.
//   The project is reloaded from disk and compiled first; a compilation error stops the build.

// Access: Private

// Parameters:
//   $inVersionNumber_t : Text : Version number, overriding InfoPlist.json (optional)

// Returns:
//   $status_o : Object : {success: True if the component was built and staged; path: the platform path of the built Foundation.4dbase, or "" if it was not}

// Created by Wayne Stewart (2021-08-10)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-02 - Copies Macros v2 into the built component and signs it again
// Wayne Stewart, 2026-12-12 - Get Info string and InfoPlist.strings carry the build number and commit when InfoPlist.json has them (FND-137)
// Wayne Stewart, 2026-12-21 - The component carries Guide/ and Toolkit/ in its Documentation folder
// ----------------------------------------------------

#DECLARE($inVersionNumber_t : Text)->$status_o : Object

var $versionNumber_t; $failure_t : Text
var $compile_o : Object
var $built_b : Boolean
var $templatePath_t; $json_t; $date_t; $year_t; $archive_t : Text
var $buildSettingsPath_t; $buildFolderPath_t; $LF; $strings_t : Text
var $applicationVersion_t; $major_t; $token_t; $label_t : Text
var $info_o : Object
var $scratchName_t : Text
var $buildOK_i : Integer
var $scratch_file : 4D.File
var $components_folder; $built_folder; $staged_folder : 4D.Folder

$status_o:=New object("success"; False; "path"; "")

$applicationVersion_t:=Application version  // Characters 1-2 the version, 3 the R number (0 is LTS), 4 the revision
$major_t:=Substring($applicationVersion_t; 1; 2)
$token_t:=$major_t+Choose($applicationVersion_t[[3]]="0"; "L"; "R")
$label_t:="4D "+$major_t+Choose($applicationVersion_t[[3]]="0"; " LTS"; " R")

$templatePath_t:=Get 4D folder(Current resources folder)+"InfoPlist.json"
If (($major_t#"20") && ($major_t#"21"))
	OK:=0
	ALERT("Foundation is built on 4D 20 or 4D 21 only; this is 4D "+$applicationVersion_t+".")
	
Else 
	$buildSettingsPath_t:=Get 4D folder(Database folder)+"Release"+Folder separator+"BuildSettings"+Folder separator+"buildApp-"+$token_t+".4DSettings"
	If (Test path name($buildSettingsPath_t)#Is a document)
		OK:=0
		ALERT("Build settings not found: "+$buildSettingsPath_t)
		
	Else 
		If (Test path name($templatePath_t)=Is a document)
			$LF:=Char(Line feed)
			$json_t:=Document to text($templatePath_t)
			$info_o:=JSON Parse($json_t)
			$date_t:=Fnd_Date_DateAndTimeToISO(Current date)
			$year_t:=Substring($date_t; 1; 4)
			
			$versionNumber_t:=(Count parameters=1) ? $inVersionNumber_t : $info_o.CFBundleShortVersionString
			OK:=1
			
		Else 
			OK:=0
			
		End if 
	End if 
End if 

If (OK=1)
	// Update the json
	$info_o.CFBundleShortVersionString:=$versionNumber_t
	If (String($info_o.CFBundleVersion)#"")  // Stamped into the export by build-headless.sh; absent in a working-tree build
		$info_o.CFBundleGetInfoString:="Foundation "+$versionNumber_t+" build "+String($info_o.CFBundleVersion)+" ("+String($info_o.FndBuildCommit)+")"+" ("+$label_t+"), "+$date_t
	Else 
		$info_o.CFBundleGetInfoString:="Foundation "+$versionNumber_t+" ("+$label_t+"), "+$date_t
	End if 
	$info_o.NSHumanReadableCopyright:="Copyright © 1993–2008 Dave Batton, 2008–2026 Walt Nelson, 2026"\
		+Choose($year_t="2026"; ""; "–"+$year_t)+" Wayne Stewart"
	
	$json_t:=JSON Stringify($info_o; *)
	DELETE DOCUMENT($templatePath_t)
	TEXT TO DOCUMENT($templatePath_t; $json_t; "UTF-8-no-bom"; Document with LF)  // No byte-order mark: strict JSON readers reject one
	
	// Update the .strings document (this is the one used by Get Info)
	$strings_t:="/* Localized versions of Info.plist keys */"+$LF+$LF
	$strings_t:=$strings_t+"CFBundleName = \""+$info_o.CFBundleName+"\";"+$LF
	$strings_t:=$strings_t+"CFBundleShortVersionString = \""+$info_o.CFBundleShortVersionString+"\";"+$LF
	If (String($info_o.CFBundleVersion)#"")
		$strings_t:=$strings_t+"CFBundleVersion = \""+String($info_o.CFBundleVersion)+"\";"+$LF
		$strings_t:=$strings_t+"FndBuildCommit = \""+String($info_o.FndBuildCommit)+"\";"+$LF
	End if 
	$strings_t:=$strings_t+"CFBundleGetInfoString = \""+$info_o.CFBundleGetInfoString+"\";"+$LF
	$strings_t:=$strings_t+"NSHumanReadableCopyright = \""+$info_o.NSHumanReadableCopyright+"\";"
	
	$templatePath_t:=Get 4D folder(Current resources folder)+"InfoPlist.strings"
	
	DELETE DOCUMENT($templatePath_t)
	TEXT TO DOCUMENT($templatePath_t; $strings_t; "UTF-8"; Document with LF)
	
End if 

If (OK=1)  // If any of the previous steps failed OK will be 0
	$buildFolderPath_t:=Get 4D folder(Database folder)+"Builds"+Folder separator+"Components"+Folder separator
	
	Fnd_FCS_WriteDocumentation(""; True; True; True; True)  // Documentation without the private methods; silent, in this process
	For each ($scratchName_t; New collection("schedulerResult.json"; "schedulerRequest.json"))  // Compile-check scratch output must not ship in the component
		$scratch_file:=File(Get 4D folder(Current resources folder)+$scratchName_t; fk platform path)
		If ($scratch_file.exists)
			$scratch_file.delete()
		End if 
	End for each 
	Fnd_FCS_BuildSetAside(False)  // Development material leaves the project; BUILD APPLICATION signs what remains
	Fnd_FCS_BuildAddGuide(False)  // Guide/ and Toolkit/ join Documentation/ for the build
	
	// BUILD APPLICATION reuses the compiled code whenever 4D thinks it current, and source written outside
	//   the IDE does not count as a change: every build from 08:58 to 14:46 on 2026-11-24 shipped 08:58's code.
	RELOAD PROJECT
	DELAY PROCESS(Current process; 30)
	$compile_o:=Compile project
	
	If (Bool($compile_o.success))
		BUILD APPLICATION($buildSettingsPath_t)
		$buildOK_i:=OK
	Else 
		$buildOK_i:=0
		$failure_t:=": compilation failed"
		If ($compile_o#Null)  // Null when Compile project could not run at all
			$failure_t:=$failure_t+" ("+String($compile_o.errors.query("isError = :1"; True).length)+" errors)"
		End if 
	End if 
	
	Fnd_FCS_BuildSetAside(True)  // Runs whether or not the build succeeded
	Fnd_FCS_BuildAddGuide(True)  // The copies in Documentation/ are removed
	OK:=$buildOK_i
	Fnd_FCS_WriteDocumentation(""; True; False; True; True)  // Documentation with every method again; silent, in this process
	
	If (OK=1)
		// Foundation.4dbase keeps its name, which a host needs; the folder around it carries the target only, so DMG Canvas can be scripted against a fixed path
		$components_folder:=Folder($buildFolderPath_t; fk platform path)
		$built_folder:=$components_folder.folder("Foundation.4dbase")
		$staged_folder:=$components_folder.folder("Foundation-"+$token_t)
		If ($built_folder.exists)
			If ($staged_folder.exists)
				$staged_folder.delete(Delete with contents)
			End if 
			$staged_folder.create()
			$built_folder.moveTo($staged_folder)
			$built_b:=$staged_folder.folder("Foundation.4dbase").exists  // Only a component this build produced counts, not the last build's
		End if
		If ($built_b)
			$built_b:=Fnd_FCS_BuildAddMacros($staged_folder.folder("Foundation.4dbase"); $buildSettingsPath_t)  // Alerts its own failure
			If ($built_b)
				$status_o.path:=$staged_folder.folder("Foundation.4dbase").platformPath
				Fnd_Log_AddEntry("Fnd_FCS_BuildComponent"; "Built "+$token_t+" into "+$buildFolderPath_t)  // Silent: a build may run unattended
			End if
		Else
			ALERT("Component Build Failed: BUILD APPLICATION produced no component")
		End if
	Else 
		ALERT("Component Build Failed"+$failure_t)  // Failure still stops for a human
	End if 
	
End if 

$status_o.success:=$built_b