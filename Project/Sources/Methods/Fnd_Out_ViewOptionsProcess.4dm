//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsProcess

// The View Options palette's own process method. Opens the one shared
//   floating palette window, registers it on Storage.Fnd.Out so every
//   Foundation window's Fnd_Menu_EnableDisableItems can find and front it,
//   and blocks in DIALOG for the palette's lifetime. Only
//   Fnd_Gen_LaunchAsNewProcess starts this - never call it directly.

// Position: reuses the saved rect for whichever form is opened (below) if
//   there is one; otherwise places the palette to the right of the front
//   list window, top aligned, 20pt gap - matching the settled design.

// Form: opens Storage.Fnd.Out.paletteForm if set, else the default
//   "Fnd_Out_ViewOptions". Fnd_Menu_ViewOptions sets paletteForm to
//   "Fnd_Out_ViewOptionsJson" before launching this process when the
//   Option/Alt key is held - see that method's header. Since only one
//   palette process exists at a time, this only takes effect when a new
//   process is actually launched: closing the current palette and reopening
//   with Option held is how a user switches variant.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
// Wayne Stewart (Claude), 2026-12-12 - shows the form again after a colour scheme change
// ----------------------------------------------------

var $windowRef_i : Integer
var $nil_ptr : Pointer
var $left_i; $top_i; $right_i; $bottom_i : Integer
var $listLeft_i; $listTop_i; $listRight_i; $listBottom_i : Integer
var $paletteWidth_i; $paletteHeight_i : Integer
var $formData_o : Object
var $formName_t : Text

Fnd_Out_Init

$formName_t:="Fnd_Out_ViewOptionsList"  // FND-72 2026-09-17: the hierarchical listbox palette
If (Value type(Storage.Fnd.Out.paletteForm)=Is text) && (Storage.Fnd.Out.paletteForm#"")
	$formName_t:=Storage.Fnd.Out.paletteForm
End if

Fnd_Wnd_Type(Palette form window)
Fnd_Wnd_UseSavedPosition("Fnd_Out_ViewOptions")  // one key whatever the form is called, so the saved rect survives a rename
HIDE PROCESS(Current process)  // opened at the form's design position, then moved; hidden so the move is not seen
$windowRef_i:=Fnd_Wnd_OpenFormWindow($nil_ptr; $formName_t)

Use (Storage.Fnd.Out)
	Storage.Fnd.Out.paletteWindow:=$windowRef_i
	Storage.Fnd.Out.paletteProcess:=Current process
End use

Fnd_Pref_GetWindow("Fnd_Out_ViewOptions"; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)

If (($left_i=0) & ($top_i=0) & ($right_i=0) & ($bottom_i=0))

	// No saved rect yet - place it to the right of the front list window, top aligned.
	GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; $windowRef_i)
	$paletteWidth_i:=$right_i-$left_i
	$paletteHeight_i:=$bottom_i-$top_i

	GET WINDOW RECT($listLeft_i; $listTop_i; $listRight_i; $listBottom_i; Storage.Fnd.Out.frontWindow)

	$left_i:=$listRight_i+20
	$top_i:=$listTop_i
	$right_i:=$left_i+$paletteWidth_i
	$bottom_i:=$top_i+$paletteHeight_i

	SET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; $windowRef_i)

Else

	// The palette branch of Fnd_Wnd_OpenFormWindow opens at the form's design
	//   position; the saved rect has to be applied here.
	SET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; $windowRef_i)

End if

// The grid subform's On Load fires before the palette's own, and its Form is
//   the object bound to the container (Form.grid), so that object must exist
//   before DIALOG runs. Blocking DIALOG: this process exists for the palette.
SHOW PROCESS(Current process)
// A colour scheme change cancels the form with Form.reopen set, and the form is
//   shown again in the same window: 4D does not repaint an open form for it.
Repeat 
	$formData_o:=New object("grid"; New object(\
		"candidates"; New collection; \
		"collapsed"; New object; \
		"gridMap"; New object; \
		"cloneNames"; New collection; \
		"developerMode"; False))
	DIALOG($formName_t; $formData_o)
Until (Not(Bool($formData_o.reopen)))

// The window is still open here. Saved with its own reference: the
//   process-window lookup in Fnd_Pref_SetWindow does not find a palette.
GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; $windowRef_i)
If (($right_i>$left_i) && ($bottom_i>$top_i))
	Fnd_Wnd_SavePosition("Fnd_Out_ViewOptions"; $windowRef_i)
End if
CLOSE WINDOW

Use (Storage.Fnd.Out)
	Storage.Fnd.Out.paletteWindow:=0
	Storage.Fnd.Out.paletteProcess:=0
End use
