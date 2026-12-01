//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_OpenLayoutChoice ($inPref_o : Object; $inConfig_o : Object; $inShared_o : Object) --> $name_t : Text

// Decides which layout Fnd_Out_OpenDialog should open with, factored out of
//   it so the precedence can be exercised headlessly. Precedence: a saved
//   pref state with a non-empty visibleColumns wins (its own layout name, or
//   "Standard" if it didn't record one or has been edited since); otherwise a built-in layout marked
//   default:True; otherwise a shared layout marked default:True; otherwise
//   "Standard".

// Access: Private

// Parameters:
//   $inPref_o : Object : The saved Fnd_Out_<Table>Default pref, or Null
//   $inConfig_o : Object : The developer configuration (builtInLayouts), or Null
//   $inShared_o : Object : The shared layouts object (layouts), or Null

// Returns:
//   $name_t : Text : The layout name Fnd_Out_OpenDialog should apply

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inPref_o : Object; $inConfig_o : Object; $inShared_o : Object)->$name_t : Text

var $builtInDefault_o; $sharedDefault_o : Object

$name_t:="Standard"

If ($inPref_o#Null) && ($inPref_o.visibleColumns#Null) && ($inPref_o.visibleColumns.length>0)

	// An edited layout opens as the user left it: re-applying the named layout would undo the edits
	$name_t:=Choose(($inPref_o.layout#Null) && (Not(Bool($inPref_o.edited))); $inPref_o.layout; "Standard")

Else

	If ($inConfig_o#Null) && ($inConfig_o.builtInLayouts#Null)
		$builtInDefault_o:=$inConfig_o.builtInLayouts.query("default = :1"; True).first()
	End if

	If ($builtInDefault_o#Null)

		$name_t:=$builtInDefault_o.name

	Else

		If ($inShared_o#Null) && ($inShared_o.layouts#Null)
			$sharedDefault_o:=$inShared_o.layouts.query("default = :1"; True).first()
		End if

		If ($sharedDefault_o#Null)
			$name_t:=$sharedDefault_o.name
		End if

	End if

End if
