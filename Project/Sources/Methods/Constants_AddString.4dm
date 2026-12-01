//%attributes = {"invisible":true,"lang":"en","folder":"Constants"}
///*
//Constants methods by Cannon Smith
//https:  //www.synergyfarmsolutions.com
//*/

// Mod by Wayne Stewart, (2022-04-19) - If only one parameter used that becomes the constant

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release

#DECLARE($tConstantName : Text; $inTConstantValue : Text)

var $tConstantValue : Text

If (Count parameters=1)
	$tConstantValue:=$tConstantName
Else 
	$tConstantValue:=$inTConstantValue
End if 

var $tConstantXMLRef; $tConstantNameXMLRef : Text

//Increment the constant number
Fnd.Constants.constantNumber:=Fnd.Constants.constantNumber+1

//Add constant to list of constants within current group
$tConstantXMLRef:=DOM Create XML element(Fnd.Constants.groupRef; "trans-unit"; \
"d4:value"; $tConstantValue+":S"; \
"id"; "k_"+String(Fnd.Constants.constantNumber))

//Add constant name
$tConstantNameXMLRef:=DOM Create XML element($tConstantXMLRef; "source")
DOM SET XML ELEMENT VALUE($tConstantNameXMLRef; $tConstantName)
