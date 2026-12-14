//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_WindowGeometry ({$geometry_o : Object}) --> $current_o : Object

// Sets, and returns, the position and size of the Select window. The dialog saves the
//   window's rectangle when it closes, so the next one opens the same size; pass the
//   returned object back in (perhaps after storing it in a preference) to carry it
//   between sessions. Pass Null to forget it and use the default size. Returns Null
//   when nothing has been set or saved.

// The object has windowLeft, windowTop, windowRight and windowBottom, all Integers.

// Access: Shared

// Parameters:
//   $geometry_o : Object : The rectangle to use, or Null to forget it (optional)

// Returns:
//   $current_o : Object : A copy of the current rectangle, or Null

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($geometry_o : Object)->$current_o : Object

Fnd_Slct_Init

If (Count parameters>=1)
	If ($geometry_o=Null)
		Fnd.Slct.geometry:=Null
	Else
		Fnd.Slct.geometry:=OB Copy($geometry_o)
	End if
End if

If (Fnd.Slct.geometry#Null)
	$current_o:=OB Copy(Fnd.Slct.geometry)
End if
