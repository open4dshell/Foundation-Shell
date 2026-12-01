// ----------------------------------------------------
// Form Method: [Fnd_Art].Fnd_Art_StartupDialog

// Created by Dave Batton on May 2, 2003
// Modified by Dave Batton on May 13, 2004
//   No longer puts the word "Version" before the version number.
// Modified by Dave Batton on Jan 15, 2005
//   Now truncates the copyright date at the first carriage return.
// ----------------------------------------------------

var $position_i : Integer
var $Copyright_t : Text
var $Object_ptr : Pointer

Case of 
	: (Form event code=On Load)
		If (Is Windows)
			OBJECT SET VISIBLE(*; "Fnd_Art_Mac@"; False)
		Else 
			OBJECT SET VISIBLE(*; "Fnd_Art_Win@"; False)
		End if 
		
		Form.DatabaseName:=Fnd_Gen_GetDatabaseInfo("DatabaseName")
		Form.DatabaseVersion:=Fnd_Gen_GetDatabaseInfo("DatabaseVersion")
		
		$Copyright_t:=Fnd_Gen_GetDatabaseInfo("DatabaseCopyright")
		
		$position_i:=Position("\r"; $Copyright_t)
		If ($position_i>0)
			$Copyright_t:=Substring($Copyright_t; 1; $position_i)
		End if 
		Form.DatabaseCopyright:=$Copyright_t
		
		
		Fnd_Art_SetBestFontSize("Fnd_Art_DatabaseName_t"; 24)
End case 

Fnd_Art_StartupDialogFormMethod