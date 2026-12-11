// ----------------------------------------------------
// Form Method: Fnd_Out_ViewOptionsList

// Hierarchical-listbox variant of the View Options palette (FND-72): the
//   same live palette as Fnd_Out_ViewOptions - Layout/Text size/Row height
//   popups and Reset to Standard, every control applying immediately through
//   Fnd_Out_ViewOptionsSend - with Show Columns drawn by one hierarchical
//   array listbox ("lb_columns") instead of a subform grid. Break rows give
//   the table/relation groups and their disclosure; a Boolean checkbox
//   column gives the visibility ticks; a second one, shown only in developer
//   mode, gives the offer ticks. Fnd_Out_ViewOptionsListBuild fills the
//   arrays from Form.candidates on every redraw.

// Sets Form.variant to "list" on load, before asking the front list to
//   publish, so Fnd_Out_ViewOptionsRedraw's Show Columns branch builds the
//   listbox rather than a subform. Window lifetime is handled by
//   Fnd_Out_ViewOptionsProcess around the DIALOG call; the tail call to
//   Fnd_Gen_FormMethod supplies close-box-as-Cancel and the On Activate menu
//   refresh.

// Created by Wayne Stewart (Claude) on 2026-09-17
//     FND-72 hierarchical listbox variant
// ----------------------------------------------------

var $left_i; $top_i; $right_i; $bottom_i : Integer

Case of 
		
	: (Form event code=On Load)
		Form.variant:="list"
		Fnd_Out_ViewOptionsSections("load")  // Toolbar and list sections, open or closed
		// A position saved while the advanced panel was open is 580 wide, but
		//   the palette always opens with it closed.
		GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; Current form window)
		SET WINDOW RECT($left_i; $top_i; $left_i+300; $bottom_i; Current form window)
		
		If (Storage.Fnd.Out.frontWindow#0)
			CALL FORM(Storage.Fnd.Out.frontWindow; "Fnd_Out_ViewOptionsPublish")
		End if 
		
End case 

Fnd_Gen_FormMethod
