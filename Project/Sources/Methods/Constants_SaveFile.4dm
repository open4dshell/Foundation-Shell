//%attributes = {"invisible":true,"folder":"Constants","lang":"en"}
///*
//Constants methods by Cannon Smith
//https:  //www.synergyfarmsolutions.com
//*/
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release

DOM EXPORT TO FILE(Fnd.Constants.rootRef; Get 4D folder(Current resources folder)+Fnd.Constants.fileName)
DOM CLOSE XML(Fnd.Constants.rootRef)

OB REMOVE(Fnd; "Constants")
