//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Gen

// Unit tests for the Fnd_Gen bug-alert policy layer: the UI-worker resolver
//   and the destinations/dismissal/renderer configuration store.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-21
// ----------------------------------------------------

var $worker_v : Variant
var $scratch_folder : 4D.Folder
var $archive_o : 4D.ZipArchive
var $states_c; $forms_c : Collection
var $method_file; $picture_file : 4D.File
var $original_t : Text
var $bytes_x : Blob
var $record_o; $entry_o : Object
var $changes_c : Collection
var $holds_b; $recorded_b; $prefixed_b : Boolean
var $failedBefore_i; $formCount_i : Integer
var $lastMessage_t : Text

//MARK:- resolver default

// Init may already have run in this process, so this only pins the contract:
//   never Null, and either the seeded process name or the fallback text.
$worker_v:=Fnd_Gen_UIWorker
Fnd_Test_Assert($worker_v#Null; "Fnd_Gen_UIWorker should never return Null")
Fnd_Test_Assert((Value type($worker_v)=Is text) || (Value type($worker_v)=Is longint); "Fnd_Gen_UIWorker should return Text or Longint but returned type "+String(Value type($worker_v)))

//MARK:- Storage.Fnd.Gen (FND-35)
Fnd_Gen_Init
Fnd_Test_Assert(Bool(Storage.Fnd.Gen.Initialized); "Storage.Fnd.Gen.Initialized should be True after Fnd_Gen_Init")
Fnd_Test_Assert(Fnd_Gen_ComponentAvailable("Fnd_Gen"); "Fnd_Gen should be an available component")
Fnd_Test_Assert(Not(Fnd_Gen_ComponentAvailable("Fnd_NoSuchModule")); "an unknown component should not be available")
Fnd_Test_Assert(Storage.Fnd.Gen.unavailableComponents.indexOf("Fnd_NoSuchModule")>=0; "an unknown component should be remembered as unavailable")
Fnd_Test_Assert(Not(Fnd_Gen_Quitting); "nothing should be quitting during a test")
Fnd_Test_Assert(Not(Fnd_Gen_QuitNow); "Fnd_Gen_QuitNow should read False during a test")
Fnd_Test_Assert(Value type(Fnd_Gen_RunningInHost)=Is boolean; "Fnd_Gen_RunningInHost should return a Boolean")

//MARK:- Fnd_Gen_HostFileStates (FND-108)
// A scratch "host" in the temporary folder: the archive's own files, so every item starts current
$scratch_folder:=Folder(Temporary folder; fk platform path).folder("Fnd_Gen_HostFileStates")
$scratch_folder.delete(Delete with contents)
$scratch_folder.create()
$archive_o:=ZIP Read archive(File("/RESOURCES/Fnd_Shell_Installer/HostForms.zip"))
$archive_o.root.folder("Forms").copyTo($scratch_folder)
$archive_o.root.folder("Resources").copyTo($scratch_folder)

$states_c:=Fnd_Gen_HostFileStates($scratch_folder.folder("Forms"); $scratch_folder.folder("Resources"))
$formCount_i:=$archive_o.root.folder("Forms").folders().length
Fnd_Test_Assert($states_c.query("kind = :1"; "form").length=$formCount_i; "the scratch host should hold "+String($formCount_i)+" forms but the classifier listed "+String($states_c.query("kind = :1"; "form").length))
Fnd_Test_Assert($states_c.query("kind = :1"; "picture").length>0; "the scratch host should hold pictures but the classifier listed none")
Fnd_Test_Assert($states_c.query("state # :1"; "current").length=0; "an untouched host should be all current but "+String($states_c.query("state # :1"; "current").length)+" were not")

// Fnd_Dev_ToolbarMode's two stored toolbars, and a Fnd_Tlbr_Toolbar switched to the modern one
Fnd_Test_Assert(Fnd_Gen_HostFoldersMatch($scratch_folder.folder("Forms/Fnd_Tlbr_Toolbar"); $scratch_folder.folder("Forms/Fnd_Tlbr_ToolbarClassic")); "Fnd_Tlbr_Toolbar should ship as a copy of Fnd_Tlbr_ToolbarClassic")
Fnd_Test_Assert(Not(Fnd_Gen_HostFoldersMatch($scratch_folder.folder("Forms/Fnd_Tlbr_Toolbar"); $scratch_folder.folder("Forms/Fnd_Tlbr_ToolbarModern"))); "the classic and modern toolbars should differ")
$scratch_folder.folder("Forms/Fnd_Tlbr_Toolbar").delete(Delete with contents)
$scratch_folder.folder("Forms/Fnd_Tlbr_ToolbarModern").copyTo($scratch_folder.folder("Forms"); "Fnd_Tlbr_Toolbar")
$states_c:=Fnd_Gen_HostFileStates($scratch_folder.folder("Forms"); $scratch_folder.folder("Resources"))
Fnd_Test_Assert($states_c.query("kind = :1 AND name = :2"; "form"; "Fnd_Tlbr_Toolbar")[0].state="current"; "a Fnd_Tlbr_Toolbar holding the modern toolbar should be current")

$method_file:=$scratch_folder.file("Forms/Fnd_Out/method.4dm")
$original_t:=$method_file.getText("UTF-8")

// A form file rewritten: that form is edited, the others stay current
$method_file.setText($original_t+"// edited by a developer"; "UTF-8-no-bom"; Document with LF)
$states_c:=Fnd_Gen_HostFileStates($scratch_folder.folder("Forms"); $scratch_folder.folder("Resources"))
Fnd_Test_Assert($states_c.query("kind = :1 AND name = :2"; "form"; "Fnd_Out")[0].state="edited"; "a rewritten form file should make Fnd_Out edited")
Fnd_Test_Assert($states_c.query("kind = :1 AND name # :2 AND state # :3"; "form"; "Fnd_Out"; "current").length=0; "the other forms should stay current")

// Line endings and a byte order mark are not a change
$method_file.setText($original_t; "UTF-8"; Document with CRLF)
$states_c:=Fnd_Gen_HostFileStates($scratch_folder.folder("Forms"); $scratch_folder.folder("Resources"))
Fnd_Test_Assert($states_c.query("state # :1"; "current").length=0; "CRLF line endings and a BOM should still be current but "+String($states_c.query("state # :1"; "current").length)+" were not")
$method_file.setText($original_t; "UTF-8-no-bom"; Document with LF)

// A picture replaced with other bytes
$picture_file:=$scratch_folder.file("Resources/Foundation/Fnd_IO_FirstRec.png")
TEXT TO BLOB("not the picture"; $bytes_x; UTF8 text without length)
$picture_file.setContent($bytes_x)
$states_c:=Fnd_Gen_HostFileStates($scratch_folder.folder("Forms"); $scratch_folder.folder("Resources"))
Fnd_Test_Assert($states_c.query("kind = :1 AND name = :2"; "picture"; "Foundation/Fnd_IO_FirstRec.png")[0].state="edited"; "a replaced picture should be edited")
Fnd_Test_Assert($states_c.query("kind = :1 AND name # :2 AND state # :3"; "picture"; "Foundation/Fnd_IO_FirstRec.png"; "current").length=0; "the other pictures should stay current")

// A form the host lacks is not listed
$scratch_folder.folder("Forms/Fnd_IO_InputForm").delete(Delete with contents)
$states_c:=Fnd_Gen_HostFileStates($scratch_folder.folder("Forms"); $scratch_folder.folder("Resources"))
$forms_c:=$states_c.query("kind = :1"; "form").extract("name")
Fnd_Test_Assert(($forms_c.length=($formCount_i-1)) && ($forms_c.indexOf("Fnd_IO_InputForm")<0); "a form absent from the host should not be listed but the forms were "+$forms_c.join(", "))

// "superseded" needs a file of an earlier release, which the archive cannot provide, so it is
//   not asserted here

$scratch_folder.delete(Delete with contents)

//MARK:- Fnd_Gen_UpdateNoticeDue (FND-108)
Fnd_Test_Assert(Fnd_Gen_UpdateNoticeDue(Null; "6.0.0-beta.4"); "no record: the notice should be due")
$record_o:=New object("lastSeenVersion"; "6.0.0-beta.4"; "notice"; True)
Fnd_Test_Assert(Not(Fnd_Gen_UpdateNoticeDue($record_o; "6.0.0-beta.4")); "same version seen: the notice should not be due")
Fnd_Test_Assert(Fnd_Gen_UpdateNoticeDue($record_o; "6.0.0-beta.5"); "a different version: the notice should be due")
$record_o:=New object("lastSeenVersion"; "6.0.0-beta.3"; "notice"; False)
Fnd_Test_Assert(Not(Fnd_Gen_UpdateNoticeDue($record_o; "6.0.0-beta.4")); "notice False: the notice should never be due")
$record_o:=New object("lastSeenVersion"; "6.0.0-beta.3"; "notice"; True)
Fnd_Test_Assert(Not(Fnd_Gen_UpdateNoticeDue($record_o; "")); "empty version: the notice should not be due")
Fnd_Test_Assert(Not(Fnd_Gen_UpdateNoticeDue(Null; "")); "no record and empty version: the notice should not be due")
$record_o:=New object("lastSeenVersion"; "6.0.0-beta.4"; "notice"; True)
Fnd_Test_Assert(Fnd_Gen_UpdateNoticeDue($record_o; "6.0.0-BETA.4"); "a version differing only in case should count as different")
$record_o:=New object("lastSeenVersion"; "6.0.0-beta.3")
Fnd_Test_Assert(Fnd_Gen_UpdateNoticeDue($record_o; "6.0.0-beta.4"); "a record without notice has not opted out, so the notice should be due")

//MARK:- changes.json (FND-108)
$changes_c:=JSON Parse(File("/RESOURCES/Fnd_Shell_Installer/changes.json").getText("UTF-8"))
Fnd_Test_Assert(($changes_c#Null) && (Value type($changes_c)=Is collection) && ($changes_c.length>0); "changes.json should parse to a non-empty collection")

If (($changes_c#Null) && (Value type($changes_c)=Is collection))

	For each ($entry_o; $changes_c)
		Fnd_Test_Assert(Value type($entry_o.version)=Is text; "every changes.json entry should have a text version")
		Fnd_Test_Assert((Value type($entry_o.items)=Is collection) && ($entry_o.items.length>0); "changes.json entry "+String($entry_o.version)+" should have a non-empty items collection")
	End for each

End if

//MARK:- Fnd_Gen_Assert (FND-122)
$holds_b:=Fnd_Gen_Assert(True; "never reported")
Fnd_Test_Assert($holds_b; "a true condition should return True but returned "+String($holds_b))

$failedBefore_i:=Storage.test.failed
$holds_b:=Fnd_Gen_Assert(False; "deliberate failure")
$lastMessage_t:=String(Storage.test.assertions[Storage.test.assertions.length-1].message)
$recorded_b:=(Storage.test.failed=($failedBefore_i+1))
$prefixed_b:=($lastMessage_t="Test_Fnd_Gen: deliberate failure")

// The deliberate failure is removed from the tally; it still leaves a FAIL line in the Fnd_Test log.
If (Storage.test.failed>$failedBefore_i)
	Use (Storage.test)
		Storage.test.failed:=Storage.test.failed-1
		Storage.test.assertions.pop()
	End use
End if

Fnd_Test_Assert(Not($holds_b); "a false condition should return False but returned "+String($holds_b))
Fnd_Test_Assert($recorded_b; "a false condition should be recorded as one failure; failed went from "+String($failedBefore_i)+" and the recording was "+String($recorded_b))
Fnd_Test_Assert($prefixed_b; "the message should carry the caller prefix, but was '"+$lastMessage_t+"'")

//MARK:- done

Fnd_Test_End
