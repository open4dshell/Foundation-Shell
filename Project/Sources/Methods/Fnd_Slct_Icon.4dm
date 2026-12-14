//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Icon ({$icon_t : Text}) --> $current_t : Text

// Sets, and returns, the icon shown at the top left of the Select dialog. Pass the name
//   of a picture in Foundation's button pictures ("Fnd_Dlg_OSX_NoteIcon",
//   "Fnd_Dlg_OSX_WarnIcon" or "Fnd_Dlg_OSX_StopIcon"), a picture in the host's library,
//   or the path of a picture file. An empty name restores the note icon. The setting
//   lasts for the process.

// Access: Shared

// Parameters:
//   $icon_t : Text : The icon name or path (optional)

// Returns:
//   $current_t : Text : The icon now in use

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($icon_t : Text)->$current_t : Text

Fnd_Slct_Init

If (Count parameters>=1)
	If ($icon_t="")
		Fnd.Slct.icon:="Fnd_Dlg_OSX_NoteIcon"
	Else
		Fnd.Slct.icon:=$icon_t
	End if
End if

$current_t:=Fnd.Slct.icon
