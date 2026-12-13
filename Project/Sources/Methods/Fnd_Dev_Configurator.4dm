//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dev","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dev_Configurator

// Opens a dialog for configuring or reinstalling Foundation's options in your database after the
//   installer has run. Type it into any method, or into aaa_Test, and run it. It lists the items on
//   the left, with a page on the right saying what the selected one does, what it changes, whether it
//   can be undone and whether a restart is needed. An item that installs is ticked with Add to
//   Install, and Install then carries out every ticked item and reports each: host forms (replacing
//   your copies, which are saved in Foundation Backups first), the On Startup and On Exit database
//   methods, the toolbar mode, the toolbar icon sets and a reset of your Foundation preferences. An item
//   that opens a tool, such as the hook methods review, is run at once with Open. The dialog stays open
//   after Install, and if a change needs a restart it offers one.
// Works only in an interpreted database that runs Foundation as a component; otherwise it says so.
// It runs in a process of its own, one at a time; the call returns at once.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

var $window_i; $process_i : Integer
var $processName_t : Text
var $form_o : Object

$processName_t:="$"+Current method name

If (Current process name=$processName_t)
	Case of
		: (Is compiled mode(*))
			ALERT("Fnd_Dev_Configurator works only in an interpreted database.")

		: (Compare strings(Structure file(*); Structure file; sk char codes)=0)  // Foundation opened as a project in its own right
			ALERT("Open your own database with Foundation in its Components folder, then run Fnd_Dev_Configurator there.")

		Else
			Fnd_Gen_Init

			If (Fnd_Gen_RunningInHost)
				Fnd_Shell_ExcludeFromQuit($processName_t)

				$form_o:=New object("items"; Fnd_Gen_CfgItems; "finished"; False; "pageFile"; "")

				$window_i:=Open form window("Fnd_Dev_Configurator"; Plain form window; Horizontally centered; Vertically centered)
				DIALOG("Fnd_Dev_Configurator"; $form_o)
				CLOSE WINDOW  // No reference: one raises error 69 for a window opened by Open form window

				If (String($form_o.pageFile)#"")  // The last page the web area showed
					File(String($form_o.pageFile); fk platform path).delete()
				End if

			Else
				ALERT("Foundation is not running in this database, so Fnd_Dev_Configurator has nothing to configure.")
			End if
	End case

Else
	$process_i:=New process(Current method name; 0; $processName_t; *)  // One configurator at a time, in a process of its own
	RESUME PROCESS($process_i)
	SHOW PROCESS($process_i)
	BRING TO FRONT($process_i)
End if
