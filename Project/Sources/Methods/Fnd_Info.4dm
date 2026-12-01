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

// Access: Shared

// Parameters: 
//   $request_t : Text : Info desired

// Returns: 
//   $reply_t : Text : Response

// Created by Wayne Stewart (Claude) on 2026-11-15
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

var $key_t; $strings_t : Text
var $start_i : Integer
var $strings_file : 4D.File

$reply_t:="Fnd_LabelNotRecognized"

Case of 
	: ($request_t="version")
		$key_t:="CFBundleShortVersionString"
		
	: ($request_t="info")
		$key_t:="CFBundleGetInfoString"
		
	: ($request_t="name")
		$key_t:="CFBundleName"
End case 

If ($key_t#"")  // The build writes these into the Get Info strings; nothing to keep in step by hand
	$reply_t:=""
	$strings_file:=File("/RESOURCES/InfoPlist.strings")  // No * : Foundation's own Resources, not the host's
	
	If ($strings_file.exists)
		$strings_t:=$strings_file.getText()
		$key_t:=$key_t+" = \""
		$start_i:=Position($key_t; $strings_t)
		
		If ($start_i>0)
			$start_i:=$start_i+Length($key_t)
			$reply_t:=Substring($strings_t; $start_i; Position("\""; $strings_t; $start_i)-$start_i)
		End if 
	End if 
End if 
