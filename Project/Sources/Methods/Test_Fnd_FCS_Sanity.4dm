//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_FCS_Sanity

// Unit tests for the sanity check: Fnd_FCS_SanityCheck, its checks, Fnd_FCS_SanityEventMap and
//   Fnd_FCS_SanityEventsTested, on forms built in memory.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

var $cr_t; $where_t; $previous_t : Text
var $i : Integer
var $ordered_b : Boolean
var $events_c; $tested_c; $found_c : Collection
var $found_o; $schema_o; $event_o; $context_o; $result_o; $formP_o; $formT_o; $formT2_o; $formB_o; $formX_o; $formI_o; $formQ_o; $objects_o : Object

$cr_t:=Char(Carriage return)
$found_o:=Fnd_FCS_SanitySchema
$schema_o:=$found_o.schema
$events_c:=Fnd_FCS_SanityEventMap($schema_o)

//MARK:- Fnd_FCS_SanityEventMap
Fnd_Test_Assert($events_c.length=60; "the map should list 60 events but lists "+String($events_c.length))
For each ($event_o; New collection(\
New object("constant"; "On Clicked"; "json"; "onClick"); \
New object("constant"; "On Double Clicked"; "json"; "onDoubleClick"); \
New object("constant"; "On Alternative Click"; "json"; "onAlternateClick"); \
New object("constant"; "On Column Moved"; "json"; "onColumnMove"); \
New object("constant"; "On Row Moved"; "json"; "onRowMove"); \
New object("constant"; "On Menu Selected"; "json"; "onMenuSelect"); \
New object("constant"; "On Validate"; "json"; "onValidate")))
	$found_c:=$events_c.query("constant = :1"; $event_o.constant)
	Fnd_Test_Assert(($found_c.length=1) && ($found_c[0].json=$event_o.json); $event_o.constant+" should map to "+$event_o.json+" but maps to "+(($found_c.length=1) ? $found_c[0].json : "nothing"))
End for each
If ($schema_o#Null)
	Fnd_Test_Assert($events_c.query("json = :1"; "").length=0; "with 4D's schema every event should have a form name, but "+String($events_c.query("json = :1"; "").length)+" have none")
End if

//MARK:- Fnd_FCS_SanityEventsTested
$tested_c:=Fnd_FCS_SanityEventsTested("If (Form event code=On Load)"+$cr_t+"End if"; $events_c)
Fnd_Test_Assert(($tested_c.length=1) && ($tested_c[0]="On Load"); "a plain test should find On Load but finds "+$tested_c.join(", "))

$tested_c:=Fnd_FCS_SanityEventsTested("Case of"+$cr_t+"\t: (Form event code=On Validate:K2:3)"+$cr_t+"End case"; $events_c)
Fnd_Test_Assert($tested_c.indexOf("On Validate")>=0; "a tokenised constant should be found but finds "+$tested_c.join(", "))

$tested_c:=Fnd_FCS_SanityEventsTested("// If (Form event code=On Clicked)"+$cr_t+"/* : (Form event code=On Load) */"+$cr_t+"$x:=1"; $events_c)
Fnd_Test_Assert($tested_c.length=0; "events tested only in comments should not count but finds "+$tested_c.join(", "))

$tested_c:=Fnd_FCS_SanityEventsTested("$event_i:=Form event code"+$cr_t+"Case of"+$cr_t+"\t: ($event_i=On Data Change)"+$cr_t+"End case"; $events_c)
Fnd_Test_Assert($tested_c.indexOf("On Data Change")>=0; "a local compared with a constant should count but finds "+$tested_c.join(", "))

$tested_c:=Fnd_FCS_SanityEventsTested("If (FORM Event.code=On Load Record)"+$cr_t+"End if"; $events_c)
Fnd_Test_Assert(($tested_c.length=1) && ($tested_c[0]="On Load Record"); "On Load Record should not also count as On Load, but finds "+$tested_c.join(", "))

$tested_c:=Fnd_FCS_SanityEventsTested("APPEND TO ARRAY($events_ai; On Clicked)"+$cr_t+"$events_ai{1}:=On Double Clicked"+$cr_t+"If ($name_t=\"On Load\")"+$cr_t+"End if"; $events_c)
Fnd_Test_Assert($tested_c.length=0; "constants passed, assigned or quoted should not count but finds "+$tested_c.join(", "))

$tested_c:=Fnd_FCS_SanityEventsTested("If (On Clicked#Form event code)"+$cr_t+"End if"; $events_c)
Fnd_Test_Assert($tested_c.indexOf("On Clicked")>=0; "a constant before # should count but finds "+$tested_c.join(", "))

//MARK:- Forms in memory
// A project form for the events check
$objects_o:=New object
$objects_o.btnA:=New object("type"; "button"; "method"; "ObjectMethods/btnA.4dm"; "events"; New collection("onClick"))
$objects_o.btnB:=New object("type"; "button"; "method"; "ObjectMethods/btnB.4dm"; "events"; New collection("onClick"))
$objects_o.btnC:=New object("type"; "button"; "method"; "ObjectMethods/btnC.4dm"; "events"; New collection("onClick"; "onDataChange"))
$objects_o.btnD:=New object("type"; "button"; "method"; "ObjectMethods/btnD.4dm"; "events"; New collection("onClick"))
$objects_o.btnE:=New object("type"; "button"; "method"; "ObjectMethods/btnE.4dm"; "events"; New collection("onClick"))
$objects_o.btnF:=New object("type"; "button"; "method"; "ObjectMethods/btnF.4dm"; "events"; New collection("onLoad"))
$formP_o:=New object("table"; 0; "tableName"; ""; "form"; "zzP"; "label"; "zzP (project form)"; "parseError"; ""; "dialogOn"; False; \
"json"; New object("method"; "method.4dm"; "events"; New collection("onLoad"); "pages"; New collection(New object("objects"; New object); New object("objects"; $objects_o))); \
"formMethod"; "Case of"+$cr_t+"\t: (Form event code=On Load)"+$cr_t+"\t: (Form event code=On Validate:K2:3)"+$cr_t+"End case"; \
"objectMethods"; New object(\
"btnA"; "Case of"+$cr_t+"\t: (Form event code=On Clicked)"+$cr_t+"\t: (Form event code=On Double Clicked)"+$cr_t+"End case"; \
"btnB"; "ACCEPT"; \
"btnC"; "If (Form event code=On Clicked)"+$cr_t+"\tACCEPT"+$cr_t+"End if"; \
"btnD"; "// If (Form event code=On Long Click)"+$cr_t+"CANCEL"; \
"btnE"; "If (Form event code=On Timer)"+$cr_t+"End if"; \
"btnF"; "If (Form event code=On Load)"+$cr_t+"End if"; \
"orphan"; "If (Form event code=On Drop)"+$cr_t+"End if"))

// A table form, DIALOG off: a record action, Foundation's own button, an accept, and On Validate without the hook
$objects_o:=New object
$objects_o.navNext:=New object("type"; "button"; "action"; "nextRecord")
$objects_o.Fnd_IO_NextButton_i:=New object("type"; "pictureButton"; "action"; "nextRecord")
$objects_o.btnDelete:=New object("type"; "button"; "action"; "deleteRecord")
$objects_o.btnSave:=New object("type"; "button"; "action"; "accept")
$formT_o:=New object("table"; 1; "tableName"; "T"; "form"; "zzT"; "label"; "[T].zzT"; "parseError"; ""; "dialogOn"; False; \
"json"; New object("method"; "method.4dm"; "events"; New collection("onLoad"; "onValidate"); "pages"; New collection(New object("objects"; New object); New object("objects"; $objects_o))); \
"formMethod"; "If (Form event code=On Validate)"+$cr_t+"\t[T]Modified:=Current date"+$cr_t+"End if"; "objectMethods"; New object)

// A table form, DIALOG on: a record action, and On Validate passed to the hook from its own If
$objects_o:=New object
$objects_o.navFirst:=New object("type"; "button"; "action"; "firstRecord")
$formT2_o:=New object("table"; 1; "tableName"; "T"; "form"; "zzT2"; "label"; "[T].zzT2"; "parseError"; ""; "dialogOn"; True; \
"json"; New object("method"; "method.4dm"; "events"; New collection("onLoad"; "onValidate"); "pages"; New collection(New object("objects"; New object); New object("objects"; $objects_o))); \
"formMethod"; "If (Form event code=On Validate)"+$cr_t+"\tFnd_Hook_IO_OnValidate(Current form table; Current form name)"+$cr_t+"End if"; "objectMethods"; New object)

// A form with event names 4D does not know, on the form and on an object, and one that did not parse
$objects_o:=New object
$objects_o.btnBad:=New object("type"; "button"; "top"; 10; "left"; 10; "width"; 80; "height"; 22; "text"; "Bad"; "events"; New collection("onClicked"))
$formB_o:=New object("table"; 0; "tableName"; ""; "form"; "zzB"; "label"; "zzB (project form)"; "parseError"; ""; "dialogOn"; False; \
"json"; New object("events"; New collection("onBogusEvent"); "pages"; New collection(New object("objects"; New object); New object("objects"; $objects_o))); "formMethod"; Null; "objectMethods"; New object)

// An inherited form: no form method and no events of its own; its object's On Load is the inheriting form's business
$objects_o:=New object
$objects_o.hidden:=New object("type"; "button"; "method"; "ObjectMethods/hidden.4dm"; "events"; New collection("onLoad"))
$formI_o:=New object("table"; 0; "tableName"; ""; "form"; "zzI"; "label"; "zzI (project form)"; "parseError"; ""; "dialogOn"; False; \
"json"; New object("pages"; New collection(New object("objects"; $objects_o))); "formMethod"; Null; \
"objectMethods"; New object("hidden"; "If (Form event code=On Load)"+$cr_t+"End if"))
$formX_o:=New object("table"; 0; "tableName"; ""; "form"; "zzX"; "label"; "zzX (project form)"; "parseError"; "form.4DForm does not parse as a JSON object."; "dialogOn"; False; \
"json"; Null; "formMethod"; Null; "objectMethods"; New object)

$context_o:=New object("forms"; New collection($formX_o; $formT2_o; $formP_o; $formB_o; $formT_o; $formI_o))
$result_o:=Fnd_FCS_SanityCheck($context_o)

//MARK:- Check 2: events
$found_c:=$result_o.findings.query("where = :1 AND check = :2"; "zzP (project form), form method"; "events")
Fnd_Test_Assert(($found_c.length=1) && ($found_c[0].severity="warning") && (Position("On Validate"; $found_c[0].message)>0); "the form method testing On Validate without onValidate should give one warning but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1 AND check = :2"; "zzP (project form), object btnA"; "events")
Fnd_Test_Assert(($found_c.length=1) && ($found_c[0].severity="warning") && (Position("On Double Clicked"; $found_c[0].message)>0); "btnA testing On Double Clicked without onDoubleClick should give one warning but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1"; "zzP (project form), object btnB")
Fnd_Test_Assert($found_c.length=0; "a single-event method with no test should give nothing but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1"; "zzP (project form), object btnC")
Fnd_Test_Assert(($found_c.length=1) && ($found_c[0].severity="note") && (Position("onDataChange"; $found_c[0].message)>0); "btnC enabling onDataChange it never tests should give one note but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1"; "zzP (project form), object btnD")
Fnd_Test_Assert($found_c.length=0; "an event tested only in a comment should give nothing but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1 AND severity = :2"; "zzP (project form), object btnE"; "warning")
Fnd_Test_Assert(($found_c.length=1) && (Position("only to the form method"; $found_c[0].message)>0); "btnE testing On Timer should give one form-only warning but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1"; "zzP (project form), object btnF")
Fnd_Test_Assert($found_c.length=0; "On Load enabled on both object and form should give nothing but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1"; "zzI (project form), object hidden")
Fnd_Test_Assert($found_c.length=0; "On Load in an inherited form's object should give nothing but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1"; "zzP (project form), object orphan")
Fnd_Test_Assert($found_c.length=0; "a method file no object names should give nothing but gives "+String($found_c.length))

//MARK:- Check 3: DIALOG route
$found_c:=$result_o.findings.query("where = :1 AND check = :2"; "[T].zzT"; "dialog")
Fnd_Test_Assert(($found_c.length=1) && ($found_c[0].severity="note") && (Position("Fnd_Dev_ConvertOnValidate"; $found_c[0].message)>0); "On Validate without the hook should give one note but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1"; "[T].zzT, object navNext")
Fnd_Test_Assert(($found_c.length=1) && ($found_c[0].severity="note"); "nextRecord with DIALOG off should give one note but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1"; "[T].zzT, object btnDelete")
Fnd_Test_Assert(($found_c.length=1) && (Position("deleteRecord"; $found_c[0].message)>0); "deleteRecord should give one finding but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1"; "[T].zzT, object Fnd_IO_NextButton_i")
Fnd_Test_Assert($found_c.length=0; "Foundation's own button should be exempt but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1"; "[T].zzT, object btnSave")
Fnd_Test_Assert($found_c.length=0; "accept should give nothing but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1"; "[T].zzT2, object navFirst")
Fnd_Test_Assert(($found_c.length=1) && ($found_c[0].severity="warning"); "firstRecord with DIALOG on should give one warning but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1 AND check = :2"; "[T].zzT2"; "dialog")
Fnd_Test_Assert($found_c.length=0; "On Validate passed to the hook should give no route note but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1 AND check = :2"; "[T].zzT2, form method"; "dialog")
Fnd_Test_Assert(($found_c.length=1) && ($found_c[0].severity="warning") && (Position("runs twice"; $found_c[0].message)>0); "a form method calling the hook from its own On Validate should give one warning but gives "+String($found_c.length))

$found_c:=$result_o.findings.query("where = :1"; "[T].zzT, form method")
Fnd_Test_Assert($found_c.length=0; "On Validate with its own code should give no hook warning but gives "+String($found_c.length))

// A project form, given to the check directly: its On Validate branch calls the hook, a Save button calls it too
$formQ_o:=New object("table"; 0; "tableName"; ""; "form"; "zzQ"; "label"; "zzQ (project form)"; "parseError"; ""; "dialogOn"; False; "json"; Null; \
"formMethod"; "Case of"+$cr_t+"\t: (Form event code=On Load)"+$cr_t+"\t\t$x:=1"+$cr_t+"\t: (Form event code=On Validate)"+$cr_t+"\t\tFnd_Hook_IO_OnValidate"+$cr_t+"End case"; \
"objectMethods"; New object(\
"btnSave"; "Fnd_Hook_IO_OnValidate(Current form table; Current form name)"+$cr_t+"ACCEPT"; \
"btnV"; "Case of"+$cr_t+"\t: (Form event code=On Validate)"+$cr_t+"\t\tFnd_Hook_IO_OnValidate(Current form table; Current form name)"+$cr_t+"End case"))
$context_o:=New object("forms"; New collection($formQ_o); "findings"; New collection)
Fnd_FCS_SanityChkDialog($context_o)

$found_c:=$context_o.findings.query("where = :1"; "zzQ (project form), form method")
Fnd_Test_Assert(($found_c.length=1) && ($found_c[0].severity="note") && ($found_c[0].check="dialog") && (Position("never runs"; $found_c[0].message)>0); "a project form calling the hook from its On Validate branch should give one note but gives "+String($found_c.length))
$found_c:=$context_o.findings.query("where = :1"; "zzQ (project form), object btnV")
Fnd_Test_Assert(($found_c.length=1) && ($found_c[0].severity="note"); "a project form's object method calling the hook from On Validate should give one note but gives "+String($found_c.length))
$found_c:=$context_o.findings.query("where = :1"; "zzQ (project form), object btnSave")
Fnd_Test_Assert($found_c.length=0; "a Save button calling the hook outside On Validate should give nothing but gives "+String($found_c.length))
Fnd_Test_Assert($context_o.findings.length=2; "zzQ should give exactly the two notes but gives "+String($context_o.findings.length))

$found_c:=$result_o.findings.query("check = :1 AND where = :2"; "dialog"; "zzP@")
Fnd_Test_Assert($found_c.length=0; "a project form should not be DIALOG-checked but gives "+String($found_c.length))

//MARK:- Check 1: schema
$found_c:=$result_o.findings.query("where = :1 AND check = :2"; "zzX (project form)"; "schema")
Fnd_Test_Assert(($found_c.length=1) && ($found_c[0].severity="error"); "a form that does not parse should give one error but gives "+String($found_c.length))

If ($schema_o#Null)
	$found_c:=$result_o.findings.query("where = :1 AND check = :2"; "zzB (project form)"; "schema")
	Fnd_Test_Assert(($found_c.length>=1) && ($found_c[0].severity="error"); "an unknown event name should give a schema error but gives "+String($found_c.length))
	$found_c:=$found_c.query("message = :1"; "@btnBad@")
	Fnd_Test_Assert(($found_c.length>=1) && ($found_c.length<=3) && ($found_c.query("message = :1"; "@onClicked@").length>=1); "an object's bad event name should give one to three errors naming it, judged against its own type, but gives "+String($found_c.length)+": "+$found_c.extract("message").join(" | "))
Else
	$found_c:=$result_o.findings.query("where = :1"; "(forms schema)")
	Fnd_Test_Assert($found_c.length=1; "a missing schema should give one note but gives "+String($found_c.length))
End if

//MARK:- The runner
Fnd_Test_Assert($result_o.checks.join(",")="schema,events,dialog"; "the checks run should be schema,events,dialog but are "+$result_o.checks.join(","))
Fnd_Test_Assert($result_o.forms=6; "forms should be 6 but is "+String($result_o.forms))
Fnd_Test_Assert($result_o.methods=11; "methods should be 11 (3 form methods, 8 object methods) but is "+String($result_o.methods))
Fnd_Test_Assert(($result_o.counts.error+$result_o.counts.warning+$result_o.counts.note)=$result_o.findings.length; "the counts should add up to the findings")
Fnd_Test_Assert($result_o.counts.warning=$result_o.findings.query("severity = :1"; "warning").length; "the warning count should match the warnings")

$ordered_b:=True
For ($i; 1; ($result_o.findings.length-1))
	$where_t:=$result_o.findings[$i].where
	$previous_t:=$result_o.findings[$i-1].where
	If (($where_t<$previous_t) || (($where_t=$previous_t) && ($result_o.findings[$i].check<$result_o.findings[$i-1].check)))
		$ordered_b:=False
	End if
End for
Fnd_Test_Assert($ordered_b; "findings should be ordered by where, then check")

$result_o:=Fnd_FCS_SanityCheck(New object("sources"; False; "note"; "No sources."; "forms"; New collection))
Fnd_Test_Assert(($result_o.findings.length=1) && ($result_o.findings[0].severity="note") && ($result_o.checks.length=0); "without sources there should be one note and no check run")

//MARK:- done

Fnd_Test_End
