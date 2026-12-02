//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookApply ($update_o : Object {; $mode_t : Text {; $code_t : Text}}) --> Boolean

// Writes an update Fnd_Gen_HookUpdate classified for a hook into the host: the current template
//   ("replace") or the merged code ("merge"). Without $mode_t the update's own offer decides, so
//   "replace" and "merge" offers are written and any other offer writes nothing. With $mode_t
//   "replace", the current template is written whatever the offer, which lets a hook with a
//   conflict, or with no known origin, take Foundation's version; with "merge" the offer must be
//   "merge"; with "proposed" the update's proposedText is written (see Fnd_Gen_HookPropose), whatever
//   the offer; with "code" the text in $code_t is written, whatever the offer. The host's present code is first saved to
//   <host database folder>/Foundation Backups/<name> <yyyy-mm-dd hh-mm-ss>.4dm (UTF-8); if that
//   cannot be done, nothing is written. The backup folder is then tidied (see
//   Fnd_Gen_HookBackupTidy). The method keeps its attributes. Returns True only if
//   the new code was written and reads back as written. Call it only after the developer has
//   agreed.

// Access: Private

// Parameters:
//   $update_o : Object : A result of Fnd_Gen_HookUpdate
//   $mode_t   : Text   : "replace", "merge", "proposed" or "code" (optional, default the update's offer)
//   $code_t   : Text   : The code to write, for "code" (optional)

// Returns:
//   $applied_b : Boolean : True if the hook was updated

// Created by Wayne Stewart (Claude) on 2026-11-23
// Wayne Stewart (Claude), 2026-12-02 - New mode "code" writes the text in $code_t
// ----------------------------------------------------

#DECLARE($update_o : Object; $mode_t : Text; $code_t : Text)->$applied_b : Boolean

var $oldHandler_t; $hostCode_t; $newCode_t; $attributes_t; $stamp_t; $readBack_t; $firstLine_t; $cr_t : Text
var $backup_file : 4D.File
var $folder_folder : 4D.Folder
var $errors_c : Collection

$cr_t:=Char(Carriage return)

If (($update_o#Null) && (Length($mode_t)=0))
	$mode_t:=String($update_o.offer)
End if

If (($update_o#Null) && Fnd_Gen_RunningInHost && (Not(Is compiled mode(*))) && (($mode_t="replace") || ($mode_t="proposed") || ($mode_t="code") || (($mode_t="merge") && ($update_o.offer="merge"))))

	Case of
		: ($mode_t="replace")
			$newCode_t:=Fnd_Gen_HookTemplate($update_o.name)

		: ($mode_t="proposed")
			$newCode_t:=String($update_o.proposedText)

		: ($mode_t="code")
			$newCode_t:=$code_t
			
		: ($update_o.merge#Null)
			$newCode_t:=String($update_o.merge.text)
	End case

	$oldHandler_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	METHOD GET CODE($update_o.name; $hostCode_t; 0; *)
	ON ERR CALL($oldHandler_t)

	If ((Length($newCode_t)>0) && (Length($hostCode_t)>0))
		// The backup comes first, and is checked before anything is written
		$stamp_t:=Replace string(Replace string(String(Current date; ISO date; Current time); "T"; " "); ":"; "-")
		$folder_folder:=Folder(Get 4D folder(Database folder; *); fk platform path).folder("Foundation Backups")
		$backup_file:=$folder_folder.file($update_o.name+" "+$stamp_t+".4dm")

		$oldHandler_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")
		$folder_folder.create()
		$backup_file.setText($hostCode_t; "UTF-8")
		ON ERR CALL($oldHandler_t)
		
		Fnd_Gen_HookBackupTidy  // The folder's .gitignore, and backups past their thirty days

		If ($backup_file.exists && ($backup_file.size>0))
			// METHOD SET CODE resets the attributes unless the code opens with the attributes line
			//   METHOD GET CODE wrote, so the host's own line goes back on the front.
			$firstLine_t:=Split string(Replace string(Replace string($hostCode_t; Char(Carriage return)+Char(Line feed); Char(Line feed); *); Char(Carriage return); Char(Line feed); *); Char(Line feed)).first()
			$attributes_t:=""

			If ((Substring($firstLine_t; 1; 2)="//") && (Position("%attributes"; $firstLine_t)>0) && (Position("%attributes"; $firstLine_t)<6))
				$attributes_t:=$firstLine_t+$cr_t
			End if

			$oldHandler_t:=Method called on error
			ON ERR CALL("Fnd_Gen_SilentError")
			METHOD SET CODE($update_o.name; $attributes_t+$newCode_t; *)
			$errors_c:=Last errors
			ON ERR CALL($oldHandler_t)

			// Trust only what reads back
			If (($errors_c=Null) || ($errors_c.length=0))
				$oldHandler_t:=Method called on error
				ON ERR CALL("Fnd_Gen_SilentError")
				METHOD GET CODE($update_o.name; $readBack_t; 0; *)
				ON ERR CALL($oldHandler_t)
				$applied_b:=(Compare strings(Fnd_Gen_HookNormalise($readBack_t); Fnd_Gen_HookNormalise($newCode_t); sk char codes)=0)
			End if
		End if
	End if
End if
