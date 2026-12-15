//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_WidthToKeep ($saved_o : Object; $openWidth_i : Integer; $closeWidth_i : Integer; $needWidth_i : Integer; $resized_b : Boolean; $refitted_b : Boolean) --> $keep_o : Object

// Works out the window width to remember for a Select dialog when it closes. A width the
//   user dragged the window to always wins, and stays until they drag it again or fit
//   the columns with Cmd-Option-R. Otherwise
//   the width follows what the dialog needed to show every column: it grows whenever that
//   is more, but shrinks only when more than 15% of the window was spare, so it does not
//   change with every search. Pure arithmetic, so it needs no window.

// The width is the true one, even if it is too wide for this screen: Fnd_Slct_WindowSize
//   limits it when the window opens.

// Access: Private

// Parameters:
//   $saved_o : Object : What is remembered now: width and byUser. Null if nothing is
//   $openWidth_i : Integer : The window's width when it opened
//   $closeWidth_i : Integer : The window's width when it closed
//   $needWidth_i : Integer : The width that would have shown every column
//   $resized_b : Boolean : Did the user resize the window?
//   $refitted_b : Boolean : Did the user fit the columns, without resizing the window since? (optional)

// Returns:
//   $keep_o : Object : What to remember, width and byUser, or Null to leave it as it is

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($saved_o : Object; $openWidth_i : Integer; $closeWidth_i : Integer; $needWidth_i : Integer; $resized_b : Boolean; $refitted_b : Boolean)->$keep_o : Object

var $width_i : Integer
var $byUser_b : Boolean

$keep_o:=Null
$width_i:=$openWidth_i
$byUser_b:=False
If ($saved_o#Null)
	$width_i:=Num($saved_o.width)  // Not the width it opened at, which a small screen may have limited
	$byUser_b:=Bool($saved_o.byUser)
End if

Case of
	: ($resized_b & ($closeWidth_i#$openWidth_i))  // Not if only the height was changed
		$keep_o:=New object("width"; $closeWidth_i; "byUser"; True)

	: ($refitted_b)
		$keep_o:=New object("width"; $needWidth_i; "byUser"; False)

	: ($byUser_b)
		// The user's width stays

	: ($needWidth_i>$width_i)
		$keep_o:=New object("width"; $needWidth_i; "byUser"; False)

	: (($needWidth_i*100)<($width_i*85))
		$keep_o:=New object("width"; $needWidth_i; "byUser"; False)
End case
