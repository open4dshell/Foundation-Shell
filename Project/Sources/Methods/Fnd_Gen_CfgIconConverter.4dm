//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconConverter

// Opens the toolbar icon converter, a dialog for turning your own pictures into the modern toolbar's
//   pictures. Pictures and folders are dropped on it from the Finder, grouped into icons by name
//   (a picture in several sizes is one icon), previewed, and written to your database's
//   Resources/Foundation/Toolbar folder with Convert. It runs in a process of its own, one at a time;
//   the call returns at once. Works only in an interpreted database that runs Foundation as a
//   component. Fnd_Dev_Configurator opens it. When the database set its own toolbar picture folder
//   (Fnd_Bttn_AlternativePicturePath), those pictures are loaded when it opens.

// Access: Private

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
			ALERT("The toolbar icon converter works only in an interpreted database.")
			
		: (Compare strings(Structure file(*); Structure file; sk char codes)=0)  // Foundation opened as a project in its own right
			ALERT("Open your own database with Foundation in its Components folder, then run the toolbar icon converter there.")
			
		Else 
			Fnd_Gen_Init
			
			If (Fnd_Gen_RunningInHost)
				Fnd_Shell_ExcludeFromQuit($processName_t)
				
				$form_o:=New object("icons"; New collection; "sel"; New collection; "cur"; Null; "prompt"; "Drop icon pictures or folders here"; "status"; "Drop PNG pictures, or folders of them, on the area above.")
				
				$window_i:=Open form window("Fnd_Gen_CfgIconConverter"; Plain form window; Horizontally centered; Vertically centered)
				DIALOG("Fnd_Gen_CfgIconConverter"; $form_o)
				CLOSE WINDOW  // No reference: one raises error 69 for a window opened by Open form window
				
			Else 
				ALERT("Foundation is not running in this database, so the toolbar icon converter has nowhere to write.")
			End if 
	End case 
	
Else 
	$process_i:=New process(Current method name; 0; $processName_t; *)  // One converter at a time, in a process of its own
	RESUME PROCESS($process_i)
	SHOW PROCESS($process_i)
	BRING TO FRONT($process_i)
End if 
