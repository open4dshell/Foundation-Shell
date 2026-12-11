// ----------------------------------------------------
// Form Method: Fnd_Art_About

// Created by Dave Batton on May 2, 2003
// Modified by Dave Batton on May 13, 2004
//   No longer puts the word "Version" before the version number.
// Modified by Ed Heckman, October 27, 2015
// Mod by Wayne Stewart, (2019-10-26) - Fnd-6 conversion
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart, 2026-12-12 - Foundation tab shows the version and build (FND-137)
// ----------------------------------------------------

var $tabs_ptr : Pointer
var $path_t : Text
var $version_t; $build_t : Text
var $credits_file : 4D.File

Case of 
	: (Form event code=On Load)
		
		$tabs_ptr:=OBJECT Get pointer(Object named; "pageTabs")
		ARRAY TEXT($tabs_ptr->; 3)
		$tabs_ptr->{1}:=Fnd_Gen_GetString("Fnd_Art"; "About tab")
		$tabs_ptr->{2}:=Fnd_Gen_GetString("Fnd_Art"; "Foundation tab")
		$tabs_ptr->{3}:=Fnd_Gen_GetString("Fnd_Art"; "Licence tab")
		
		Form.Art_DatabaseName_t:=Fnd_Gen_GetDatabaseInfo("DatabaseName")
		Form.Art_DatabaseVersion_t:=Fnd_Gen_GetDatabaseInfo("DatabaseVersion")
		Form.Art_DatabaseCopyright_t:=Fnd_Gen_GetDatabaseInfo("DatabaseCopyright")
		
		Fnd_Art_SetBestFontSize("Fnd_Art_DatabaseName_t@"; 13)
		
		Form.Art_DatabaseURL_t:=Fnd_Gen_GetDatabaseInfo("DatabaseURL")
		
		If (Form.Art_DatabaseURL_t="")
			OBJECT SET ENABLED(*; "Fnd_Art_URLButton_i"; False)
		End if 
		
		// If the developer has provided a version history/release note section display it
		Form.Art_versionHistory:=Fnd_Art_VersionHistory
		OBJECT SET VISIBLE(*; "versionHistory"; (Length(Form.Art_versionHistory)>0))
		
		
		$credits_file:=File("/RESOURCES/Fnd_Art/Credits_"+Fnd_Gen_Info("language")+".txt")
		If (Not($credits_file.exists))
			$credits_file:=File("/RESOURCES/Fnd_Art/Credits_EN.txt")
		End if 
		
		// The file breaks lines for legibility; <br/> does the breaking on screen.
		Form.aboutFoundation:=Replace string($credits_file.getText("UTF-8"; Document with LF); "\n"; "")
		// Deliberate easter egg, after BBEdit: the viewer is credited. Not a placeholder; keep it.
		Form.aboutFoundation:=Replace string(Form.aboutFoundation; "username"; Current system user)
		
		$version_t:=Fnd_Info("version")
		If ($version_t#"")  // The first "Foundation" line becomes "Foundation 6.0.0, build 72 (ab12cd34)"
			$build_t:=Fnd_Info("build")
			Form.aboutFoundation:=Replace string(Form.aboutFoundation; "Foundation<br/>"; "Foundation "+$version_t+Choose($build_t#""; ", build "+$build_t; "")+"<br/>"; 1)
		End if 
		
		$path_t:=Get 4D folder(Current resources folder)+"MIT Licence.txt"
		
		Form.MIT:=Document to text($path_t; "UTF-8"; Document with LF)

		$path_t:=Get 4D folder(Current resources folder)+"Third-Party Licences.txt"
		If (Test path name($path_t)=Is a document)
			Form.MIT:=Form.MIT+"\n\n"+Document to text($path_t; "UTF-8"; Document with LF)
		End if

		
End case 

Fnd_Gen_FormMethod
