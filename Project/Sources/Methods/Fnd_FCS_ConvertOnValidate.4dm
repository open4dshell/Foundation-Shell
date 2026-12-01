//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_ConvertOnValidate

// The implementation of Fnd_Dev_ConvertOnValidate: opens the Fnd_Dev_OnValidate window over
//   the host's methods that handle On Validate (see Fnd_FCS_OnValCases), one at a time, each
//   drafted without its On Validate branch and with that code moved into Fnd_Hook_IO_OnValidate,
//   and when it closes reloads the input form routes and sums up what was done.
//   Works only in an interpreted host whose sources are on disk; otherwise it says so.

// The window's Form object:
//   cases        Fnd_FCS_OnValCases, each case also holding code and attributes (its text as
//                read), proposedMethod, proposedHook, notes and message once shown
//   index        the case shown (0-based)
//   hookCurrent  the hook's present text (Foundation's template when it does not exist yet)
//   hookExists   whether the hook exists in the host
//   backupFolder Resources/Foundation/OnValidate-Backups/<yyyymmdd-hhmmss>, or Null
//   globalNotes  notes shown with every case
//   heading, notes, original, hookText, methodText  the areas' bound values

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

var $form_o; $case_o; $code_o; $converted_o : Object
var $notes_c; $dialog_c; $other_c : Collection
var $width_i; $height_i; $applied_i : Integer
var $stamp_t; $key_t; $label_t; $summary_t : Text
var $folder_folder : 4D.Folder

Fnd_Gen_Init
Fnd_IO_Init

Case of
	: (Is compiled mode(*) || Not(Folder("/PROJECT/"; *).folder("Sources").exists))
		Fnd_Dlg_Alert("Convert On Validate works only in an interpreted database whose sources are on disk.")

	: (Not(Fnd_Gen_RunningInHost))
		Fnd_Dlg_Alert("Convert On Validate works on a database that uses Foundation, not on Foundation itself.")

	Else
		$form_o:=New object("cases"; Fnd_FCS_OnValCases; "index"; 0; "globalNotes"; ""; "backupFolder"; Null; \
			"heading"; ""; "notes"; ""; "original"; ""; "hookText"; ""; "methodText"; "")

		If ($form_o.cases.length=0)
			Fnd_Dlg_Alert("Nothing to convert: no form or method handles On Validate.")

		Else
			For each ($case_o; $form_o.cases)
				$code_o:=Fnd_FCS_OnValReadCode($case_o.path)
				$case_o.code:=$code_o.code
				$case_o.attributes:=$code_o.attributes
			End for each

			$notes_c:=New collection("Foundation now sends On Validate to Fnd_Hook_IO_OnValidate itself, so no form needs an On Validate branch: each method is drafted without it, its code moved into the hook.")

			$code_o:=Fnd_FCS_OnValReadCode("Fnd_Hook_IO_OnValidate")
			$form_o.hookExists:=$code_o.exists
			If ($code_o.exists)
				$form_o.hookCurrent:=$code_o.code
			Else
				$form_o.hookCurrent:=Fnd_Gen_HookTemplate("Fnd_Hook_IO_OnValidate")
				$notes_c.push("Fnd_Hook_IO_OnValidate does not exist yet: the first Apply creates it from Foundation's template.")
			End if

			// The backup parent is made by Foundation's installer, with the developer's agreement; never here
			$folder_folder:=Folder("/RESOURCES/"; *).folder("Foundation")
			If ($folder_folder.exists)
				$stamp_t:=Replace string(Substring(String(Current date; ISO date); 1; 10); "-"; ""; *)+"-"+Replace string(Time string(Current time); ":"; ""; *)
				$form_o.backupFolder:=$folder_folder.folder("OnValidate-Backups").folder($stamp_t)
			Else
				$notes_c.push("No backup will be kept: the database has no Resources/Foundation folder.")
			End if

			$form_o.globalNotes:=$notes_c.join(Char(Carriage return))

			FORM GET PROPERTIES("Fnd_Dev_OnValidate"; $width_i; $height_i)
			Fnd_Gen_CenterWindow($width_i; $height_i; Plain form window; Fnd_Wnd_CenterOnScreen; "Convert On Validate"; True)
			DIALOG("Fnd_Dev_OnValidate"; $form_o)
			CLOSE WINDOW

			//MARK: Sum up
			// The routes are read again, so that forms just converted open with DIALOG this session
			Use (Storage.Fnd.IO)
				Storage.Fnd.IO.routesLoaded:=False
			End use
			Fnd_IO_RoutesLoad

			$converted_o:=New object
			$dialog_c:=New collection
			$other_c:=New collection
			For each ($case_o; $form_o.cases)
				If ($case_o.status="applied")
					$applied_i:=$applied_i+1
					If ($case_o.kind#"project")
						$key_t:=String($case_o.table)+"/"+Lowercase($case_o.form; *)
						If ($converted_o[$key_t]=Null)
							$converted_o[$key_t]:=True
							If ($case_o.table=0)
								$label_t:=$case_o.form+" (project form)"
							Else
								$label_t:="["+$case_o.tableName+"]."+$case_o.form
							End if
							If (String(Storage.Fnd.IO.routes[$key_t])="dialog")
								$dialog_c.push($label_t)
							Else
								$other_c.push($label_t)
							End if
						End if
					End if
				End if
			End for each

			$summary_t:="Applied: "+String($applied_i)+" of "+String($form_o.cases.length)+". Left: "+String($form_o.cases.length-$applied_i)+"."
			$summary_t:=$summary_t+Char(Carriage return)+"Foundation sends On Validate to Fnd_Hook_IO_OnValidate itself, so a converted form needs no On Validate branch."
			If ($dialog_c.length>0)
				$summary_t:=$summary_t+Char(Carriage return)+"Forms that may now open with DIALOG: "+$dialog_c.join(", ")+"."
			End if
			If ($other_c.length>0)
				$summary_t:=$summary_t+Char(Carriage return)+"Converted but still handling On Validate elsewhere: "+$other_c.join(", ")+"."
			End if
			$summary_t:=$summary_t+Char(Carriage return)+"DIALOG is used only for the tables or forms you have turned on with Fnd_IO_UseDialog."
			Fnd_Dlg_Alert($summary_t)
		End if
End case
