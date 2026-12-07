//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Obj","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Obj_LoadFromFile (Path to .json file) --> Object

// Description

// Access: Shared

// Parameters: 
//   $Filepath_t : Text : Path to .json file (optional)

// Returns: 
//   $Object_o : Object : The loaded object

// Created by Wayne Stewart (2020-09-21)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($Filepath_t : Text)->$Object_o : Object

var $JSON_t; $CurrentOnErrMethod_t : Text


If (Test path name($Filepath_t)=Is a document)
	$JSON_t:=Document to text($Filepath_t)
	$CurrentOnErrMethod_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	$Object_o:=JSON Parse($JSON_t)
	ON ERR CALL($CurrentOnErrMethod_t)
Else 
	Fnd_Gen_BugAlert(Current method name; "The path does not refer to a document file")
End if 

