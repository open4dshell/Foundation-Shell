//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgProgressNew (title; progress {; message}) --> Integer

// Opens 4D's progress bar for the Configurator and its icon converter, with Foundation's logo, the
//   title, progress and message given, in the foreground and centred over the current form's
//   window. Close it with Progress QUIT.

// Access: Private

// Parameters:
//   $title_t : Text : The title
//   $progress_r : Real : The progress, 0 to 1, or -1 for a bar that runs without end
//   $message_t : Text : The message (optional, default none)

// Returns:
//   $progress_i : Integer : The progress bar's reference

// Created by Wayne Stewart (Claude) on 2026-12-13
// ----------------------------------------------------

#DECLARE($title_t : Text; $progress_r : Real; $message_t : Text)->$progress_i : Integer

var $over_i; $window_i; $left_i; $top_i; $right_i; $bottom_i; $width_i; $height_i; $i : Integer
var $logo_pic : Picture
ARRAY LONGINT($before_ai; 0)
ARRAY LONGINT($after_ai; 0)

$over_i:=Current form window
WINDOW LIST($before_ai; *)

$progress_i:=Progress New
READ PICTURE FILE(File("/RESOURCES/logo.png").platformPath; $logo_pic)
Progress SET ICON($progress_i; $logo_pic)
Progress SET TITLE($progress_i; $title_t; $progress_r; $message_t; True)

If ($over_i>0)
	// The progress window is the one that was not open before; its size is assumed if it is not open yet
	$width_i:=400
	$height_i:=100
	WINDOW LIST($after_ai; *)
	$window_i:=0
	For ($i; 1; Size of array($after_ai))
		If (Find in array($before_ai; $after_ai{$i})<0)
			$window_i:=$after_ai{$i}
		End if
	End for

	If ($window_i>0)
		GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; $window_i)
		$width_i:=$right_i-$left_i
		$height_i:=$bottom_i-$top_i
	End if

	GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; $over_i)
	Progress SET WINDOW VISIBLE(True; ($left_i+(($right_i-$left_i-$width_i)\2)); ($top_i+(($bottom_i-$top_i-$height_i)\2)); True)
End if
