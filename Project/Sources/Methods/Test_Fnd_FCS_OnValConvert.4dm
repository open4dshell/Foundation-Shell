//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_FCS_OnValConvert

// Unit tests for the On Validate converter's text functions: Fnd_FCS_OnValIsBranch,
//   Fnd_FCS_OnValExtract, Fnd_FCS_OnValUndeclared, Fnd_FCS_OnValMergeHook,
//   Fnd_FCS_OnValDraft and Fnd_FCS_OnValHandling, and the method paths Fnd_FCS_OnValCases
//   builds. No window, no dialog.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

var $cr_t; $tab_t; $code_t; $expected_t; $hook_t; $merged_t; $stripped_t; $path_t; $tableName_t : Text
var $result_o; $merge_o; $case_o : Object
var $names_c : Collection

$cr_t:=Char(Carriage return)
$tab_t:=Char(Tab)

//MARK:- Fnd_FCS_OnValIsBranch
Fnd_Test_Assert(Fnd_FCS_OnValIsBranch($tab_t+": (Form event code=On Validate)")="branch"; "the plain branch should be a branch")
Fnd_Test_Assert(Fnd_FCS_OnValIsBranch(": (Form event code:C388=On Validate:K2:3)")="branch"; "the tokenised branch should be a branch")
Fnd_Test_Assert(Fnd_FCS_OnValIsBranch("  :  ( Form event code = On Validate )  ")="branch"; "spacing should not matter")
Fnd_Test_Assert(Fnd_FCS_OnValIsBranch(": (Form event=On Validate)")="branch"; "the old Form event spelling should be a branch")
Fnd_Test_Assert(Fnd_FCS_OnValIsBranch(": (On Validate=Form event code)")="branch"; "either way round should be a branch")
Fnd_Test_Assert(Fnd_FCS_OnValIsBranch(": ($event_i=On Validate)")="branch"; "a local holding the event should be a branch")
Fnd_Test_Assert(Fnd_FCS_OnValIsBranch(": (Form event:C1606.code=On Validate)")="branch"; "Form event.code should be a branch")
Fnd_Test_Assert(Fnd_FCS_OnValIsBranch(": ((Form event code=On Validate) | (Form event code=On Load))")="combined"; "two events in one condition should be combined")
Fnd_Test_Assert(Fnd_FCS_OnValIsBranch(": ((Form event code=On Validate) & ($x=1))")="combined"; "an event and a test in one condition should be combined")
Fnd_Test_Assert(Fnd_FCS_OnValIsBranch("If (Form event code=On Validate)")="other"; "an If should be other")

//MARK:- Fnd_FCS_OnValExtract: the clean shape
$code_t:="Case of "+$cr_t+\
$tab_t+": (Form event code=On Load)"+$cr_t+\
$tab_t+$tab_t+"ALL RECORDS([MyTable])"+$cr_t+\
$tab_t+": (Form event code=On Validate)  // save the date"+$cr_t+\
$tab_t+$tab_t+"[MyTable]Modified:=Current date"+$cr_t+\
$tab_t+$tab_t+"$x:=1"+$cr_t+\
$tab_t+$tab_t+$cr_t+\
$tab_t+": (Form event code=On Unload)"+$cr_t+\
$tab_t+$tab_t+"$y:=2"+$cr_t+\
"End case "+$cr_t
$expected_t:="Case of "+$cr_t+\
$tab_t+": (Form event code=On Load)"+$cr_t+\
$tab_t+$tab_t+"ALL RECORDS([MyTable])"+$cr_t+\
$tab_t+": (Form event code=On Unload)"+$cr_t+\
$tab_t+$tab_t+"$y:=2"+$cr_t+\
"End case "+$cr_t
$result_o:=Fnd_FCS_OnValExtract($code_t)
Fnd_Test_Assert($result_o.recognised; "the clean shape should be recognised, but: "+$result_o.reason)
Fnd_Test_Assert($result_o.hookCalls=0; "the clean shape calls no hook, but hookCalls is "+String($result_o.hookCalls))
Fnd_Test_Assert(Compare strings($result_o.body; "[MyTable]Modified:=Current date"+$cr_t+"$x:=1"; sk char codes)=0; "the body should be the two lines, de-indented, but is: "+$result_o.body)
Fnd_Test_Assert(Compare strings($result_o.method; $expected_t; sk char codes)=0; "a middle branch should go with its body and the blank line after it, but the method is: "+$result_o.method)
Fnd_Test_Assert(Fnd_IO_RouteClassify($result_o.method)="dialog"; "the extracted method should classify as dialog but is "+Fnd_IO_RouteClassify($result_o.method))
Fnd_Test_Assert(Fnd_IO_RouteClassify($code_t)="modify"; "the original method should classify as modify")

// LF line ends read the same
$result_o:=Fnd_FCS_OnValExtract(Replace string($code_t; $cr_t; Char(Line feed); *))
Fnd_Test_Assert(Compare strings($result_o.method; $expected_t; sk char codes)=0; "LF line ends should give the same method")

// Tokenised
$code_t:="Case of:C55"+$cr_t+$tab_t+": (Form event code:C388=On Validate:K2:3)"+$cr_t+$tab_t+$tab_t+"[MyTable:1]Modified:2:=Current date:C33"+$cr_t+"End case:C49"
$result_o:=Fnd_FCS_OnValExtract($code_t)
Fnd_Test_Assert($result_o.recognised; "the tokenised shape should be recognised, but: "+$result_o.reason)
Fnd_Test_Assert(Compare strings($result_o.body; "[MyTable:1]Modified:2:=Current date:C33"; sk char codes)=0; "the tokenised body should be moved as it is, but is: "+$result_o.body)

//MARK:- Fnd_FCS_OnValExtract: nested structures, last branch, Else
$code_t:="Case of "+$cr_t+\
$tab_t+": (Form event code=On Validate)"+$cr_t+\
$tab_t+$tab_t+"If ($a=1)"+$cr_t+\
$tab_t+$tab_t+$tab_t+"$b:=2"+$cr_t+\
$tab_t+$tab_t+"Else "+$cr_t+\
$tab_t+$tab_t+$tab_t+"Case of "+$cr_t+\
$tab_t+$tab_t+$tab_t+$tab_t+": ($c=3)"+$cr_t+\
$tab_t+$tab_t+$tab_t+$tab_t+$tab_t+"$d:=4"+$cr_t+\
$tab_t+$tab_t+$tab_t+"End case "+$cr_t+\
"// a comment at the margin"+$cr_t+\
$tab_t+$tab_t+"End if "+$cr_t+\
"End case "
$result_o:=Fnd_FCS_OnValExtract($code_t)
Fnd_Test_Assert($result_o.recognised; "a body with nested If and Case should be recognised, but: "+$result_o.reason)
Fnd_Test_Assert(Split string($result_o.body; $cr_t).length=9; "the body should keep all nine lines, comment included, but has "+String(Split string($result_o.body; $cr_t).length))
Fnd_Test_Assert(Substring($result_o.body; 1; 9)="If ($a=1)"; "the body should start at the If, de-indented, but is: "+$result_o.body)
Fnd_Test_Assert(Length($result_o.method)=0; "the only branch should take its emptied Case with it, leaving nothing, but the method is: "+$result_o.method)

$code_t:="Case of "+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"$a:=1"+$cr_t+$tab_t+"Else "+$cr_t+$tab_t+$tab_t+"$b:=2"+$cr_t+"End case "
$result_o:=Fnd_FCS_OnValExtract($code_t)
Fnd_Test_Assert($result_o.recognised && ($result_o.body="$a:=1"); "a branch followed by Else should end at the Else, body: "+$result_o.body)
$expected_t:="Case of "+$cr_t+$tab_t+"Else "+$cr_t+$tab_t+$tab_t+"$b:=2"+$cr_t+"End case "
Fnd_Test_Assert(Compare strings($result_o.method; $expected_t; sk char codes)=0; "a branch followed by Else should go and the Case with its Else stay, but the method is: "+$result_o.method)

//MARK:- Fnd_FCS_OnValExtract: the branch is removed, first, last or only
$code_t:="Case of "+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"$a:=1"+$cr_t+$tab_t+": (Form event code=On Load)"+$cr_t+$tab_t+$tab_t+"$b:=2"+$cr_t+"End case "
$expected_t:="Case of "+$cr_t+$tab_t+": (Form event code=On Load)"+$cr_t+$tab_t+$tab_t+"$b:=2"+$cr_t+"End case "
$result_o:=Fnd_FCS_OnValExtract($code_t)
Fnd_Test_Assert(Compare strings($result_o.method; $expected_t; sk char codes)=0; "a first branch should go, but the method is: "+$result_o.method)

$code_t:="Case of "+$cr_t+$tab_t+": (Form event code=On Load)"+$cr_t+$tab_t+$tab_t+"$b:=2"+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"$a:=1"+$cr_t+"End case "
$result_o:=Fnd_FCS_OnValExtract($code_t)
Fnd_Test_Assert(Compare strings($result_o.method; $expected_t; sk char codes)=0; "a last branch should go, but the method is: "+$result_o.method)

$code_t:="$x:=0"+$cr_t+"Case of "+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"$a:=1"+$cr_t+"End case "+$cr_t+"$y:=1"
$result_o:=Fnd_FCS_OnValExtract($code_t)
Fnd_Test_Assert(Compare strings($result_o.method; "$x:=0"+$cr_t+"$y:=1"; sk char codes)=0; "the only branch should take its Case with it and leave the code around it, but the method is: "+$result_o.method)
Fnd_Test_Assert($result_o.body="$a:=1"; "the only branch's body should still be moved, but is: "+$result_o.body)

//MARK:- Fnd_FCS_OnValExtract: calls to the hook are not moved
$code_t:="Case of "+$cr_t+$tab_t+": (Form event code=On Load)"+$cr_t+$tab_t+$tab_t+"$b:=2"+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"Fnd_Hook_IO_OnValidate"+$cr_t+"End case "
$result_o:=Fnd_FCS_OnValExtract($code_t)
Fnd_Test_Assert($result_o.recognised && ($result_o.body="") && ($result_o.hookCalls=1); "a body that only calls the hook should leave nothing to move, but body is \""+$result_o.body+"\" and hookCalls "+String($result_o.hookCalls))
Fnd_Test_Assert(Compare strings($result_o.method; $expected_t; sk char codes)=0; "a branch that only calls the hook should go, but the method is: "+$result_o.method)

$code_t:=Replace string($code_t; "Fnd_Hook_IO_OnValidate"; "Fnd_Hook_IO_OnValidate(Current form table; Current form name)  // pass it on"; *)
$result_o:=Fnd_FCS_OnValExtract($code_t)
Fnd_Test_Assert($result_o.recognised && ($result_o.body="") && ($result_o.hookCalls=1); "a body that only calls the hook with parameters should leave nothing to move, but body is \""+$result_o.body+"\" and hookCalls "+String($result_o.hookCalls))
Fnd_Test_Assert(Compare strings($result_o.method; $expected_t; sk char codes)=0; "a branch that only calls the hook with parameters should go, but the method is: "+$result_o.method)

$code_t:="Case of "+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"$a:=1"+$cr_t+$tab_t+$tab_t+"Fnd_Hook_IO_OnValidate"+$cr_t+$tab_t+$tab_t+"$b:=2"+$cr_t+"End case "
$result_o:=Fnd_FCS_OnValExtract($code_t)
Fnd_Test_Assert(Compare strings($result_o.body; "$a:=1"+$cr_t+"$b:=2"; sk char codes)=0; "a body mixing code and a hook call should move the code without the call, but is: "+$result_o.body)
Fnd_Test_Assert($result_o.hookCalls=1; "the mixed body's hook call should be counted, but hookCalls is "+String($result_o.hookCalls))

//MARK:- Fnd_FCS_OnValExtract: shapes not recognised
$code_t:="If (Form event code=On Validate)"+$cr_t+$tab_t+"$a:=1"+$cr_t+"End if "
$result_o:=Fnd_FCS_OnValExtract($code_t)
Fnd_Test_Assert(Not($result_o.recognised) && (Position("outside a Case"; $result_o.reason)>0); "an If test should not be recognised, reason: "+$result_o.reason)
Fnd_Test_Assert($result_o.line="If (Form event code=On Validate)"; "the reason should quote the If line, but quotes "+$result_o.line)
Fnd_Test_Assert(Compare strings($result_o.method; $code_t; sk char codes)=0; "an unrecognised method should come back unchanged")

$code_t:="Case of "+$cr_t+$tab_t+": ((Form event code=On Validate) | (Form event code=On Load))"+$cr_t+$tab_t+$tab_t+"$a:=1"+$cr_t+"End case "
$result_o:=Fnd_FCS_OnValExtract($code_t)
Fnd_Test_Assert(Not($result_o.recognised) && (Position("together"; $result_o.reason)>0); "a combined condition should not be recognised, reason: "+$result_o.reason)
Fnd_Test_Assert(Compare strings($result_o.method; $code_t; sk char codes)=0; "a combined condition's method should come back unchanged")

$code_t:="Case of "+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"$a:=1"+$cr_t+"End case "+$cr_t+"Case of "+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"$b:=1"+$cr_t+"End case "
$result_o:=Fnd_FCS_OnValExtract($code_t)
Fnd_Test_Assert(Not($result_o.recognised) && (Position("More than one"; $result_o.reason)>0); "two branches should not be recognised, reason: "+$result_o.reason)

$result_o:=Fnd_FCS_OnValExtract("$a:=1  // On Validate")
Fnd_Test_Assert(Not($result_o.recognised) && (Position("No Case branch"; $result_o.reason)>0); "no branch should not be recognised, reason: "+$result_o.reason)

//MARK:- Fnd_FCS_OnValUndeclared
$code_t:="var $a : Integer"+$cr_t+"$a:=$b+1"+$cr_t+"C_TEXT($c)"+$cr_t+"$c:=\"$notAVariable\"+$d+$B"+$cr_t+"$table_ptr:=$1  // $inComment"
$names_c:=Fnd_FCS_OnValUndeclared($code_t)
Fnd_Test_Assert($names_c.join(",")="$b,$d"; "the undeclared locals should be $b,$d but are "+$names_c.join(","))
Fnd_Test_Assert(Fnd_FCS_OnValUndeclared("var $x; $y : Text := $z"+$cr_t+"$x:=$y").join(",")="$z"; "var should declare $x and $y and use $z, but gives "+Fnd_FCS_OnValUndeclared("var $x; $y : Text := $z"+$cr_t+"$x:=$y").join(","))

//MARK:- Fnd_FCS_OnValMergeHook: into the template
$hook_t:=Fnd_Gen_HookTemplate("Fnd_Hook_IO_OnValidate")
$merge_o:=Fnd_FCS_OnValMergeHook($hook_t; "Contacts"; "Input"; "[Contacts]Modified:=Current date"+$cr_t+"If (True)"+$cr_t+$tab_t+"$a:=1"+$cr_t+"End if ")
$merged_t:=$merge_o.text
$stripped_t:=Fnd_IO_StripComments($merged_t)
Fnd_Test_Assert(Position(": ($table_ptr=(->[Contacts]))"; $stripped_t)>0; "the merged template should have an active table entry")
Fnd_Test_Assert(Position(": ($formName_t=\"Input\")"; $stripped_t)>0; "the merged template should have an active form entry")
Fnd_Test_Assert(Position($tab_t+$tab_t+$tab_t+$tab_t+"[Contacts]Modified:=Current date"; $merged_t)>0; "the body should sit inside the form entry")
Fnd_Test_Assert(Position($tab_t+$tab_t+$tab_t+$tab_t+$tab_t+"$a:=1"; $merged_t)>0; "the body's own indentation should be kept")
Fnd_Test_Assert(Position("//MARK:- Your code"; $merged_t)<Position(": ($table_ptr=(->[Contacts]))"; $merged_t); "the Case should come after the Your code marker")
Fnd_Test_Assert(Position(": ($table_ptr=(->[Contacts]))"; $merged_t)<Position("//MARK:- End of your code"; $merged_t); "the Case should come before the End of your code marker")
Fnd_Test_Assert(Position("$formName_t:=Current form name"; $merged_t)<Position(": ($table_ptr=(->[Contacts]))"; $merged_t); "the parameter defaults should stay before the Case")
Fnd_Test_Assert(Position("#DECLARE($table_ptr : Pointer; $formName_t : Text)"; $merged_t)>0; "the #DECLARE line should be kept")
Fnd_Test_Assert(Position("// Project Method: Fnd_Hook_IO_OnValidate"; $merged_t)>0; "the header should be kept")
Fnd_Test_Assert(Length($merge_o.note)=0; "a first entry should need no note but has: "+$merge_o.note)
Fnd_Test_Assert(Fnd_IO_RouteClassify($merged_t)="dialog"; "the merged hook should classify as dialog but is "+Fnd_IO_RouteClassify($merged_t))

//MARK:- Fnd_FCS_OnValMergeHook: a hook that already has the table
$merge_o:=Fnd_FCS_OnValMergeHook($merged_t; "Contacts"; "Dialog2"; "$b:=2")
$stripped_t:=Fnd_IO_StripComments($merge_o.text)
Fnd_Test_Assert((Split string($stripped_t; "(->[Contacts]))").length-1)=1; "the table entry should not be repeated")
Fnd_Test_Assert(Position(": ($formName_t=\"Dialog2\")"; $stripped_t)>Position(": ($formName_t=\"Input\")"; $stripped_t); "the new form entry should follow the existing one")
Fnd_Test_Assert(Position("$b:=2"; $stripped_t)>Position(": ($formName_t=\"Dialog2\")"; $stripped_t); "the code should sit under the new form entry")
Fnd_Test_Assert((Split string($stripped_t; "Case of").length-1)=2; "there should still be one outer and one inner Case, but there are "+String(Split string($stripped_t; "Case of").length-1))

// The same form again: the code goes at the end of its entry
$merge_o:=Fnd_FCS_OnValMergeHook($merged_t; "Contacts"; "input"; "$c:=3")
$stripped_t:=Fnd_IO_StripComments($merge_o.text)
Fnd_Test_Assert((Split string($stripped_t; "$formName_t=").length-1)=1; "the form entry should not be repeated (form names are not case-sensitive)")
Fnd_Test_Assert(Position("$c:=3"; $stripped_t)>Position("$a:=1"; $stripped_t); "the code should follow the entry's existing code")
Fnd_Test_Assert(Length($merge_o.note)>0; "adding to an existing form entry should say so")

//MARK:- Fnd_FCS_OnValMergeHook: a hook that has another table, and a project form
$merge_o:=Fnd_FCS_OnValMergeHook($merged_t; "Invoices"; "Input"; "VALIDATE TRANSACTION")
$stripped_t:=Fnd_IO_StripComments($merge_o.text)
Fnd_Test_Assert(Position(": ($table_ptr=(->[Invoices]))"; $stripped_t)>Position(": ($table_ptr=(->[Contacts]))"; $stripped_t); "the new table entry should follow the existing one")
Fnd_Test_Assert(Position("VALIDATE TRANSACTION"; $stripped_t)>Position(": ($table_ptr=(->[Invoices]))"; $stripped_t); "the code should sit under the new table")
Fnd_Test_Assert((Split string($stripped_t; "Case of").length-1)=3; "one outer Case and two inner ones expected, but there are "+String(Split string($stripped_t; "Case of").length-1))

$merge_o:=Fnd_FCS_OnValMergeHook($merged_t; ""; "MyDialog"; "$d:=4")
$stripped_t:=Fnd_IO_StripComments($merge_o.text)
Fnd_Test_Assert(Position(": (Is nil pointer($table_ptr))"; $stripped_t)>Position(": ($table_ptr=(->[Contacts]))"; $stripped_t); "a project form should get an Is nil pointer entry beside the table")
Fnd_Test_Assert(Position(": ($formName_t=\"MyDialog\")"; $stripped_t)>Position(": (Is nil pointer($table_ptr))"; $stripped_t); "the project form's entry should sit under the nil entry")

$merge_o:=Fnd_FCS_OnValMergeHook($merge_o.text; ""; "Other"; "$e:=5")
$stripped_t:=Fnd_IO_StripComments($merge_o.text)
Fnd_Test_Assert((Split string($stripped_t; "Is nil pointer").length-1)=1; "a second project form should reuse the nil entry")

$merge_o:=Fnd_FCS_OnValMergeHook($hook_t; ""; "MyDialog"; "$d:=4")
Fnd_Test_Assert(Position(": (Is nil pointer($table_ptr))"; Fnd_IO_StripComments($merge_o.text))>0; "a project form merged into the template should get the nil entry")

// No markers: after the last line, so after the parameter defaults
$code_t:="#DECLARE($table_ptr : Pointer; $formName_t : Text)"+$cr_t+$cr_t+"If (Count parameters<2)"+$cr_t+$tab_t+"$formName_t:=Current form name"+$cr_t+"End if "+$cr_t
$merge_o:=Fnd_FCS_OnValMergeHook($code_t; "Contacts"; "Input"; "$a:=1")
Fnd_Test_Assert(Position(": ($table_ptr=(->[Contacts]))"; $merge_o.text)>Position("End if"; $merge_o.text); "without markers the Case should follow the existing code")

//MARK:- Fnd_FCS_OnValDraft
$case_o:=New object("kind"; "object"; "table"; 4; "tableName"; "Contacts"; "form"; "Input"; "object"; "btn_ok"; \
"code"; "Case of "+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"$total_r:=$total_r+1"+$cr_t+"End case ")
Fnd_FCS_OnValDraft($case_o; $hook_t)
Fnd_Test_Assert(Position("On Validate"; $case_o.proposedMethod)=0; "the draft method should have no On Validate branch, but is: "+$case_o.proposedMethod)
Fnd_Test_Assert(Position("Foundation now sends On Validate"; $case_o.notes)>0; "the notes should say Foundation sends On Validate to the hook, but are: "+$case_o.notes)
Fnd_Test_Assert(Position("$total_r:=$total_r+1"; $case_o.proposedHook)>0; "the draft hook should hold the code")
Fnd_Test_Assert(Position("$total_r"; $case_o.notes)>0; "the notes should name the undeclared local, but are: "+$case_o.notes)
Fnd_Test_Assert(Position("object method"; $case_o.notes)>0; "the notes should say it is an object method")

$case_o:=New object("kind"; "project"; "table"; 0; "tableName"; ""; "form"; ""; "object"; ""; \
"code"; "Case of "+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"[Contacts]Modified:=Current date"+$cr_t+"End case ")
Fnd_FCS_OnValDraft($case_o; $hook_t)
Fnd_Test_Assert(Position("(->[TABLE?]))"; $case_o.proposedHook)>0; "a project method's entry should use the [TABLE?] placeholder")
Fnd_Test_Assert(Position("\"FORM?\""; $case_o.proposedHook)>0; "a project method's entry should use the \"FORM?\" placeholder")
Fnd_Test_Assert(Position("placeholders"; $case_o.notes)>0; "the notes should mention the placeholders")

// A branch that only calls the hook: nothing to move, the hook as it was
$case_o:=New object("kind"; "form"; "table"; 4; "tableName"; "Contacts"; "form"; "Input"; "object"; ""; \
"code"; "Case of "+$cr_t+$tab_t+": (Form event code=On Load)"+$cr_t+$tab_t+$tab_t+"$b:=2"+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"Fnd_Hook_IO_OnValidate"+$cr_t+"End case ")
Fnd_FCS_OnValDraft($case_o; $hook_t)
Fnd_Test_Assert(Compare strings($case_o.proposedHook; $hook_t; sk char codes)=0; "a branch that only calls the hook should leave the hook unchanged")
Fnd_Test_Assert(Position("nothing to move"; $case_o.notes)>0; "the notes should say there is nothing to move, but are: "+$case_o.notes)
Fnd_Test_Assert((Position("On Validate"; $case_o.proposedMethod)=0) && (Position("$b:=2"; $case_o.proposedMethod)>0); "the branch alone should go from the method, but it is: "+$case_o.proposedMethod)

$case_o.kind:="project"
Fnd_FCS_OnValDraft($case_o; $hook_t)
Fnd_Test_Assert(Compare strings($case_o.proposedHook; $hook_t; sk char codes)=0; "a project method with nothing to move should leave the hook unchanged, without placeholders")

// Code and a hook call: the code moves, the call does not
$case_o:=New object("kind"; "form"; "table"; 4; "tableName"; "Contacts"; "form"; "Input"; "object"; ""; \
"code"; "Case of "+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"[Contacts]Modified:=Current date"+$cr_t+$tab_t+$tab_t+"Fnd_Hook_IO_OnValidate"+$cr_t+"End case ")
Fnd_FCS_OnValDraft($case_o; $hook_t)
Fnd_Test_Assert(Position("[Contacts]Modified:=Current date"; $case_o.proposedHook)>0; "the mixed branch's code should be moved into the hook")
Fnd_Test_Assert(Position("not moved"; $case_o.notes)>0; "the notes should say the hook call is not moved, but are: "+$case_o.notes)
Fnd_Test_Assert(Length($case_o.proposedMethod)=0; "the mixed branch was the method's only Case, so nothing should be left, but it is: "+$case_o.proposedMethod)

$case_o:=New object("kind"; "form"; "table"; 4; "tableName"; "Contacts"; "form"; "Input"; "object"; ""; \
"code"; "If (Form event code=On Validate)"+$cr_t+$tab_t+"$a:=1"+$cr_t+"End if ")
Fnd_FCS_OnValDraft($case_o; $hook_t)
Fnd_Test_Assert(Compare strings($case_o.proposedMethod; $case_o.code; sk char codes)=0; "an unrecognised method should be proposed unchanged")
Fnd_Test_Assert(Compare strings($case_o.proposedHook; $hook_t; sk char codes)=0; "with an unrecognised method the hook should be proposed unchanged")
Fnd_Test_Assert(Position("If (Form event code=On Validate)"; $case_o.notes)>0; "the notes should quote the line, but are: "+$case_o.notes)

//MARK:- Fnd_FCS_OnValHandling (what puts a method in Fnd_FCS_OnValCases' list)
// Fnd_FCS_OnValCases reads the host's sources on disk; the decision it makes per method is this one
Fnd_Test_Assert(Fnd_FCS_OnValHandling("ALL RECORDS([MyTable])")="none"; "code without On Validate should be none")
Fnd_Test_Assert(Fnd_FCS_OnValHandling("$result_o:=JSON Validate($form_o; $schema_o)")="none"; "JSON Validate is not On Validate, so this should be none")
$result_o:=Fnd_FCS_OnValExtract("$result_o:=JSON Validate($form_o; $schema_o)"+$cr_t+"Case of"+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"$x:=1"+$cr_t+"End case")
Fnd_Test_Assert($result_o.recognised; "JSON Validate beside a clean On Validate branch should not stop it being recognised, but the reason is "+$result_o.reason)
Fnd_Test_Assert(Fnd_FCS_OnValHandling("// : (Form event code=On Validate)"+$cr_t+"$x:=1")="none"; "On Validate only in a comment should be none")
Fnd_Test_Assert(Fnd_FCS_OnValHandling("Fnd_Hook_IO_OnValidate(Current form table; Current form name)"+$cr_t+"ACCEPT")="none"; "a direct hook call outside On Validate (a Save button) should be none")
$code_t:="Case of "+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"[MyTable]Modified:=Current date"+$cr_t+"End case "
Fnd_Test_Assert(Fnd_FCS_OnValHandling($code_t)="own"; "On Validate with its own code should be own but is "+Fnd_FCS_OnValHandling($code_t))
$code_t:="Case of "+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"Fnd_Hook_IO_OnValidate"+$cr_t+"End case "
Fnd_Test_Assert(Fnd_FCS_OnValHandling($code_t)="hook"; "a branch calling the hook should be hook, so listed, but is "+Fnd_FCS_OnValHandling($code_t))
$code_t:="Case of "+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"Fnd_Hook_IO_OnValidate(Current form table; Current form name)"+$cr_t+"End case "
Fnd_Test_Assert(Fnd_FCS_OnValHandling($code_t)="hook"; "a branch calling the hook with parameters should be hook but is "+Fnd_FCS_OnValHandling($code_t))
$code_t:="If (Form event code=On Validate)"+$cr_t+$tab_t+"Fnd_Hook_IO_OnValidate"+$cr_t+"End if "
Fnd_Test_Assert(Fnd_FCS_OnValHandling($code_t)="hook"; "an If calling the hook should be hook but is "+Fnd_FCS_OnValHandling($code_t))
$code_t:="Case of "+$cr_t+$tab_t+": (Form event code=On Validate)"+$cr_t+$tab_t+$tab_t+"$a:=1"+$cr_t+$tab_t+": (Form event code=On Clicked)"+$cr_t+$tab_t+$tab_t+"Fnd_Hook_IO_OnValidate"+$cr_t+"End case "
Fnd_Test_Assert(Fnd_FCS_OnValHandling($code_t)="own"; "a hook call in another branch should leave On Validate own but is "+Fnd_FCS_OnValHandling($code_t))

//MARK:- Method paths
// The forms Fnd_FCS_OnValCases builds paths for; 4D does not check that they exist
$tableName_t:=Table name(->[Fnd_Pref])
$path_t:=METHOD Get path(Path table form; [Fnd_Pref]; "Input")
Fnd_Test_Assert($path_t=("[tableForm]/"+$tableName_t+"/Input/{formMethod}"); "a table form method's path is "+$path_t)
$path_t:=METHOD Get path(Path table form; [Fnd_Pref]; "Input"; "btn_ok")
Fnd_Test_Assert($path_t=("[tableForm]/"+$tableName_t+"/Input/btn_ok"); "a table form object method's path is "+$path_t)
$path_t:=METHOD Get path(Path project form; "MyDialog")
Fnd_Test_Assert($path_t="[projectForm]/MyDialog/{formMethod}"; "a project form method's path is "+$path_t)
$path_t:=METHOD Get path(Path project form; "MyDialog"; "btn_ok")
Fnd_Test_Assert($path_t="[projectForm]/MyDialog/btn_ok"; "a project form object method's path is "+$path_t)
$path_t:=METHOD Get path(Path project method; "Fnd_Gen_Init")
Fnd_Test_Assert($path_t="Fnd_Gen_Init"; "a project method's path is "+$path_t)

//MARK:- done

Fnd_Test_End
