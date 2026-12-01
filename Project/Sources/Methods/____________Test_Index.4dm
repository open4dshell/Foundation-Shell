//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: ____________Test_Index

// The register of this project's test methods, and a check on it.
// Run it from the IDE: the full report goes on the pasteboard, then an
// ALERT shows the summary. It is not a test and Fnd_FCS_TestRunner does not
// collect it: it stops for the ALERT.

// The report lists
//   - each registered test, with its status and what it covers
//   - registered tests whose method no longer exists
//   - methods with "test" in the name that aren't registered

// Rules (machine-wide copy in ~/.claude/CLAUDE.md, "4D test methods"):
//   - A new test method gets an entry here in the same commit.
//   - A test that's no longer relevant is deleted together with its entry.
//   - status "active"   = keep and run it
//     status "scratch"  = deliberate scratch pad for trial code or snippets;
//                         keep it, even when empty
//     status "review"   = may be stale: keep, fix or delete it
//     status "notATest" = has "test" in its name but isn't a test

// Interpreted mode only (METHOD GET NAMES).

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-11, from the copy in 4Vet
// ----------------------------------------------------

var $report_t; $name_t; $line_t : Text
var $tests_c; $known_c; $missing_c; $unregistered_c; $section_c : Collection
var $test_o : Object
var $status_t : Text
var $i : Integer
ARRAY TEXT($names_at; 0)
ARRAY TEXT($one_at; 0)

//mark:  --- the register
$tests_c:=[\
{method: "Test_Fnd_Bttn"; status: "active"; jira: "FND-35"; covers: "Fnd_Bttn as it stands: styles, icon and picture lookup, the alternative picture path and its fallback (FND-101)"}; \
{method: "Test_Fnd_Data"; status: "active"; jira: "FND-35"; covers: "Fnd_Data: every public method"}; \
{method: "Test_Fnd_Date"; status: "active"; jira: ""; covers: "Fnd_Date: every method that can be driven without a form"}; \
{method: "Test_Fnd_Dlg"; status: "active"; jira: "FND-95"; covers: "Fnd_Dlg_SetClickToCopy: on, off, and the setting surviving a rebuild of Fnd.Dlg; no dialog is opened"}; \
{method: "Test_Fnd_FCS"; status: "active"; jira: "FND-34"; covers: "Fnd_FCS_VersionCapabilities: version decode, including the hex R number that makes 20 R10 20A0"}; \
{method: "Test_Fnd_FCS_OnValConvert"; status: "active"; jira: ""; covers: "The On Validate converter's text functions"}; \
{method: "Test_Fnd_FCS_Sanity"; status: "active"; jira: ""; covers: "The sanity check: Fnd_FCS_SanityCheck, its checks and Fnd_FCS_SanityEventMap"}; \
{method: "Test_Fnd_File"; status: "active"; jira: ""; covers: "Fnd_File: all five methods"}; \
{method: "Test_Fnd_Gen"; status: "active"; jira: "FND-53"; covers: "Fnd_Gen bug-alert policy layer and the UI-worker resolver; the state on Storage.Fnd.Gen"}; \
{method: "Test_Fnd_Gen_Diff"; status: "active"; jira: ""; covers: "The diff engine: Fnd_Gen_DiffLines, Fnd_Gen_DiffMerge3, Fnd_Gen_DiffHtml and Fnd_Gen_DiffMergeHtml"}; \
{method: "Test_Fnd_Gen_Hook"; status: "active"; jira: ""; covers: "The installer's hook update logic: normalising, template matching, the offer per hook"}; \
{method: "Test_Fnd_IO_Routes"; status: "active"; jira: ""; covers: "The input form routes: Fnd_IO_RouteClassify, Fnd_IO_StripComments and their kin"}; \
{method: "Test_Fnd_Incl"; status: "active"; jira: ""; covers: "Fnd_Incl: what needs no window"}; \
{method: "Test_Fnd_List"; status: "active"; jira: "FND-35"; covers: "Fnd_List without a host: the session state on Storage.Fnd.List"}; \
{method: "Test_Fnd_Loc"; status: "active"; jira: "FND-35"; covers: "Fnd_Loc string cache on Storage.Fnd.Loc and the current language"}; \
{method: "Test_Fnd_Log"; status: "active"; jira: "FND-26"; covers: "Fnd_Log: compatibility, override levels, routing, workers and batching"}; \
{method: "Test_Fnd_Menu"; status: "active"; jira: "FND-35"; covers: "Fnd_Menu: the menu bar on Storage.Fnd.Menu, the seven menus and their item numbers"}; \
{method: "Test_Fnd_Msg"; status: "active"; jira: "FND-35"; covers: "Fnd_Msg: parameter packing and the message queue on Storage.Fnd.Msg"}; \
{method: "Test_Fnd_Nav"; status: "active"; jira: "FND-35"; covers: "Fnd_Nav: the button list on Storage.Fnd.Nav.buttons; opens no palette"}; \
{method: "Test_Fnd_Out"; status: "active"; jira: "FND-70"; covers: "Fnd_Out characterisation: columns, selection, View Options, search, the ORDA optimization context"}; \
{method: "Test_Fnd_Pref"; status: "active"; jira: "FND-52"; covers: "Fnd_Pref: every method that can be driven without a form; the JSON store"}; \
{method: "Test_Fnd_Pswd"; status: "active"; jira: ""; covers: "Fnd_Pswd: every method that can be driven without a form"}; \
{method: "Test_Fnd_Reg"; status: "active"; jira: "FND-35"; covers: "Fnd_Reg without a host: the settings and the feature table on Storage.Fnd.Reg"}; \
{method: "Test_Fnd_SqNo"; status: "active"; jira: "FND-35"; covers: "Fnd_SqNo without the host's [Fnd_SqNo] table: the Distributor's mailbox on Storage.Fnd.SqNo"}; \
{method: "Test_Fnd_Text"; status: "active"; jira: "FND-35"; covers: "Fnd_Text: every public method; MD5 and Base64 against the built-ins"}; \
{method: "Test_Fnd_Tlbr"; status: "active"; jira: "FND-103"; covers: "Fnd_Tlbr: the button stack behind Button_Add and its family; the composed picture array"}; \
{method: "Test_Fnd_VS"; status: "active"; jira: "FND-35"; covers: "Fnd_VS: the virtual structure on Storage.Fnd.VS.tables"}; \
{method: "Test_Fnd_Wnd"; status: "active"; jira: "FND-54"; covers: "Fnd_Wnd: the window registry on Storage.Fnd.Wnd, the cascade slots and registration"}; \
{method: "Fnd_Log_TestAssert"; status: "notATest"; jira: "FND-26"; covers: "Assertion helper for Test_Fnd_Log. Renamed from Test_Fnd_Log_Assert so Fnd_FCS_TestRunner no longer collects it and records its empty failure"}; \
{method: "Fnd_Test_Assert"; status: "notATest"; jira: ""; covers: "Harness: records one assertion"}; \
{method: "Fnd_Test_End"; status: "notATest"; jira: ""; covers: "Harness: closes a test method and writes the tally"}; \
{method: "Fnd_Test_IsRunning"; status: "notATest"; jira: ""; covers: "Harness: True while a test run is open"}; \
{method: "Fnd_FCS_TestAssert"; status: "notATest"; jira: ""; covers: "Fnd_FCS harness: the portable copy of Fnd_Test_Assert"}; \
{method: "Fnd_FCS_TestEnd"; status: "notATest"; jira: ""; covers: "Fnd_FCS harness: the portable copy of Fnd_Test_End"}; \
{method: "Fnd_FCS_TestRunner"; status: "notATest"; jira: ""; covers: "Fnd_FCS headless test runner"}; \
{method: "Fnd_FCS_TestRunnerOnErr"; status: "notATest"; jira: ""; covers: "Fnd_FCS test runner error handler"}; \
{method: "Fnd_List_UpdateStructureLists"; status: "notATest"; jira: ""; covers: "\"UpdateStructure\" contains \"test\""}; \
{method: "____________Test_Index2"; status: "notATest"; jira: ""; covers: "Wayne's live listing of test methods (never run it)"}]

//mark:  --- check it against the project
$known_c:=$tests_c.extract("method")
$known_c.push(Current method name)

$missing_c:=[]
For each ($test_o; $tests_c)
	METHOD GET NAMES($one_at; $test_o.method)
	If (Size of array($one_at)=0)
		$missing_c.push($test_o.method)
	End if
End for each

$unregistered_c:=[]
METHOD GET NAMES($names_at; "@test@")
For ($i; 1; Size of array($names_at))
	If ($known_c.indexOf($names_at{$i})=-1)
		$unregistered_c.push($names_at{$i})
	End if
End for

//mark:  --- report
$report_t:="Test index: "+String($tests_c.query("status = :1"; "active").length)+" active, "+\
String($tests_c.query("status = :1"; "scratch").length)+" scratch, "+\
String($tests_c.query("status = :1"; "review").length)+" to review, "+\
String($missing_c.length)+" missing, "+\
String($unregistered_c.length)+" not registered"

For each ($status_t; ["active"; "scratch"; "review"])
	$section_c:=$tests_c.query("status = :1"; $status_t)
	$report_t+=(Char(13)*2)+Uppercase($status_t)
	For each ($test_o; $section_c)
		$line_t:=Char(13)+"  "+$test_o.method
		If ($test_o.jira#"")
			$line_t+=" ["+$test_o.jira+"]"
		End if
		$report_t+=$line_t+" - "+$test_o.covers
	End for each
End for each

If ($missing_c.length>0)
	$report_t+=(Char(13)*2)+"REGISTERED BUT MISSING (delete the entry)"+Char(13)+"  "+$missing_c.join(Char(13)+"  ")
End if

If ($unregistered_c.length>0)
	$report_t+=(Char(13)*2)+"NOT REGISTERED (add an entry)"+Char(13)+"  "+$unregistered_c.join(Char(13)+"  ")
End if

SET TEXT TO PASTEBOARD($report_t)
ALERT(Substring($report_t; 1; Position(Char(13); $report_t+Char(13))-1)+Char(13)+"The full report is on the pasteboard.")
