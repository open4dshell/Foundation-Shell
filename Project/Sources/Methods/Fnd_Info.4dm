//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// ----------------------------------------------------
// Project Method: Fnd_Info (label) --> Text

// Returns requested information about Foundation as a whole, rather than
//   about one of its modules. See the Fnd_Gen_ComponentInfo method for
//   more information: Fnd_Gen_ComponentInfo("Fnd"; "version")

// Responds to:
//   version: The release version of the component, e.g. 6.0.0-rc.1
//   info: The full Get Info string (version, 4D target, build date)
//   name: "Foundation"
//   build: The build number and commit, e.g. 72 (ab12cd34), or "" for a build
//     with none (development, or a build by hand)

// Access: Shared

// Parameters: 
//   $request_t : Text : Info desired

// Returns: 
//   $reply_t : Text : Response

// Created by Wayne Stewart (Claude) on 2026-11-15
// Wayne Stewart, 2026-12-12 - New "build" request (FND-137)
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

var $key_t; $strings_t; $value_t; $search_t : Text
var $start_i : Integer
var $keys_c; $values_c : Collection
var $strings_file : 4D.File

$reply_t:="Fnd_LabelNotRecognized"
$keys_c:=New collection
$values_c:=New collection

Case of 
	: ($request_t="version")
		$keys_c.push("CFBundleShortVersionString")
		
	: ($request_t="info")
		$keys_c.push("CFBundleGetInfoString")
		
	: ($request_t="name")
		$keys_c.push("CFBundleName")
		
	: ($request_t="build")
		$keys_c.push("CFBundleVersion")
		$keys_c.push("FndBuildCommit")
End case 

If ($keys_c.length>0)  // The build writes these into the Get Info strings; nothing to keep in step by hand
	$reply_t:=""
	$strings_file:=File("/RESOURCES/InfoPlist.strings")  // No * : Foundation's own Resources, not the host's
	
	If ($strings_file.exists)
		$strings_t:=$strings_file.getText()
		
		For each ($key_t; $keys_c)
			$value_t:=""
			$search_t:=$key_t+" = \""
			$start_i:=Position($search_t; $strings_t)
			
			If ($start_i>0)
				$start_i:=$start_i+Length($search_t)
				$value_t:=Substring($strings_t; $start_i; Position("\""; $strings_t; $start_i)-$start_i)
			End if 
			
			$values_c.push($value_t)
		End for each 
		
		If ($request_t="build")  // The number and the commit, or "" when the build carries none
			If (($values_c[0]#"") & ($values_c[1]#""))
				$reply_t:=$values_c[0]+" ("+$values_c[1]+")"
			End if 
		Else 
			$reply_t:=$values_c[0]
		End if 
	End if 
End if 
