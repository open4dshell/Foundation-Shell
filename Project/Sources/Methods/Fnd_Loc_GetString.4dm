//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_GetString (module name; internal string{; param 1{; param 2...}}) --> Text

// Gets the localized string based on the internal string or label.  Also replaces any
//   parameters.  For  example, "<<1>>" gets replaced with the first optional parameter,
//   "<<2>>" with the second optional parameter, etc.

// Access: Shared

// Parameters: 
//   $1 : Text : The Foundation module name
//   $2 : Text : The internal string label
//   $3..$n : Text : Replacement strings (optional)

// Returns: 
//   $0 : Text : The localized string

// Created by Dave Batton on Jul 15, 2003
// Modified by Dave Batton on May 21, 2004
//   Now checks for a semaphore before working with the IP arrays.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

// ==== BEGIN COMPILER DECLARATION BLOCK
// ---- 4D 20 R3 and later
#DECLARE($moduleName_t : Text; $internalLabel_t : Text;  ...  : Text)->$localString_t : Text

// ---- 4D 20 R2 and earlier
//C_TEXT($0; $1; $2; ${3})
//var $moduleName_t; $internalLabel_t; $localString_t : Text
//$moduleName_t:=$1
//$internalLabel_t:=$2
//
// ==== END COMPILER DECLARATION BLOCK

var $labelElement_i; $numberOfOptionalParameters_i : Integer
var $module_o : Object
var $string_v : Variant

Fnd_Loc_Init

$localString_t:=""
$numberOfOptionalParameters_i:=Count parameters-2

// The cache is keyed by lowercased module and code, so the lookups stay
//   case-insensitive, as Find in array was.
$module_o:=Storage.Fnd.Loc.modules[Lowercase($moduleName_t)]
If ($module_o=Null)
	Fnd_Gen_RunCooperative("Fnd_Loc_LoadStringList"; $moduleName_t)  // Reads the lists, which is not thread-safe
	$module_o:=Storage.Fnd.Loc.modules[Lowercase($moduleName_t)]
End if 

If ($module_o#Null)
	$string_v:=$module_o[Lowercase($internalLabel_t)]
	
	If ($string_v#Null)
		$localString_t:=String($string_v)
		
		For ($labelElement_i; 1; $numberOfOptionalParameters_i)
			$localString_t:=Replace string($localString_t; "<<"+String($labelElement_i)+">>"; ${$labelElement_i+2})
		End for 
		
	Else 
		// An empty list was reported once, when it loaded. A report per
		//   label would bury that one under one for every label on the form.
		If (OB Keys($module_o).length>0)
			Fnd_Gen_BugAlert2(Current method name; "Unable to find the \""+$internalLabel_t+"\" string for localization.")
		End if 
	End if 
	
Else 
	Fnd_Gen_BugAlert2(Current method name; "Unable to load the \""+$moduleName_t+"\" module strings for localization.")
End if 

return $localString_t
