//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_UpdateNotice

// At start-up, tells the developer that a Foundation release they have not yet answered for is
//   installed, once per session at most, and offers three answers: Review now (opens the
//   installer page with what has changed), Skip this release (asks again at the next release)
//   and Never ask. Each answer is recorded (see Fnd_Gen_UpdateRecord). The dialog has no other
//   way out: Escape is the Skip button. Shows nothing, and writes nothing, in a compiled host,
//   a database that is not a host, a server, a remote client, a headless application, during a
//   Fnd_Test run, when the installer has already opened this session, or when the developer's
//   record says the notice is not due.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-20
// ----------------------------------------------------

var $answer_i : Integer
var $version_t : Text
var $eligible_b; $missingBefore_b; $installed_b : Boolean
var $strings_o; $info_o; $record_o : Object

Fnd_Gen_Init

// Once per session, whichever process arrives first; a single test outside the lock
If (Not(Bool(Storage.Fnd.Gen.updateNoticeChecked)))
	Use (Storage.Fnd.Gen)
		Storage.Fnd.Gen.updateNoticeChecked:=True
	End use

	$eligible_b:=Fnd_Gen_RunningInHost && (Not(Is compiled mode(*))) && (Application type#4D Server) && (Application type#4D Remote mode)  // tool4d is always headless, and its constant is not in 20 LTS
	$eligible_b:=($eligible_b && (Not(Fnd_Test_IsRunning)) && (Num(Storage.Fnd.Gen.installerShown)=0))

	If ($eligible_b)
		// 20 LTS spells it "Get application info" and 20 R10 "Application info"; the property is read only if it is there
		$info_o:=Fnd_Shell_CommandWrapper("Get application info")
		$eligible_b:=Not((Value type($info_o)=Is object) && Bool($info_o.headless))
	End if

	If ($eligible_b)
		$version_t:=Fnd_Info("version")
		$eligible_b:=Fnd_Gen_UpdateNoticeDue(Fnd_Gen_UpdateRecord; $version_t)
	End if

	If ($eligible_b)
		$strings_o:=JSON Parse(File("/RESOURCES/Fnd_Shell_Installer/strings.json").getText("UTF-8")).en

		// Three buttons, and the close box of a movable dialog is not there: nothing else dismisses it
		Fnd_Dlg_SetText(Replace string($strings_o.noticeText; "{{version}}"; $version_t; *))
		Fnd_Dlg_SetButtons($strings_o.noticeReview; $strings_o.noticeSkip; $strings_o.noticeNever)
		$answer_i:=Fnd_Dlg_Display  // 1 the first button, 0 the second (also Escape), 2 the third

		// The record keeps whatever else it holds (hooksNotUpdated, from the hook review window)
		$record_o:=Fnd_Gen_UpdateRecord
		
		If ($record_o=Null)
			$record_o:=New object
		End if 
		
		$record_o.lastSeenVersion:=$version_t

		Case of
			: ($answer_i=2)  // Never ask
				$record_o.notice:=False
				Fnd_Gen_UpdateRecord($record_o)

			: ($answer_i=0)  // Skip this release
				$record_o.notice:=True
				Fnd_Gen_UpdateRecord($record_o)

			Else  // Review now
				$record_o.notice:=True
				Fnd_Gen_UpdateRecord($record_o)
				$missingBefore_b:=(Fnd_Gen_InstallerItems(True).length>0)
				$installed_b:=Fnd_Gen_InstallerRun(True; True)  // Opens with what has changed in this release

				If ($installed_b && $missingBefore_b)
					Use (Storage.Fnd.Gen)
						Storage.Fnd.Gen.hostChangesAllowed:=True
					End use

				End if
		End case

	End if
End if
