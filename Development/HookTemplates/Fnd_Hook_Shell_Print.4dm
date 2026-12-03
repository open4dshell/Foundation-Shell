// ----------------------------------------------------
// Project Method: Fnd_Hook_Shell_Print

// This hook is called to build the shell's Print dialog.

// Foundation shows the commands from this method in its dialog, once the method has run.
//   Every user can open the dialog; a command inside the administrator test is offered only to
//   the Designer, the Administrator and the Administration group. Comment out a standard command
//   to hide it; add your own by calling Fnd_List_AddItem.

// The method you name must be shared ("Shared by components and host database"):
//   Foundation runs it from the component, which cannot see a method that is not.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

//MARK: Example code
// See https://foundation.open4dshell.com/docs/list

//Fnd_List_AddItem("My Report"; "MyMethod")
//Fnd_List_SortList("asc")  // Sort the commands: "asc", "desc" or "none" (the order they were added)

//MARK:- Foundation's commands
// Who sees what: every user can open the Print dialog. A command added inside the
//   If below is offered only to the Designer, the Administrator and members of the
//   Administration group; a command added outside it is offered to every user. Move
//   anything that should not be in every user's hands (a report that shows salaries,
//   say, or the editors themselves) inside the If, and wrap sensitive commands in
//   your own code below in the same test.
// Comment out any command you don't want offered at all. To offer only your own
//   commands, leave this section as it is and call Fnd_List_Clear at the start of your
//   code below: it drops every command added here.

If ((Current user="Designer") || (Current user="Administrator") || (User in group(Current user; "Administration")))  // Administrators only
	// Nothing here yet: Foundation offers both editors to every user.
End if 

// Every user:

// 4D's Quick Report Editor:
Fnd_List_AddItem(Fnd_Loc_GetString("Fnd_Shell"; "ReportEditor"); "Fnd_Prnt_QuickReportEditor")

// 4D's Label Editor:
Fnd_List_AddItem(Fnd_Loc_GetString("Fnd_Shell"; "LabelEditor"); "Fnd_Prnt_LabelEditor")

//MARK:- End of Foundation's commands

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code
