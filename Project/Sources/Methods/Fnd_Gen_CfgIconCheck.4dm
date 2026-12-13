//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconCheck (icon {; target})

// Brings an icon of the icon converter's list up to date after its name changed: takes the marks that
//   cannot be in a file name out of the name (/ \ : and the leading and trailing spaces), puts the
//   default name back if nothing is left, and sets exists and existsText from whether files of that
//   name are already in the folder (see Fnd_Gen_CfgIconExists): "exists" for a name that clashes, or
//   "Already converted" for an icon marked fromHost (the host's own toolbar picture).

// Access: Private

// Parameters:
//   $icon_o : Object : An icon of the list (see Fnd_Gen_CfgIconGroup), changed in place
//   $target_d : 4D.Folder : The folder the files are written to (optional, default the host's Resources/Foundation/Toolbar)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($icon_o : Object; $target_d : 4D.Folder)

var $name_t; $mark_t : Text

If ($icon_o#Null)
	$name_t:=String($icon_o.name)
	
	For each ($mark_t; New collection("/"; "\\"; ":"))
		$name_t:=Replace string($name_t; $mark_t; ""; *)
	End for each 
	
	While ((Length($name_t)>0) && (Substring($name_t; 1; 1)=" "))
		$name_t:=Substring($name_t; 2)
	End while 
	
	While ((Length($name_t)>0) && (Substring($name_t; Length($name_t); 1)=" "))
		$name_t:=Substring($name_t; 1; Length($name_t)-1)
	End while 
	
	If ($name_t="")
		$name_t:=Fnd_Gen_CfgIconName(String($icon_o.base))
	End if 
	
	$icon_o.name:=$name_t
	$icon_o.exists:=Fnd_Gen_CfgIconExists($name_t; $target_d)
	$icon_o.existsText:=Choose($icon_o.exists; Choose(Bool($icon_o.fromHost); "✅ Already converted"; "⚠️ exists"); "")
End if 
