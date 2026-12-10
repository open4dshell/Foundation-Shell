// The form subscribes to On Load only, so no event test.
// Form.strings and Form.html are set by Fnd_Gen_InstallerRun.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release

var $page_file : 4D.File
var $url_t : Text

SET WINDOW TITLE(Form.strings.windowTitle)
// Form.nothingToInstall is set by Fnd_Gen_InstallerRun when nothing is missing: only Done is offered.
If (Bool(Form.nothingToInstall))
	OBJECT SET VISIBLE(*; "Cancel"; False)
	OBJECT SET TITLE(*; "OK"; Form.strings.done)

Else
	OBJECT SET TITLE(*; "OK"; Form.strings.install)
	OBJECT SET TITLE(*; "Cancel"; Form.strings.cancel)
End if

OBJECT SET TITLE(*; "readMore"; Form.strings.readMore)

// The toolbar icon sets; Form.iconClassic, Form.iconModern and Form.iconLight are the boxes' values
OBJECT SET TITLE(*; "iconClassic"; Form.strings.iconClassic)
OBJECT SET TITLE(*; "iconModern"; Form.strings.iconModern)
OBJECT SET TITLE(*; "iconLight"; Form.strings.iconLight)

// Form.offerStartup is set by Fnd_Gen_InstallerRun when the host lacks On Startup or On Exit, and Form.startFoundation is the box's value.
If (Bool(Form.offerStartup))
	OBJECT SET TITLE(*; "startFoundation"; Form.strings.startFoundation)
	OBJECT SET VISIBLE(*; "startFoundation"; True)
End if

// On Windows WA SET PAGE CONTENT needs a page already loaded in the area, and
//   4D's documentation recommends a local file and WA OPEN URL on every platform.
$page_file:=Folder(Temporary folder; fk platform path).file("Fnd_Shell_Installer.html")
$page_file.setText(Form.html; "UTF-8")

$url_t:=Convert path system to POSIX($page_file.platformPath; *)
If ($url_t#"/@")  // Windows gives C:/..., which needs the third slash
	$url_t:="/"+$url_t
End if

WA OPEN URL(*; "installerWeb"; "file://"+$url_t)
