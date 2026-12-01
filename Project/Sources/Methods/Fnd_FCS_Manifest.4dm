//%attributes = {"invisible":true,"preemptive":"incapable","folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_Manifest ({$repair_b : Boolean}) --> Text

// Returns the Fnd_FCS module's installation report as JSON: the manifest
// declared below, verified by DevSync_ManifestCheck where that exists.
// Without DevSync, or compiled, the declaration comes back marked
// verified:false, which is the normal answer inside Foundation itself.

// The list is the Fnd_FCS folder, which is the unit devSync pairs by name.
// Fnd_FCS_Local is deliberately absent: it holds what does not travel.

// Access: Private

// Parameters:
//   $repair_b : Boolean : Register declared strays under the module folder (optional)

// Returns:
//   $reply_t : Text : JSON report - see DevSync_ManifestCheck

// Created by Wayne Stewart (Claude) on 2026-08-23
//   Regenerate after membership changes; "requires" is declared by hand and kept.
// ----------------------------------------------------

#DECLARE($repair_b : Boolean)->$reply_t : Text

var $manifest_t; $methodName_t : Text
var $manifest_o; $report_o : Object
var $run_b : Boolean

ARRAY TEXT($methodNames_at; 0)

$manifest_o:=New object
$manifest_o.folder:="Fnd_FCS"
$manifest_o.methods:=New collection(\
"Compiler_Fnd_FCS";  \
"Fnd_FCS_CommandTableUpdate";  \
"Fnd_FCS_CompilationPath";  \
"Fnd_FCS_CompilerCheck";  \
"Fnd_FCS_CompilerCheckOnErr";  \
"Fnd_FCS_ConfirmListExists";  \
"Fnd_FCS_DeleteSyntaxFile";  \
"Fnd_FCS_GetCommandNames";  \
"Fnd_FCS_Info";  \
"Fnd_FCS_Manifest";  \
"Fnd_FCS_ParseParameterLine";  \
"Fnd_FCS_RequestEcho";  \
"Fnd_FCS_ResizeDesignWindows";  \
"Fnd_FCS_SchedRelaunch";  \
"Fnd_FCS_SchedStart";  \
"Fnd_FCS_SchedStop";  \
"Fnd_FCS_TestAssert";  \
"Fnd_FCS_TestEnd";  \
"Fnd_FCS_TestRunner";  \
"Fnd_FCS_TestRunnerOnErr";  \
"Fnd_FCS_VersionCapabilities";  \
"Fnd_FCS_WriteClassDocumentation";  \
"Fnd_FCS_WriteDocumentation";  \
"Fnd_FCS_WriteFailedResult")
$manifest_o.classes:=New collection
$manifest_o.forms:=New collection
$manifest_o.requires:=New collection("Util")

$manifest_t:=JSON Stringify($manifest_o; *)

$run_b:=False

If (Not(Is compiled mode))  // development-time only

	$methodName_t:="DevSync_ManifestCheck"
	METHOD GET NAMES($methodNames_at; $methodName_t; *)  // * means look in the host
	$run_b:=(Find in array($methodNames_at; $methodName_t)#-1)

End if 

If ($run_b)

	// Dispatched by name so a project without DevSync still compiles.
	EXECUTE METHOD("DevSync_ManifestCheck"; $report_o; "Fnd_FCS"; $manifest_t; $repair_b)
	$report_o.verified:=True

Else 

	// Declared but unverified: DevSync absent, or running compiled. The hub's
	//   copy round-trips the JSON through Try(JSON Parse(...)) here. Try is
	//   4D 20 R4 and this has to build on 20.x LTS, and $manifest_o is already
	//   the object, so it is handed over directly.
	$report_o:=New object(\
		"folder"; "Fnd_FCS"; \
		"verified"; False; \
		"note"; "declared but unverified - DevSync_ManifestCheck not available"; \
		"declared"; $manifest_o)

End if 

$reply_t:=JSON Stringify($report_o)
