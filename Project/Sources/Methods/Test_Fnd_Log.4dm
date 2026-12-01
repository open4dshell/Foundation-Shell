//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Log
//
// Focused logging compatibility, override, routing, worker and batching tests.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

var $entry_o; $options_o; $saved_o; $ack_o; $config_o : Object
var $logger_o : cs.log
var $text_o : cs.text
var $label_t; $path_t; $worker_t; $alias_t; $content_t; $name_t : Text
var $start_i : Real
var $before_i : Integer
Fnd_Log_Init
$saved_o:=Fnd_Log_Config
Fnd_Log_TestAssert($saved_o.useBatch; "Batching defaults on")
Fnd_Log_TestAssert($saved_o.flushInterval=9; "Default interval is nine seconds")
$logger_o:=cs.log.new()
$text_o:=cs.text.new()
Fnd_Log_TestAssert($text_o.trim(Char(9)+" hello "+Char(13))="hello"; "Text class trim removes whitespace")
Fnd_Log_TestAssert($text_o.trim(Char(160)+"hello"+Char(160))=(Char(160)+"hello"+Char(160)); "Text class trim preserves NBSP")
Fnd_Log_TestAssert($text_o.trim("")=""; "Text class trim accepts empty text")

Fnd_Log_OverrideLevel(-1; True)
Fnd_Log_OverrideLevel(-2)
Fnd_Log_Enable(False)
$entry_o:=Fnd_Log_Entry(New collection("ordinary"); Null)
Fnd_Log_TestAssert($entry_o=Null; "Disabled ordinary entry suppressed")
$entry_o:=Fnd_Log_Entry(New collection("error"); New object("logLevel"; 4))
Fnd_Log_TestAssert($entry_o=Null; "Inactive override suppresses severity too")
Fnd_Log_OverrideLevel(2; True)
$entry_o:=Fnd_Log_Entry(New collection("warning"); New object("logLevel"; 2))
Fnd_Log_TestAssert($entry_o#Null; "Application warning threshold inherited")
$entry_o:=Fnd_Log_Entry(New collection("info"); New object("logLevel"; 1))
Fnd_Log_TestAssert($entry_o=Null; "Below override suppressed")
$entry_o:=Fnd_Log_Entry(New collection("default"); New object("logLevel"; 0))
Fnd_Log_TestAssert($entry_o=Null; "Default never bypasses disabled")
Fnd_Log_OverrideLevel(-1)
$entry_o:=Fnd_Log_Entry(New collection("error"); New object("logLevel"; 4))
Fnd_Log_TestAssert($entry_o=Null; "Process can disable application override")
Fnd_Log_OverrideLevel(4)
Fnd_Log_TestAssert(Fnd_Log_OverrideLevel=4; "Process overrides application threshold")
Fnd_Log_Enable(True)
$entry_o:=Fnd_Log_Entry(New collection("ordinary"); Null)
Fnd_Log_TestAssert($entry_o#Null; "Enabled writes default regardless of threshold")
Fnd_Log_OverrideLevel(-1; True)
Fnd_Log_OverrideLevel(-2)

$label_t:="FndLogTest_"+Generate UUID
$path_t:=Folder(Temporary folder; fk platform path).platformPath
$options_o:=New object("flushInterval"; 60; "flushEntryLimit"; 1000; "destinations"; 1)
Fnd_Log_DeclareLog($label_t; $label_t+".txt"; $path_t; $options_o; True)
Fnd_Log_UseLog($label_t)
Fnd_Log_TestAssert(Fnd_Log_Label=$label_t; "Named log selected")
Fnd_Log_DeclareLog($label_t; "should-not-replace.txt"; $path_t)
Fnd_Log_TestAssert(Fnd_Log_FileName=($label_t+".txt"); "Redeclaration preserves filename")
$worker_t:=Fnd_Log_WorkerFor($path_t; $label_t+".txt"; True)
Fnd_Log_TestAssert($worker_t#Fnd_Log_Writer; "Dedicated worker assigned")
$alias_t:=Fnd_Log_WorkerFor($path_t; $label_t+".txt"; False)
Fnd_Log_TestAssert($alias_t=$worker_t; "Same physical path retains one writer")
Fnd_Log_TestAssert(Storage.Fnd.Shell.noQuitProcessNames.indexOf($worker_t)>=0; "Dedicated worker excluded from quit sweep")
$entry_o:=Fnd_Log_Entry(New collection("message"; "second"); New object("logLevel"; 4))
Fnd_Log_TestAssert(Position(Char(9)+"error"+Char(9); $entry_o.renderedLine)=0; "Severity column off by default")
Fnd_Log_TestAssert(Length($entry_o.timestamp)=23; "Local timestamp has milliseconds and no UTC suffix")
Fnd_Log_TestAssert(Substring($entry_o.timestamp; 1; 10)=Substring(Fnd_Date_LocalTimestamp; 1; 10); "Local date used")
Fnd_Log_TestAssert($entry_o.destinations=1; "Declaration destination inherited")
$entry_o:=Fnd_Log_Entry(New collection("record"); New object("destinations"; 4))
Fnd_Log_TestAssert($entry_o.destinations=4; "Per-entry record override replaces destination")
Fnd_Log_TestAssert(Fnd_Log_Label=$label_t; "Entry destination leaves selection unchanged")
$entry_o:=Fnd_Log_Entry(New collection("other"); New object("logLabel"; $label_t+"Other"))
Fnd_Log_TestAssert($entry_o.logLabel=($label_t+"Other"); "Unknown entry label gets default declaration")
Fnd_Log_TestAssert(Fnd_Log_Label=$label_t; "One-entry label leaves selection unchanged")

Fnd_Log_AddEntry("batch-one")
$ack_o:=New shared object("done"; False)
CALL WORKER($worker_t; "Fnd_Log_Acknowledge"; $ack_o)
$start_i:=Milliseconds
While (Not($ack_o.done) && ((Milliseconds-$start_i)<5000))
    DELAY PROCESS(Current process; 1)
End while
Fnd_Log_TestAssert($ack_o.done; "Dedicated queue processed entry")
Fnd_Log_TestAssert(Not(File($path_t+$label_t+".txt"; fk platform path).exists); "Batch remains buffered before explicit flush")
Fnd_Log_CloseLog($label_t)
$ack_o:=New shared object("done"; False)
CALL WORKER($worker_t; "Fnd_Log_Acknowledge"; $ack_o)
$start_i:=Milliseconds
While (Not($ack_o.done) && ((Milliseconds-$start_i)<5000))
    DELAY PROCESS(Current process; 1)
End while
Fnd_Log_TestAssert(File($path_t+$label_t+".txt"; fk platform path).exists; "Close flushes dedicated buffer")
$content_t:=File($path_t+$label_t+".txt"; fk platform path).getText()
Fnd_Log_TestAssert(Position("batch-one"; $content_t)>0; "Buffered content persisted")

// Direct worker-local buffers test the remaining trigger paths without timing races.
$entry_o:=Fnd_Log_Entry(New collection("entry-limit"); Null)
$entry_o.file:=$label_t+"Limit.txt"
$entry_o.settings.flushEntryLimit:=1
Fnd_Log_BufferEntry($entry_o)
Fnd_Log_TestAssert(File($path_t+$entry_o.file; fk platform path).exists; "Entry limit flushes")
Fnd_Log_WorkerControl("close"; "")
File($path_t+$entry_o.file; fk platform path).delete()
$entry_o.file:=$label_t+"Chars.txt"
$entry_o.settings.flushEntryLimit:=1000
$entry_o.settings.flushCharLimit:=1
Fnd_Log_BufferEntry($entry_o)
Fnd_Log_TestAssert(File($path_t+$entry_o.file; fk platform path).exists; "Character limit flushes")
Fnd_Log_WorkerControl("close"; "")
File($path_t+$entry_o.file; fk platform path).delete()
$entry_o.file:=$label_t+"Now.txt"
$entry_o.settings.flushCharLimit:=64000
$entry_o.settings.useBatch:=False
Fnd_Log_BufferEntry($entry_o)
Fnd_Log_TestAssert(File($path_t+$entry_o.file; fk platform path).exists; "Batch off writes immediately")
Fnd_Log_WorkerControl("close"; "")
File($path_t+$entry_o.file; fk platform path).delete()
$entry_o.file:=$label_t+"Timer.txt"
$entry_o.settings.useBatch:=True
$entry_o.settings.flushInterval:=0.01
Fnd_Log_BufferEntry($entry_o)
DELAY PROCESS(Current process; 2)
Fnd_Log_FlushBuffers(""; True)
Fnd_Log_TestAssert(File($path_t+$entry_o.file; fk platform path).exists; "Elapsed interval flushes")
Fnd_Log_WorkerControl("close"; "")
File($path_t+$entry_o.file; fk platform path).delete()
File($path_t+$label_t+".txt"; fk platform path).delete()

$config_o:=Fnd_Log_Config(New object("includeSeverity"; True; "includeMachineName"; True))
Fnd_Log_UseLog
$entry_o:=Fnd_Log_Entry(New collection("columns"); New object("logLevel"; 4))
Fnd_Log_TestAssert(Position(Char(9)+"error"+Char(9); $entry_o.renderedLine)>0; "Optional severity rendered")
Fnd_Log_TestAssert(Position(Current machine; $entry_o.renderedLine)>0; "Optional machine rendered")
// Shutdown returns immediately; only this test waits for normal worker completion.
Fnd_Log_UseLog($label_t)
Fnd_Log_AddEntry("shutdown-tail")
Fnd_Log_Shutdown
Fnd_Log_TestAssert(Not(Storage.Fnd.Log.timerActive); "Shutdown stops timer")
$start_i:=Milliseconds
While (Storage.Fnd.Log.workers[$worker_t] && ((Milliseconds-$start_i)<5000))
    DELAY PROCESS(Current process; 1)
End while
Fnd_Log_TestAssert(Storage.Fnd.Log.workers[$worker_t]=False; "Queued shutdown stops dedicated writer")
If (File($path_t+$label_t+".txt"; fk platform path).exists)
    $content_t:=File($path_t+$label_t+".txt"; fk platform path).getText()
    Fnd_Log_TestAssert(Position("shutdown-tail"; $content_t)>0; "Queued shutdown flushes accepted entry")
    File($path_t+$label_t+".txt"; fk platform path).delete()
Else
    Fnd_Log_TestAssert(False; "Queued shutdown creates tail file")
End if
$start_i:=Milliseconds
While (Storage.Fnd.Log.stopping && ((Milliseconds-$start_i)<5000))
    DELAY PROCESS(Current process; 1)
End while
Fnd_Log_TestAssert(Not(Storage.Fnd.Log.stopping); "Shutdown releases stopping once writers end")
Fnd_Log_UseLog($label_t)
Fnd_Log_AddEntry("resume-tail")
Fnd_Log_Flush
$start_i:=Milliseconds
While ((Not(File($path_t+$label_t+".txt"; fk platform path).exists) || (Position("resume-tail"; File($path_t+$label_t+".txt"; fk platform path).getText())=0)) && ((Milliseconds-$start_i)<5000))
    DELAY PROCESS(Current process; 1)
End while
If (File($path_t+$label_t+".txt"; fk platform path).exists)
    Fnd_Log_TestAssert(Position("resume-tail"; File($path_t+$label_t+".txt"; fk platform path).getText())>0; "Logging resumes after shutdown")
Else
    Fnd_Log_TestAssert(False; "Logging resumes after shutdown")
End if
Fnd_Log_Flush
Fnd_Log_Config($saved_o)
Fnd_Log_UseLog($label_t)
Fnd_Log_FileName("direct.txt")
Fnd_Log_TestAssert(Fnd_Log_Label=""; "Direct filename clears label")
Fnd_Log_UseLog($label_t)
Fnd_Log_Path($path_t)
Fnd_Log_TestAssert(Fnd_Log_Label=""; "Direct path clears label")
$logger_o.useLog("")
Fnd_Log_TestAssert($logger_o.label()=""; "Class selection delegates")
Fnd_Log_TestAssert($logger_o.enable(); "Class enable getter retains Boolean")
Fnd_Log_TestAssert(Fnd_Log_LevelError=4; "Generated Error constant loaded")
Fnd_Log_TestAssert(Fnd_Log_OptionDestinations="destinations"; "Generated destination key loaded")
If (ds["Fnd_Log"]=Null)
    Fnd_Log_TestAssert(Position("Fnd_Log_CreateTable"; Fnd_Log_RecordProblem)>0; "Missing-table diagnostic names explicit creation method")
End if
Fnd_Log_UseLog("Fnd_Test")
Fnd_Log_Enable(True)
Fnd_Log_Flush
