//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgToolbarMode --> Text

// Says which toolbar the host database has: "modern" if its form Fnd_Tlbr_Toolbar holds the
//   object Fnd_Tlbr_TextSize, which only the modern form has, "classic" if it holds anything
//   else, and an empty text if the host has no such form. Reads the host's project files.

// Access: Private

// Parameters: None

// Returns:
//   $mode_t : Text : "classic", "modern" or an empty text

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE()->$mode_t : Text

var $form_file : 4D.File

$mode_t:=""
$form_file:=Folder("/PROJECT/"; *).folder("Sources/Forms/Fnd_Tlbr_Toolbar").file("form.4DForm")

If ($form_file.exists)
	$mode_t:="classic"

	If (Position("\"Fnd_Tlbr_TextSize\""; $form_file.getText())>0)
		$mode_t:="modern"
	End if
End if
