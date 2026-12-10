//%attributes = {"invisible":false,"shared":true,"folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_Installer

// Run this in your own database to install the methods, tables and forms Foundation needs. It lists
//   what is missing and adds it all if you choose Install. A form is copied only if your Forms folder
//   has none of that name, together with the pictures it uses that your Resources folder lacks. It also lists Foundation tables from an earlier
//   version that need a primary key or journaling, and upgrades them; only this method offers an
//   upgrade on its own. It is opened automatically the first time Foundation needs something that
//   is missing, and then lists any upgrades and missing forms too; a missing form alone never opens it.
//   Forms and pictures already in your database that differ from Foundation's are listed for
//   information, marked superseded or edited; Install never changes them, and they alone never
//   open the installer. When nothing is missing, it still opens the page, which says so and lists
//   what has changed in this release, with a Close button.
// The page also shows the modern toolbar's icon sets, a tab of examples for each in light and
//   dark mode and in each button style, with a box for each below it: the sets ticked
//   are copied into your Resources folder when the page closes, which also brings an
//   installed set up to date.
// It runs in a process of its own, one at a time; the call returns at once.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-15
// Wayne Stewart (Claude), 2026-12-11 - toolbar icon sets
// ----------------------------------------------------

var $shownBefore_i : Integer
var $installed_b : Boolean
var $strings_o : Object
var $processName_t : Text
var $process_i : Integer

$processName_t:="$"+Current method name

If (Current process name=$processName_t)
	$strings_o:=JSON Parse(File("/RESOURCES/Fnd_Shell_Installer/strings.json").getText("UTF-8")).en

	Case of
		: (Is compiled mode(*))
			ALERT($strings_o.compiledHost)

		: (Compare strings(Structure file(*); Structure file; sk char codes)=0)  // Foundation opened as a project in its own right
			ALERT($strings_o.notAHost)

		: (Fnd_Gen_InstallerItems(True).length=0)
			Fnd_Gen_Init  // InstallerRun is called only after it
			Fnd_Gen_InstallerRun(True)  // Nothing to add: the page says so, with any hook updates

		Else
			If ((Storage.Fnd#Null) && (Storage.Fnd.Gen#Null))
				$shownBefore_i:=Num(Storage.Fnd.Gen.installerShown)
			End if

			Fnd_Gen_Init  // In a new session this alone opens the installer, through the first missing hook

			If ((Num(Storage.Fnd.Gen.installerShown)=$shownBefore_i) && (Fnd_Gen_InstallerItems(True).length>0))
				// The developer cancelled earlier this session: running this method is asking again
				$installed_b:=Fnd_Gen_InstallerRun

				Use (Storage.Fnd.Gen)
					Storage.Fnd.Gen.hostChangesAllowed:=$installed_b
				End use
			End if
	End case

Else
	$process_i:=New process(Current method name; 0; $processName_t; *)  // One installer at a time, in a process of its own
	RESUME PROCESS($process_i)
	SHOW PROCESS($process_i)
	BRING TO FRONT($process_i)
End if
