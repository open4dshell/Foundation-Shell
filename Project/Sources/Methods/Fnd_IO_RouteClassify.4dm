//%attributes = {"invisible":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_RouteClassify ($code_t : Text) --> Text

// Decides how an input form may be opened, from the form's code (its form method and object
//   methods run together). Comments are ignored. Returns "modify" when the code handles
//   On Validate without calling Fnd_Hook_IO_OnValidate, else "dialog".

// Access: Private

// Parameters:
//   $code_t : Text : The form's code

// Returns:
//   $route_t : Text : "dialog" or "modify"

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($code_t : Text)->$route_t : Text

var $stripped_t : Text

$route_t:="dialog"

// Most code never mentions On Validate; only that code is worth reading character by character
If (Position("On Validate"; $code_t)>0)
	$stripped_t:=Fnd_IO_StripComments($code_t)

	// A plain match also finds the tokenised form, On Validate:K2:3
	If ((Position("On Validate"; $stripped_t)>0) && (Position("Fnd_Hook_IO_OnValidate"; $stripped_t)=0))
		$route_t:="modify"
	End if
End if
