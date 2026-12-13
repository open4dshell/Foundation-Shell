//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconHostLoad

// Fills the icon converter's list with the host's own toolbar pictures (see Fnd_Gen_CfgIconHostSet),
//   as if their folder had been dropped on it, but only the icons with an _a picture. The rows are
//   marked fromHost; those whose modern files already exist start with Convert unticked and say
//   "Already converted". Form.status says what was loaded. Does nothing when the host set no folder
//   or it is missing. Call it from the converter's On Load only.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

var $set_o; $icon_o : Object

$set_o:=Fnd_Gen_CfgIconHostSet

If ($set_o.icons>0)
	Fnd_Gen_CfgIconDrop($set_o.files; True)
	
	For each ($icon_o; Form.icons)
		If (Bool($icon_o.fromHost) && Bool($icon_o.exists))
			$icon_o.convert:=False
		End if 
	End for each 
	
	Form.status:="Loaded "+String($set_o.icons)+" icon"+Choose($set_o.icons=1; ""; "s")+" from this database's toolbar pictures ("+String($set_o.relative)+"); "+String($set_o.converted)+" already converted."
	Fnd_Gen_CfgIconUpdate
End if
