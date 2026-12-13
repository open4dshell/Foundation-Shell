//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgPageShow ($html_t : Text; $previous_t : Text) --> Text

// Shows a page in the Configurator's web area, the object named cfgWeb of the form in front. The
//   page is written to a file of its own in the temporary folder and opened from there, since on
//   Windows a web area can show a page it is not given as a file only once it has one loaded, and
//   4D recommends a local file on every platform. The file the last call returned is deleted.
//   Returns the new file's path, to be passed on the next call. Call it from the Configurator's
//   form, in its own process.

// Access: Private

// Parameters:
//   $html_t     : Text : The page (see Fnd_Gen_CfgPageHtml)
//   $previous_t : Text : The path the previous call returned (optional)

// Returns:
//   $path_t : Text : The platform path of the file written

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($html_t : Text; $previous_t : Text)->$path_t : Text

var $url_t : Text
var $page_file; $previous_file : 4D.File

$page_file:=Folder(Temporary folder; fk platform path).file("Fnd_Dev_Configurator "+String(Tickcount)+".html")
$page_file.setText($html_t; "UTF-8")
$path_t:=$page_file.platformPath

$url_t:=Convert path system to POSIX($page_file.platformPath; *)

If ($url_t#"/@")  // Windows gives C:/..., which needs the third slash
	$url_t:="/"+$url_t
End if

WA OPEN URL(*; "cfgWeb"; "file://"+$url_t)

If ($previous_t#"")
	$previous_file:=File($previous_t; fk platform path)

	If ($previous_file.exists)
		$previous_file.delete()
	End if
End if
