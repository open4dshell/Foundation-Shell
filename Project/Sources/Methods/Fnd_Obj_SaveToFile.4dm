//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Obj","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Obj_SaveToFile (Object; File Path {; Pretty Print?})

// Takes an object and writes it to disk
//   as a JSON text document
// NB. will overwrite existing doc, without checking

// Access: Shared

// Parameters:
//   $Object_o : Object : Description
//   $Filepath_t : Text : File path
//   $inUsePrettyPrint_b : Boolean {Optional} : True (default) = Use Pretty Print

// Based on Cannon Smith's Object module
// Created by Wayne Stewart
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($Object_o : Object; $Filepath_t : Text; $inUsePrettyPrint_b : Boolean)

var $UsePrettyPrint_b : Boolean
var $CurrentOnErrMethod_t; $JSONString_t : Text

If (Count parameters>2)
	$UsePrettyPrint_b:=$inUsePrettyPrint_b
Else 
	$UsePrettyPrint_b:=True
End if 

$CurrentOnErrMethod_t:=Method called on error

If ($UsePrettyPrint_b)
	$JSONString_t:=JSON Stringify($Object_o; *)
Else 
	$JSONString_t:=JSON Stringify($Object_o)
End if 

ON ERR CALL("Fnd_Gen_SilentError")

TEXT TO DOCUMENT($Filepath_t; $JSONString_t; "UTF-8")

ON ERR CALL($CurrentOnErrMethod_t)  //Restore previous error handler
