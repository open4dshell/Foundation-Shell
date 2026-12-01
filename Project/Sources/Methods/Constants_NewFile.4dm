//%attributes = {"invisible":true,"lang":"en","folder":"Constants"}
///*
//Constants methods by Cannon Smith
//https:  //www.synergyfarmsolutions.com
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
//*/

#DECLARE($fileName_t : Text)

var $rootRef_t; $fileRef_t; $bodyRef_t; $groupsRef_t : Text

Fnd_Init  // Makes sure the process object Fnd exists

//Create the XML document with the xliff root
$rootRef_t:=DOM Create XML Ref("xliff"; ""; \
"version"; "1.0"; \
"xmlns:d4"; "http://www.4d.com/d4-ns")

//Create the file node
$fileRef_t:=DOM Create XML element($rootRef_t; "file"; \
"datatype"; "x-4DK#"; \
"original"; "x-undefined"; \
"source-language"; "x-none"; \
"target-language"; "x-none")

//Create the body node
$bodyRef_t:=DOM Create XML element($fileRef_t; "body")

//Create the groups labels node
$groupsRef_t:=DOM Create XML element($bodyRef_t; "group"; \
"resname"; "themes")

//Keep what the other methods need (fileName should end in ".xlf")
Fnd.Constants:=New object("fileName"; $fileName_t; \
"rootRef"; $rootRef_t; \
"bodyRef"; $bodyRef_t; \
"groupsRef"; $groupsRef_t; \
"groupRef"; ""; \
"groupNumber"; 0; \
"constantNumber"; 0)
