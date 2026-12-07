//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_ToolbarDisplayed --> Boolean

// Returns true if the design toolbar is visible

// Access: Shared

// Returns: 
//   $toolbarIsDisplayed_b : Boolean : Description

// Created by Wayne Stewart (2022-04-26)
// ----------------------------------------------------

#DECLARE()->$toolbarIsDisplayed_b : Boolean

var $Document_t; $path_t : Text
var $position_i : Integer

$path_t:=Get 4D folder(Database folder; *)+"Project"+Folder separator+"Sources"+Folder separator+"settings.4DSettings"

If (Test path name($path_t)=Is a document)
	$Document_t:=Document to text($path_t; "UTF-8")
End if 
$position_i:=Position("display_toolbar=\"false\""; $Document_t)

$toolbarIsDisplayed_b:=($position_i=0)
