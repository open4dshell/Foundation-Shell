//%attributes = {"invisible":true,"lang":"en","folder":"Constants"}
///*
//Constants methods by Cannon Smith
//https:  //www.synergyfarmsolutions.com
//*/
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release

#DECLARE($tGroupName : Text)

var $tGroupUUID; $tGroupInGroupsXMLRef; $tSourceXMLRef : Text

//Increment the group number
Fnd.Constants.groupNumber:=Fnd.Constants.groupNumber+1

//Create group UUID
$tGroupUUID:=Generate UUID

//Add group to the list of group labels
$tGroupInGroupsXMLRef:=DOM Create XML element(Fnd.Constants.groupsRef; "trans-unit"; \
"id"; "thm_"+String(Fnd.Constants.groupNumber); \
"resname"; $tGroupUUID; \
"translate"; "no")

//Set group name
$tSourceXMLRef:=DOM Create XML element($tGroupInGroupsXMLRef; "source")
DOM SET XML ELEMENT VALUE($tSourceXMLRef; $tGroupName)

//Add the group node that encompasses all the group's constants
Fnd.Constants.groupRef:=DOM Create XML element(Fnd.Constants.bodyRef; "group"; \
"d4:groupName"; $tGroupUUID; \
"restype"; "x-4DK#")
