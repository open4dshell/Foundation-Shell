//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_WindowGeometry ({$geometry_o : Object}) --> $current_o : Object

// Sets, and returns, the rectangle of the Select window. By default each Select window
//   is sized from its columns and the number of records, so nothing is set. Pass a
//   rectangle to make every following Select window that width and height instead; it is
//   kept for the process, as the icon is, and is not forgotten when a dialog closes. Pass
//   Null to forget it and size from the contents again.

// With no parameter it returns the rectangle the last Select window had when it closed,
//   position and size, or, if no window has closed since, the one set. Pass what it
//   returns back in (perhaps after storing it in a preference) to carry a size between
//   sessions. A window's closing rectangle never sizes the next one. Returns Null when
//   nothing has been set or saved.

// The object has windowLeft, windowTop, windowRight and windowBottom, all Integers.

// Access: Shared

// Parameters:
//   $geometry_o : Object : The rectangle to use, or Null to forget it (optional)

// Returns:
//   $current_o : Object : A copy of the last closing rectangle or else the one set, or Null

// Created by Wayne Stewart (Claude) on 2026-12-14
// Wayne Stewart (Claude), 2026-12-15 - The size is a request that overrides the contents; the closing rectangle is only returned
// ----------------------------------------------------

#DECLARE($geometry_o : Object)->$current_o : Object

Fnd_Slct_Init

If (Count parameters>=1)
	Fnd.Slct.lastGeometry:=Null  // So what comes back is what was set
	If ($geometry_o=Null)
		Fnd.Slct.geometry:=Null
	Else
		Fnd.Slct.geometry:=OB Copy($geometry_o)
	End if
End if

If (Fnd.Slct.lastGeometry#Null)
	$current_o:=OB Copy(Fnd.Slct.lastGeometry)
Else
	If (Fnd.Slct.geometry#Null)
		$current_o:=OB Copy(Fnd.Slct.geometry)
	End if
End if
