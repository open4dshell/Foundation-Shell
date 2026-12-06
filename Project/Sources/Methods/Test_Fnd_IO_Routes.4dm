//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_IO_Routes

// Unit tests for the input form routes: Fnd_IO_RouteClassify, Fnd_IO_StripComments,
//   Fnd_IO_UseDialog and Fnd_IO_KeepPage.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

var $cr_t; $code_t; $keyA_t; $keyB_t; $tableKey_t : Text
var $table_ptr; $nil_ptr : Pointer
var $savedHost_v; $savedTable_v; $savedNil_v; $savedKeep_v : Variant
var $savedKeepTables_o; $savedKeepForms_o : Object

$cr_t:=Char(Carriage return)
$table_ptr:=->[Fnd_Pref]
$keyA_t:=String(Table($table_ptr))+"/zztestroutes_a"
$keyB_t:=String(Table($table_ptr))+"/zztestroutes_b"

//MARK:- Fnd_IO_RouteClassify
$code_t:="Case of "+$cr_t+"\t: (Form event code=On Load)"+$cr_t+"\t\tALL RECORDS([MyTable])"+$cr_t+"End case "
Fnd_Test_Assert(Fnd_IO_RouteClassify($code_t)="dialog"; "code without On Validate should be dialog but is "+Fnd_IO_RouteClassify($code_t))

$code_t:="Case of "+$cr_t+"\t: (Form event code=On Validate)"+$cr_t+"\t\tFnd_Hook_IO_OnValidate(Current form table; Current form name)"+$cr_t+"End case "
Fnd_Test_Assert(Fnd_IO_RouteClassify($code_t)="dialog"; "On Validate calling the hook should be dialog but is "+Fnd_IO_RouteClassify($code_t))

$code_t:="Case of "+$cr_t+"\t: (Form event code=On Validate)"+$cr_t+"\t\t[MyTable]Modified:=Current date"+$cr_t+"End case "
Fnd_Test_Assert(Fnd_IO_RouteClassify($code_t)="modify"; "On Validate without the hook should be modify but is "+Fnd_IO_RouteClassify($code_t))

$code_t:="Case of "+$cr_t+"\t: (Form event code=On Validate:K2:3)"+$cr_t+"\t\t[MyTable]Modified:=Current date"+$cr_t+"End case "
Fnd_Test_Assert(Fnd_IO_RouteClassify($code_t)="modify"; "tokenised On Validate:K2:3 should be modify but is "+Fnd_IO_RouteClassify($code_t))

$code_t:="ALL RECORDS([MyTable])  // On Validate is handled elsewhere"+$cr_t+"// : (Form event code=On Validate)"+$cr_t+"$x:=1"
Fnd_Test_Assert(Fnd_IO_RouteClassify($code_t)="dialog"; "On Validate only in // comments should be dialog but is "+Fnd_IO_RouteClassify($code_t))

$code_t:="/* Case of "+$cr_t+"\t: (Form event code=On Validate)"+$cr_t+"End case */"+$cr_t+"$x:=1 /* On Validate */ +2"
Fnd_Test_Assert(Fnd_IO_RouteClassify($code_t)="dialog"; "On Validate only in /* */ blocks should be dialog but is "+Fnd_IO_RouteClassify($code_t))

$code_t:="$url_t:=\"http://example.com\""+$cr_t+"If (Form event code=On Validate)"+$cr_t+"End if "
Fnd_Test_Assert(Fnd_IO_RouteClassify($code_t)="modify"; "a // inside a string should not start a comment, so this should be modify but is "+Fnd_IO_RouteClassify($code_t))

$code_t:="// Fnd_Hook_IO_OnValidate(Current form table; Current form name)"+$cr_t+"If (Form event code=On Validate)"+$cr_t+"End if "
Fnd_Test_Assert(Fnd_IO_RouteClassify($code_t)="modify"; "a hook call only in a comment should not count, so this should be modify but is "+Fnd_IO_RouteClassify($code_t))

$code_t:="$result_o:=JSON Validate($form_o; $schema_o)"
Fnd_Test_Assert(Fnd_IO_RouteClassify($code_t)="dialog"; "JSON Validate is not On Validate, so this should be dialog but is "+Fnd_IO_RouteClassify($code_t))

$code_t:="$result_o:=JSON Validate:C1456($form_o; $schema_o)"+$cr_t+"If (Form event code=on validate)"+$cr_t+"End if "
Fnd_Test_Assert(Fnd_IO_RouteClassify($code_t)="modify"; "On Validate beside JSON Validate should be modify but is "+Fnd_IO_RouteClassify($code_t))

Fnd_Test_Assert(Fnd_IO_RouteClassify("// On Validate")="dialog"; "nothing but a comment should be dialog but is "+Fnd_IO_RouteClassify("// On Validate"))

Fnd_Test_Assert(Fnd_IO_RouteClassify("")="dialog"; "no code should be dialog but is "+Fnd_IO_RouteClassify(""))

$code_t:="Case of "+$cr_t+"\t: (Form event code=On Validate)"+$cr_t+"\t\tFnd_Hook_IO_OnValidate"+$cr_t+"End case "
Fnd_Test_Assert(Fnd_IO_RouteClassify($code_t)="dialog"; "a bare hook call should count as calling the hook, so dialog, but is "+Fnd_IO_RouteClassify($code_t))

// Unchanged now that Foundation also calls the hook from On Validate: a form that calls it from its own branch still may open with DIALOG
$code_t:="Case of "+$cr_t+"\t: (Form event code=On Validate)"+$cr_t+"\t\t[MyTable]Modified:=Current date"+$cr_t+"\t\tFnd_Hook_IO_OnValidate"+$cr_t+"End case "
Fnd_Test_Assert(Fnd_IO_RouteClassify($code_t)="dialog"; "own code and a hook call in the branch should still be dialog but is "+Fnd_IO_RouteClassify($code_t))

//MARK:- Fnd_IO_StripComments
$code_t:="a:=1  // one"+$cr_t+"/* two"+$cr_t+"three */b:=\"//x\""+$cr_t+"c"
Fnd_Test_Assert(Split string(Fnd_IO_StripComments($code_t); $cr_t).length=4; "stripping should keep every line, those inside /* */ included")
Fnd_Test_Assert(Position("one"; Fnd_IO_StripComments($code_t))=0; "a // comment should go")
Fnd_Test_Assert(Position("//x"; Fnd_IO_StripComments($code_t))>0; "a // inside a string should stay")
Fnd_Test_Assert(Position("two"; Fnd_IO_StripComments($code_t))=0; "a /* */ comment should go")

//MARK:- Fnd_IO_UseDialog
// The routes are loaded first, so that the seeding below is not replaced by a later load
If (Not(Bool(Storage.Fnd.IO.routesLoaded)))
	Fnd_IO_RoutesLoad
End if

// Saved, so that every Storage value touched here goes back as it was
$tableKey_t:=String(Table($table_ptr))
$savedHost_v:=Storage.Fnd.IO.dialogHost
If (Storage.Fnd.IO.dialogTables#Null)
	$savedTable_v:=Storage.Fnd.IO.dialogTables[$tableKey_t]
	$savedNil_v:=Storage.Fnd.IO.dialogTables["0"]
End if

Use (Storage.Fnd.IO)
	OB REMOVE(Storage.Fnd.IO; "dialogHost")
End use
If (Storage.Fnd.IO.dialogTables#Null)
	Use (Storage.Fnd.IO.dialogTables)
		OB REMOVE(Storage.Fnd.IO.dialogTables; $tableKey_t)
		OB REMOVE(Storage.Fnd.IO.dialogTables; "0")
	End use
End if

Use (Storage.Fnd.IO.routes)
	Storage.Fnd.IO.routes[$keyA_t]:="dialog"  // zzTestRoutes_A: cleared by the scan
	Storage.Fnd.IO.routes[$keyB_t]:="modify"  // zzTestRoutes_B: flagged by the scan
	Storage.Fnd.IO.routes["0/zztestroutes_p"]:="dialog"  // a project form, cleared
End use

// Nothing set
Fnd_Test_Assert(Not(Fnd_IO_UseDialog($table_ptr; "zzTestRoutes_A")); "with nothing set, even a cleared form should answer False")
Fnd_Test_Assert(Not(Fnd_IO_UseDialog); "the database setting should be False when never set")

// The database level
Fnd_Test_Assert(Fnd_IO_UseDialog(True); "setting the database level True should return True")
Fnd_Test_Assert(Fnd_IO_UseDialog; "the database setting should now be True")
Fnd_Test_Assert(Fnd_IO_UseDialog($table_ptr; "zzTestRoutes_A"); "database on and a cleared form should answer True")
Fnd_Test_Assert(Fnd_IO_UseDialog($table_ptr; "ZZTESTROUTES_a"); "form names should not be case-sensitive")
Fnd_Test_Assert(Not(Fnd_IO_UseDialog($table_ptr; "zzTestRoutes_B")); "database on and a flagged form should answer False")
Fnd_Test_Assert(Not(Fnd_IO_UseDialog($table_ptr; "zzTestRoutes_Unknown")); "database on and a form the scan never saw should answer False")

// The table level
Fnd_Test_Assert(Not(Fnd_IO_UseDialog($table_ptr; False)); "setting the table level False should return False")
Fnd_Test_Assert(Not(Fnd_IO_UseDialog($table_ptr; "zzTestRoutes_A")); "table off should beat database on")

Use (Storage.Fnd.IO)
	Storage.Fnd.IO.dialogHost:=False
End use
Fnd_Test_Assert(Fnd_IO_UseDialog($table_ptr; True); "setting the table level True should return True")
Fnd_Test_Assert(Fnd_IO_UseDialog($table_ptr; "zzTestRoutes_A"); "table on and a cleared form should answer True, the database being off")
Fnd_Test_Assert(Not(Fnd_IO_UseDialog($table_ptr; "zzTestRoutes_B")); "table on and a flagged form should answer False")

// The form level
Fnd_Test_Assert(Fnd_IO_UseDialog($table_ptr; "zzTestRoutes_B"; True); "setting a form True should return True")
Fnd_Test_Assert(Fnd_IO_UseDialog($table_ptr; "zzTestRoutes_B"); "a form set True should beat a flagged scan")

Use (Storage.Fnd.IO)
	Storage.Fnd.IO.dialogHost:=True
End use
Fnd_Test_Assert(Not(Fnd_IO_UseDialog($table_ptr; "zzTestRoutes_A"; False)); "setting a form False should return False")
Fnd_Test_Assert(Not(Fnd_IO_UseDialog($table_ptr; "zzTestRoutes_A")); "a form set False should beat table and database on")

// A project form: a nil pointer, table 0
Use (Storage.Fnd.IO)
	Storage.Fnd.IO.dialogHost:=False
End use
Fnd_Test_Assert(Not(Fnd_IO_UseDialog($nil_ptr; "zzTestRoutes_P")); "a project form with nothing set for it should answer False")
Fnd_Test_Assert(Fnd_IO_UseDialog($nil_ptr; True); "setting the project forms' level True should return True")
Fnd_Test_Assert(Bool(Storage.Fnd.IO.dialogTables["0"]); "the project forms' level should be kept under table 0")
Fnd_Test_Assert(Fnd_IO_UseDialog($nil_ptr; "zzTestRoutes_P"); "project forms on and a cleared project form should answer True")
Fnd_Test_Assert(Not(Fnd_IO_UseDialog($nil_ptr; "zzTestRoutes_P"; False)); "setting a project form False should return False")
Fnd_Test_Assert(Storage.Fnd.IO.dialogForms["0/zztestroutes_p"]=False; "a project form's setting should be keyed 0/<form>")
Fnd_Test_Assert(Not(Fnd_IO_UseDialog($nil_ptr; "zzTestRoutes_P")); "a project form set False should answer False")

// Clean up
Use (Storage.Fnd.IO.routes)
	OB REMOVE(Storage.Fnd.IO.routes; $keyA_t)
	OB REMOVE(Storage.Fnd.IO.routes; $keyB_t)
	OB REMOVE(Storage.Fnd.IO.routes; "0/zztestroutes_p")
End use
Use (Storage.Fnd.IO.dialogForms)
	OB REMOVE(Storage.Fnd.IO.dialogForms; $keyA_t)
	OB REMOVE(Storage.Fnd.IO.dialogForms; $keyB_t)
	OB REMOVE(Storage.Fnd.IO.dialogForms; "0/zztestroutes_p")
End use
Use (Storage.Fnd.IO.dialogTables)
	If (Value type($savedTable_v)=Is boolean)
		Storage.Fnd.IO.dialogTables[$tableKey_t]:=$savedTable_v
	Else
		OB REMOVE(Storage.Fnd.IO.dialogTables; $tableKey_t)
	End if
	If (Value type($savedNil_v)=Is boolean)
		Storage.Fnd.IO.dialogTables["0"]:=$savedNil_v
	Else
		OB REMOVE(Storage.Fnd.IO.dialogTables; "0")
	End if
End use
Use (Storage.Fnd.IO)
	If (Value type($savedHost_v)=Is boolean)
		Storage.Fnd.IO.dialogHost:=$savedHost_v
	Else
		OB REMOVE(Storage.Fnd.IO; "dialogHost")
	End if
End use
Fnd_Test_Assert(Not(Fnd_IO_UseDialog($table_ptr; "zzTestRoutes_B")); "after clean-up the form should be unknown again")

//MARK:- Fnd_IO_KeepPage

// Saved as plain copies and put back as new shared objects after the tests
$savedKeep_v:=Storage.Fnd.IO.keepPageHost
If (Storage.Fnd.IO.keepPageTables#Null)
	$savedKeepTables_o:=OB Copy(Storage.Fnd.IO.keepPageTables)
End if
If (Storage.Fnd.IO.keepPageForms#Null)
	$savedKeepForms_o:=OB Copy(Storage.Fnd.IO.keepPageForms)
End if
Use (Storage.Fnd.IO)
	OB REMOVE(Storage.Fnd.IO; "keepPageHost")
	OB REMOVE(Storage.Fnd.IO; "keepPageTables")
	OB REMOVE(Storage.Fnd.IO; "keepPageForms")
End use

// Nothing set
Fnd_Test_Assert(Not(Fnd_IO_KeepPage); "keeping the page should be off when never set")
Fnd_Test_Assert(Not(Fnd_IO_KeepPage($table_ptr; "zzTestKeep_A")); "a form should not keep its page when nothing is set")

// The database level
Fnd_Test_Assert(Fnd_IO_KeepPage(True); "setting the database level True should return True")
Fnd_Test_Assert(Fnd_IO_KeepPage; "the database setting should now read True")
Fnd_Test_Assert(Fnd_IO_KeepPage($table_ptr; "zzTestKeep_A"); "database on: a form with nothing of its own should keep its page")

// The table level
Fnd_Test_Assert(Not(Fnd_IO_KeepPage($table_ptr; False)); "setting the table level False should return False")
Fnd_Test_Assert(Not(Fnd_IO_KeepPage($table_ptr; "zzTestKeep_A")); "table off should beat database on")
Fnd_Test_Assert(Fnd_IO_KeepPage($nil_ptr; "zzTestKeep_P"); "another table, here the project forms, should still follow the database")

// The form level
Fnd_Test_Assert(Fnd_IO_KeepPage($table_ptr; "zzTestKeep_A"; True); "setting a form True should return True")
Fnd_Test_Assert(Fnd_IO_KeepPage($table_ptr; "ZZTESTKEEP_a"); "a form set True should beat table off, whatever the case of its name")
Fnd_Test_Assert(Not(Fnd_IO_KeepPage($table_ptr; "zzTestKeep_B")); "the table's other forms should still follow the table")
Fnd_Test_Assert(Storage.Fnd.IO.keepPageForms[String(Table($table_ptr))+"/zztestkeep_a"]=True; "a form's setting should be keyed <table>/<lowercase form>")

// A project form: a nil pointer, table 0
Fnd_Test_Assert(Not(Fnd_IO_KeepPage($nil_ptr; False)); "setting the project forms' level False should return False")
Fnd_Test_Assert(Storage.Fnd.IO.keepPageTables["0"]=False; "the project forms' level should be kept under table 0")
Fnd_Test_Assert(Not(Fnd_IO_KeepPage($nil_ptr; "zzTestKeep_P")); "project forms off should beat database on")

Use (Storage.Fnd.IO)
	If (Value type($savedKeep_v)=Is boolean)
		Storage.Fnd.IO.keepPageHost:=$savedKeep_v
	Else
		OB REMOVE(Storage.Fnd.IO; "keepPageHost")
	End if
	If ($savedKeepTables_o=Null)
		OB REMOVE(Storage.Fnd.IO; "keepPageTables")
	Else
		Storage.Fnd.IO.keepPageTables:=OB Copy($savedKeepTables_o; ck shared; Storage.Fnd.IO)
	End if
	If ($savedKeepForms_o=Null)
		OB REMOVE(Storage.Fnd.IO; "keepPageForms")
	Else
		Storage.Fnd.IO.keepPageForms:=OB Copy($savedKeepForms_o; ck shared; Storage.Fnd.IO)
	End if
End use

//MARK:- done

Fnd_Test_End
