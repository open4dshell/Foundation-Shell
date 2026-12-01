//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_File

// Unit tests for the Fnd_File module — all five methods, in one place.
// Run from the IDE, or headlessly through Fnd_FCS_TestRunner.

// Written before the module is touched, so it pins what the code does today,
// defects included. Where an assertion pins something that is wrong rather than
// merely surprising, the comment above it says so.

// The fixtures are real folders and documents under the temporary folder. They
// are built and checked through 4D.File and 4D.Folder, so the checking does not
// go through the classic commands under test. Everything is removed at the end.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-13
// ----------------------------------------------------

var $sep_t; $temp_t; $root_t; $path_t; $posixPath_t; $result_t : Text
var $oldHandler_t; $zipPath_t : Text
var $root_folder; $sub_folder; $package_folder : 4D.Folder
var $doc_file; $zip_file : 4D.File
var $waited_i : Integer

$sep_t:=Folder separator

$temp_t:=Temporary folder

If (Substring($temp_t; Length($temp_t))#$sep_t)
	$temp_t:=$temp_t+$sep_t
End if

$root_t:=$temp_t+"Fnd_File_Test"
$root_folder:=Folder($root_t; fk platform path)

// A previous run that failed part way leaves the tree behind, so start clean.
If ($root_folder.exists)
	$root_folder.delete(fk recursive)
End if

//MARK:- Fnd_File_FilePathToFileName

// Both splitters scan backwards for Folder separator, which is the *platform*
//   separator — ":" on macOS, "\" on Windows, never "/". The assertions are
//   built from the separator itself so they hold on either platform.

$path_t:="Disk"+$sep_t+"Folder"+$sep_t+"report.txt"

$result_t:=Fnd_File_FilePathToFileName($path_t)
Fnd_Test_Assert($result_t="report.txt"; "should be \"report.txt\" but is \""+$result_t+"\"")

$result_t:=Fnd_File_FilePathToFileName("report.txt")
Fnd_Test_Assert($result_t="report.txt"; "a bare name should come back unchanged but is \""+$result_t+"\"")

$result_t:=Fnd_File_FilePathToFileName("")
Fnd_Test_Assert($result_t=""; "an empty path should come back empty but is \""+$result_t+"\"")

// Nothing follows the last separator, so the name is empty rather than the
//   folder's own name.
$result_t:=Fnd_File_FilePathToFileName("Disk"+$sep_t+"Folder"+$sep_t)
Fnd_Test_Assert($result_t=""; "a path ending in a separator should give an empty name but gives \""+$result_t+"\"")

// A name carrying the separator's other meaning is still split on the last one.
$result_t:=Fnd_File_FilePathToFileName("Disk"+$sep_t+"a"+$sep_t+"b"+$sep_t+"c.txt")
Fnd_Test_Assert($result_t="c.txt"; "should split at the last separator but gives \""+$result_t+"\"")

//MARK:- Fnd_File_FilePathToFolderName

$result_t:=Fnd_File_FilePathToFolderName($path_t)
Fnd_Test_Assert($result_t=("Disk"+$sep_t+"Folder"+$sep_t); "should keep the trailing separator but gives \""+$result_t+"\"")

// No separator to cut at, so the whole input comes back — a bare file name is
//   returned as though it were a folder path.
$result_t:=Fnd_File_FilePathToFolderName("report.txt")
Fnd_Test_Assert($result_t="report.txt"; "a bare name should come back whole but gives \""+$result_t+"\"")

$result_t:=Fnd_File_FilePathToFolderName("")
Fnd_Test_Assert($result_t=""; "an empty path should come back empty but is \""+$result_t+"\"")

// A folder path already ending in a separator is returned unchanged, so the two
//   splitters together do not walk up a level.
$result_t:=Fnd_File_FilePathToFolderName("Disk"+$sep_t+"Folder"+$sep_t)
Fnd_Test_Assert($result_t=("Disk"+$sep_t+"Folder"+$sep_t); "a folder path should come back unchanged but gives \""+$result_t+"\"")

//MARK:- the splitters against a POSIX path

// File.path and Folder.path both return POSIX, so this is the form a modern
//   caller has in hand. Folder separator is never "/", so until the scan folded
//   one onto the other both methods handed the whole path back as though it
//   held no separator at all.

$posixPath_t:="/Users/someone/Documents/report.txt"

$result_t:=Fnd_File_FilePathToFileName($posixPath_t)
Fnd_Test_Assert($result_t="report.txt"; "a POSIX path should give \"report.txt\" but gives \""+$result_t+"\"")

$result_t:=Fnd_File_FilePathToFolderName($posixPath_t)
Fnd_Test_Assert($result_t="/Users/someone/Documents/"; "a POSIX path should give \"/Users/someone/Documents/\" but gives \""+$result_t+"\"")

// The answer is cut from the original, so it keeps the separators the caller
//   used rather than coming back normalised to the platform's.
Fnd_Test_Assert(Position($sep_t; $result_t)=0; "the POSIX answer should carry no platform separator but gives \""+$result_t+"\"")

$result_t:=Fnd_File_FilePathToFileName("/Users/someone/Documents/")
Fnd_Test_Assert($result_t=""; "a POSIX path ending at a separator should give an empty name but gives \""+$result_t+"\"")

// The same, against paths 4D produced rather than paths written out by hand.

$doc_file:=File($root_t+$sep_t+"probe.txt"; fk platform path)

$result_t:=Fnd_File_FilePathToFileName($doc_file.path)
Fnd_Test_Assert($result_t="probe.txt"; "File.path should give \"probe.txt\" but gives \""+$result_t+"\"")

$result_t:=Fnd_File_FilePathToFolderName($doc_file.path)
Fnd_Test_Assert($result_t=$root_folder.path; "File.path should give back Folder.path but gives \""+$result_t+"\" against \""+$root_folder.path+"\"")

// And a platform path still splits the way it always did.
$result_t:=Fnd_File_FilePathToFileName($doc_file.platformPath)
Fnd_Test_Assert($result_t="probe.txt"; "File.platformPath should give \"probe.txt\" but gives \""+$result_t+"\"")

//MARK:- Fnd_File_DeleteEmptyFolder

// A tree of empty folders, given without a trailing separator.

$root_folder.create()
Folder($root_t+$sep_t+"a"; fk platform path).create()
Folder($root_t+$sep_t+"a"+$sep_t+"b"; fk platform path).create()

Fnd_Test_Assert($root_folder.exists; "the fixture should exist before the delete")

Fnd_File_DeleteEmptyFolder($root_t)
Fnd_Test_Assert(Not($root_folder.exists); "a tree of empty folders should be deleted from a path with no trailing separator")

// The same tree, given with a trailing separator. This used to leave the whole
//   thing standing and say nothing: the recursion appended Folder separator
//   unconditionally, went looking for "root::a", and Test path name reports -43
//   for that, so it never descended.

$root_folder.create()
$sub_folder:=Folder($root_t+$sep_t+"a"; fk platform path)
$sub_folder.create()
Folder($root_t+$sep_t+"a"+$sep_t+"b"; fk platform path).create()

Fnd_File_DeleteEmptyFolder($root_t+$sep_t)
Fnd_Test_Assert(Not($root_folder.exists); "a tree of empty folders should be deleted from a path with a trailing separator")

// A folder holding a document. DELETE FOLDER is called without Delete with
//   contents, so it cannot remove it and raises an error instead.

$root_folder.create()
$doc_file:=File($root_t+$sep_t+"keep.txt"; fk platform path)
$doc_file.setText("keep me")

Fnd_Test_Assert($doc_file.exists; "the document fixture should exist before the delete")

$oldHandler_t:=Method called on error
ON ERR CALL("Fnd_Gen_SilentError")

Fnd_File_DeleteEmptyFolder($root_t)

ON ERR CALL($oldHandler_t)

Fnd_Test_Assert($root_folder.exists; "a folder holding a document should survive DeleteEmptyFolder")
Fnd_Test_Assert($doc_file.exists; "the document itself should survive DeleteEmptyFolder")

$root_folder.delete(fk recursive)

// A path that is not a folder, and an empty one, are no-ops rather than errors.
Fnd_File_DeleteEmptyFolder($root_t+$sep_t+"never existed")
Fnd_File_DeleteEmptyFolder("")
Fnd_Test_Assert(Not($root_folder.exists); "a path that is not a folder, and an empty path, should both be no-ops")

//MARK:- Fnd_File_DeleteFolder

// Documents at three depths, so the recursive DOCUMENT LIST is what clears
//   them. Given with a trailing separator, which is the form the method's own
//   subfolder loop assumes.

$root_folder.create()
$sub_folder:=Folder($root_t+$sep_t+"a"; fk platform path)
$sub_folder.create()
Folder($root_t+$sep_t+"a"+$sep_t+"b"; fk platform path).create()

File($root_t+$sep_t+"top.txt"; fk platform path).setText("top")
File($root_t+$sep_t+"a"+$sep_t+"middle.txt"; fk platform path).setText("middle")
File($root_t+$sep_t+"a"+$sep_t+"b"+$sep_t+"deep.txt"; fk platform path).setText("deep")

Fnd_File_DeleteFolder($root_t+$sep_t)
Fnd_Test_Assert(Not($root_folder.exists); "a populated tree should be deleted from a path with a trailing separator")

// The same tree without the trailing separator. The subfolder loop at the
//   bottom of the method concatenates the name with no separator between, so
//   the path it builds is nonsense — the tree still goes, because the final
//   Fnd_File_DeleteEmptyFolder call does the whole job on its own.

$root_folder.create()
Folder($root_t+$sep_t+"a"; fk platform path).create()
Folder($root_t+$sep_t+"a"+$sep_t+"b"; fk platform path).create()

File($root_t+$sep_t+"top.txt"; fk platform path).setText("top")
File($root_t+$sep_t+"a"+$sep_t+"b"+$sep_t+"deep.txt"; fk platform path).setText("deep")

Fnd_File_DeleteFolder($root_t)
Fnd_Test_Assert(Not($root_folder.exists); "a populated tree should be deleted from a path with no trailing separator")

// The corpus for the switch to 4D.Folder.delete(fk recursive): the cases where
//   it and the document-and-folder walk it replaced could disagree. The guard
//   changed from Test path name(…)=Is a folder to Folder(…).exists, and Folder
//   raises on an empty path where Test path name only reported nothing found.

$root_folder.create()
$doc_file:=File($root_t+$sep_t+"bystander.txt"; fk platform path)
$doc_file.setText("not a folder")

Fnd_File_DeleteFolder($root_t+$sep_t+"never existed"+$sep_t)
Fnd_Test_Assert($root_folder.exists; "a path that is not a folder should be a no-op")

Fnd_File_DeleteFolder($doc_file.platformPath)
Fnd_Test_Assert($doc_file.exists; "a path naming a document should be a no-op and leave the document")

Fnd_File_DeleteFolder("")
Fnd_Test_Assert($root_folder.exists; "an empty path should be a no-op")

// Empty subfolders and a package in the same tree, which the walk handled by
//   two different routes and the recursive delete handles by one.

Folder($root_t+$sep_t+"only"; fk platform path).create()
Folder($root_t+$sep_t+"only"+$sep_t+"folders"; fk platform path).create()

$package_folder:=Folder($root_t+$sep_t+"inner.app"; fk platform path)
$package_folder.create()
File($root_t+$sep_t+"inner.app"+$sep_t+"inside.txt"; fk platform path).setText("inside")

Fnd_File_DeleteFolder($root_t)
Fnd_Test_Assert(Not($root_folder.exists); "empty subfolders and a package should all go with the tree")

//MARK:- Fnd_File_Compress, a document, in this process

// The object form is the only one that runs in the calling process, so it is
//   the only one that can be asserted on without waiting. synchronous makes
//   the desired process name the current one, and the dispatch is skipped.

$root_folder.create()
$path_t:=$root_t+$sep_t+"payload.txt"
$doc_file:=File($path_t; fk platform path)
$doc_file.setText("The quick brown fox jumps over the lazy dog.")

$zipPath_t:=$path_t+".zip"
$zip_file:=File($zipPath_t; fk platform path)

Fnd_File_Compress(New object("sourceDocument"; $path_t; "synchronous"; True))

Fnd_Test_Assert($zip_file.exists; "a document should compress to its own path plus \".zip\"")
Fnd_Test_Assert($zip_file.size>0; "the archive should not be empty but is "+String($zip_file.size)+" bytes")

// deleteSource defaults to False in the object form, unlike the text form.
Fnd_Test_Assert($doc_file.exists; "the source should survive when deleteSource is not given")

$zip_file.delete()

Fnd_File_Compress(New object("sourceDocument"; $path_t; "synchronous"; True; "deleteSource"; True))

Fnd_Test_Assert($zip_file.exists; "the archive should be created when deleteSource is True")
Fnd_Test_Assert(Not($doc_file.exists); "the source should be deleted when deleteSource is True")

$root_folder.delete(fk recursive)

//MARK:- Fnd_File_Compress, a folder — FND-29

// No folder compressed at all before this was fixed, not merely a package: the
//   isPackage guard read Folder($Path_t) with no fk platform path selector, so
//   it was Null for the platform path in hand, Not(Null.isPackage) was False,
//   and $ArchivePath_t was never assigned. Both path forms are asserted here
//   because the old archive path took the last character unconditionally.

$root_folder.create()
$sub_folder:=Folder($root_t+$sep_t+"payload"; fk platform path)
$sub_folder.create()
File($root_t+$sep_t+"payload"+$sep_t+"inside.txt"; fk platform path).setText("inside")

$zip_file:=File($root_t+$sep_t+"payload.zip"; fk platform path)

Fnd_File_Compress(New object("sourceDocument"; $root_t+$sep_t+"payload"+$sep_t; "synchronous"; True))

Fnd_Test_Assert($zip_file.exists; "a folder given with a trailing separator should compress beside itself")
Fnd_Test_Assert($zip_file.size>0; "the archive should not be empty but is "+String($zip_file.size)+" bytes")
Fnd_Test_Assert($sub_folder.exists; "the source folder should survive when deleteSource is not given")

$zip_file.delete()

// The same folder named without its trailing separator.
Fnd_File_Compress(New object("sourceDocument"; $root_t+$sep_t+"payload"; "synchronous"; True))

Fnd_Test_Assert($zip_file.exists; "a folder given without a trailing separator should compress to the same name")

$root_folder.delete(fk recursive)

//MARK:- Fnd_File_Compress, a package folder — the case FND-29 names

// A package keeps its extension, the way a document does, so bundle.app becomes
//   bundle.app.zip and unpacks back to a working package.

$root_folder.create()
$package_folder:=Folder($root_t+$sep_t+"bundle.app"; fk platform path)
$package_folder.create()
File($root_t+$sep_t+"bundle.app"+$sep_t+"inside.txt"; fk platform path).setText("inside")

If ($package_folder.isPackage)

	$zip_file:=File($root_t+$sep_t+"bundle.app.zip"; fk platform path)

	Fnd_File_Compress(New object("sourceDocument"; $root_t+$sep_t+"bundle.app"+$sep_t; "synchronous"; True))

	Fnd_Test_Assert($zip_file.exists; "a package should compress beside itself keeping its extension")
	Fnd_Test_Assert($zip_file.size>0; "the package archive should not be empty but is "+String($zip_file.size)+" bytes")
	Fnd_Test_Assert($package_folder.exists; "the package itself should be left alone")

End if

$root_folder.delete(fk recursive)

//MARK:- Fnd_File_Compress, the text form, through the worker

// The text form has no synchronous option, so it always hands the work to the
//   "$zip worker" process. This is the form Fnd_Log_This calls, with one
//   parameter, and the default there is to delete the source.

$root_folder.create()
$path_t:=$root_t+$sep_t+"logged.txt"
$doc_file:=File($path_t; fk platform path)
$doc_file.setText("a rolled over log file")

$zip_file:=File($path_t+".zip"; fk platform path)

Fnd_File_Compress($path_t)

$waited_i:=0

While (($waited_i<100) && (Not($zip_file.exists)))
	DELAY PROCESS(Current process; 6)
	$waited_i:=$waited_i+1
End while

Fnd_Test_Assert($zip_file.exists; "the text form should compress through the worker, and had not after "+String($waited_i)+" tenths of a second")

// The worker deletes the source after it has written the zip, so waiting for
//   the zip is not waiting for the delete. Asserting straight after the first
//   wait made this a race, and it lost on 2026-08-14 when a longer
//   Test_Fnd_Pref shifted the timing - one failure in a run that passed on a
//   re-run, which is the worst kind to leave lying about.
While (($waited_i<100) && ($doc_file.exists))
	DELAY PROCESS(Current process; 6)
	$waited_i:=$waited_i+1
End while

Fnd_Test_Assert(Not($doc_file.exists); "the text form should delete the source by default, and had not after "+String($waited_i)+" tenths of a second")

// The second parameter turns the deletion off.

$path_t:=$root_t+$sep_t+"kept.txt"
$doc_file:=File($path_t; fk platform path)
$doc_file.setText("a log file worth keeping")

$zip_file:=File($path_t+".zip"; fk platform path)

Fnd_File_Compress($path_t; False)

$waited_i:=0

While (($waited_i<100) && (Not($zip_file.exists)))
	DELAY PROCESS(Current process; 6)
	$waited_i:=$waited_i+1
End while

Fnd_Test_Assert($zip_file.exists; "the text form should compress with deletion off, and had not after "+String($waited_i)+" tenths of a second")
Fnd_Test_Assert($doc_file.exists; "the source should survive when the second parameter is False")

CALL WORKER("$zip worker"; "TimetoDie")

$root_folder.delete(fk recursive)

//MARK:- done

Fnd_Test_Assert(Not($root_folder.exists); "the fixtures should all be cleaned up")

Fnd_Test_End
