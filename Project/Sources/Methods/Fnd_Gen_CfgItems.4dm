//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgItems --> Collection

// The one list of what Fnd_Dev_Configurator offers, in the order shown. Each element is an
//   object with:
//   id         : Text    : A short key, unique in the list
//   name       : Text    : What the list shows
//   kind       : Text    : "install" (ticked, then carried out by Install) or "tool" (opened at once)
//   page       : Text    : The file in Resources/Fnd_Dev_Configurator that explains it
//   state      : Boolean : True when ticked for Install, or for a tool, when it has been opened
//   mark       : Text    : What the state column shows: a check mark or an empty text
//   available  : Boolean : False when the host cannot use it now
//   reason     : Text    : Why it is not available, empty when it is
//   done       : Boolean : True when the host already has what the item would install, so there
//                          is nothing to do; the state column then shows a minus sign
//   launch     : Text    : For a tool, the project method that opens it, in a process of its own
//   options    : Object  : The item's choices, present only for the items that have any
//   To add a tool, push one more object here and write its page; the dialog needs nothing else.
//   Reads the host's project files to decide what is available and what the options start as.
//   Call it in an interpreted project host.

// Access: Private

// Parameters: None

// Returns:
//   $items_c : Collection : The items

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE()->$items_c : Collection

var $mode_t : Text
var $projectHost_b; $startup_b; $exit_b : Boolean
var $item_o : Object
var $formStates_c : Collection
var $startup_file; $exit_file : 4D.File

$items_c:=New collection

$projectHost_b:=Folder("/PROJECT/"; *).folder("Sources").exists  // A binary host has no Forms folder to write to
$startup_file:=Folder(Get 4D folder(Database folder; *); fk platform path).file("Project/Sources/DatabaseMethods/onStartup.4dm")
$exit_file:=Folder(Get 4D folder(Database folder; *); fk platform path).file("Project/Sources/DatabaseMethods/onExit.4dm")
$startup_b:=$startup_file.exists
$exit_b:=$exit_file.exists

// Host forms
$item_o:=New object("id"; "forms"; "name"; "Host forms"; "kind"; "install"; "page"; "forms.html"; "available"; $projectHost_b; "reason"; "")
If ($projectHost_b)
	// Nothing to do when no form is missing and every one is Foundation's current version
	$formStates_c:=Fnd_Gen_HostFileStates.query("kind = :1"; "form")
	If (($formStates_c.length>0) && ($formStates_c.query("state # :1"; "current").length=0) && (Fnd_Gen_InstallerItems(True).query("kind = :1"; "form").length=0))
		$item_o.available:=False
		$item_o.done:=True
		$item_o.reason:="Every Foundation form in this database is the current version."
	End if
Else
	$item_o.reason:="This database is not a project, so it has no Forms folder."
End if
$items_c.push($item_o)

// Database methods
$item_o:=New object("id"; "startup"; "name"; "Database methods"; "kind"; "install"; "page"; "startup.html"; "available"; ($projectHost_b && ((Not($startup_b)) || (Not($exit_b)))); "reason"; "")
If (($startup_b) && ($exit_b))
	$item_o.done:=True
	$item_o.reason:="This database already has both On Startup and On Exit."
Else
	If (Not($projectHost_b))
		$item_o.reason:="This database is not a project."
	End if
End if
$items_c.push($item_o)

// Toolbar mode
$mode_t:=Fnd_Gen_CfgToolbarMode
If ($mode_t="")
	$mode_t:="classic"
End if
$item_o:=New object("id"; "toolbarMode"; "name"; "Toolbar mode"; "kind"; "install"; "page"; "toolbar-mode.html"; "available"; $projectHost_b; "reason"; "")
$item_o.options:=New object("mode"; $mode_t)
If (Not($projectHost_b))
	$item_o.reason:="This database is not a project."
End if
$items_c.push($item_o)

// Toolbar icon sets, each ticked when the host already has it
$item_o:=New object("id"; "iconSets"; "name"; "Toolbar icon sets"; "kind"; "install"; "page"; "icon-sets.html"; "available"; True; "reason"; "")
$item_o.options:=New object("classic"; Folder("/RESOURCES/Foundation/Toolbar/Classic"; *).exists; "modern"; Folder("/RESOURCES/Foundation/Toolbar/Lucide"; *).exists; "light"; Folder("/RESOURCES/Foundation/Toolbar/Phosphor"; *).exists)
$items_c.push($item_o)

// Hook methods
$items_c.push(New object("id"; "hooks"; "name"; "Hook methods"; "kind"; "tool"; "page"; "hooks.html"; "launch"; "Fnd_Gen_HookReview"; "available"; True; "reason"; ""))

// Toolbar icon converter
$items_c.push(New object("id"; "iconConverter"; "name"; "Toolbar icon converter"; "kind"; "tool"; "page"; "icon-converter.html"; "launch"; "Fnd_Gen_CfgIconConverter"; "available"; True; "reason"; ""))

// Reset preferences
$item_o:=New object("id"; "prefsReset"; "name"; "Reset Foundation preferences"; "kind"; "install"; "page"; "prefs-reset.html"; "available"; True; "reason"; "")
$item_o.options:=New object("window"; True; "layout"; True; "toolbar"; True)
$items_c.push($item_o)

For each ($item_o; $items_c)
	$item_o.state:=False
	$item_o.done:=Bool($item_o.done)
	$item_o.mark:=Choose($item_o.done; "➖"; "")
End for each
