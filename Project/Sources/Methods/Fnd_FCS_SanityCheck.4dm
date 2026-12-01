//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_SanityCheck ({$context_o : Object}) --> Object

// Sweeps the host's forms for what the compiler cannot see: forms against 4D's forms schema
//   ("schema"), events enabled against events handled ("events") and DIALOG-route hazards in
//   table forms ("dialog"). Hosts call it through Fnd_Dev_SanityCheck; the compile-check
//   watcher runs it on {"action": "sanity"}. Needs the host's sources on disk; without them
//   the result holds one note saying so.

// Pass a context to check forms held in memory instead of the host's: an object with forms
//   (as Fnd_FCS_SanityContext returns them) and, optionally, schema and events (as
//   Fnd_FCS_SanitySchema and Fnd_FCS_SanityEventMap return them; each is read when absent).

// Access: Private

// Parameters:
//   $context_o : Object : The forms to check, instead of the host's (optional)

// Returns:
//   $result_o : Object : findings (collection of {check; severity ("error", "warning" or
//      "note"); where; message}, ordered by where, then check, then message), counts
//      ({error; warning; note}), checks (the names of the checks run), forms (number
//      checked), methods (number of form and object methods read) and ms (time taken)

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($context_o : Object)->$result_o : Object

var $start_i : Integer
var $check_t : Text
var $form_o; $found_o : Object
var $checks_c : Collection

$start_i:=Milliseconds

// One entry per check: Fnd_FCS_SanityChk<entry> is run, and reported as the lowercase name
$checks_c:=New collection("Schema"; "Events"; "Dialog")

If (Count parameters=0)
	$context_o:=Fnd_FCS_SanityContext
Else
	If ($context_o.sources=Null)
		$context_o.sources:=True
	End if
End if

If ($context_o.forms=Null)
	$context_o.forms:=New collection
End if

$context_o.findings:=New collection

If (Not(OB Is defined($context_o; "schema")))
	$found_o:=Fnd_FCS_SanitySchema
	$context_o.schema:=$found_o.schema
	$context_o.schemaPath:=$found_o.path
End if

If ($context_o.events=Null)
	$context_o.events:=Fnd_FCS_SanityEventMap($context_o.schema)
End if

$result_o:=New object("findings"; Null; "counts"; Null; "checks"; New collection; "forms"; $context_o.forms.length; "methods"; 0; "ms"; 0)

For each ($form_o; $context_o.forms)
	If ($form_o.objectMethods=Null)
		$form_o.objectMethods:=New object
	End if
	$result_o.methods:=$result_o.methods+Choose(Value type($form_o.formMethod)=Is text; 1; 0)+OB Keys($form_o.objectMethods).length
End for each

If (Bool($context_o.sources))
	For each ($check_t; $checks_c)
		EXECUTE METHOD("Fnd_FCS_SanityChk"+$check_t; *; $context_o)
		$result_o.checks.push(Lowercase($check_t))
	End for each

Else
	$context_o.findings.push(New object("check"; "sources"; "severity"; "note"; "where"; "(host)"; "message"; String($context_o.note)))
End if

$result_o.findings:=$context_o.findings.orderBy("where asc, check asc, message asc")
$result_o.counts:=New object(\
"error"; $result_o.findings.query("severity = :1"; "error").length; \
"warning"; $result_o.findings.query("severity = :1"; "warning").length; \
"note"; $result_o.findings.query("severity = :1"; "note").length)
$result_o.ms:=Milliseconds-$start_i
