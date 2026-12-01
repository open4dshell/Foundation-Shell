//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_PaletteIsOpen () --> $open_b : Boolean

// Is the View Options palette open? Clears the registry (paletteWindow and
//   paletteProcess to 0) when it is not.

// Access: Private

// Parameters: None

// Returns:
//   $open_b : Boolean : True only when the palette's process exists and its window is listed

// Created by Wayne Stewart (Claude) on 2026-10-14
// ----------------------------------------------------

#DECLARE()->$open_b : Boolean


// Process state is -100 for a process that does not exist and -1 once aborted
$open_b:=(Storage.Fnd.Out.paletteWindow#0) && (Storage.Fnd.Out.paletteProcess#0) && (Process state(Storage.Fnd.Out.paletteProcess)>=0)

// Not WINDOW LIST: it lists visible windows only, so a hidden palette read as
//   closed, the registry was cleared, and the menu could never show it again.
If ($open_b)
	$open_b:=(Process number("$Fnd_Out_ViewOptions")=Storage.Fnd.Out.paletteProcess)
End if

If (Not($open_b)) && ((Storage.Fnd.Out.paletteWindow#0) || (Storage.Fnd.Out.paletteProcess#0))
	Use (Storage.Fnd.Out)
		Storage.Fnd.Out.paletteWindow:=0
		Storage.Fnd.Out.paletteProcess:=0
	End use
End if
