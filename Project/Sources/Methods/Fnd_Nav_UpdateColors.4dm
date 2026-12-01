//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Nav","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Nav_UpdateColors

// Updates the palette form's object colors from Storage.Fnd.Nav.buttons.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 1, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $numButtons_i; $buttonNumber_i; $color_i; $backgroundColor_i : Integer
var $textColor_i; $red_i; $green_i; $blue_i; $brightness_i : Integer
var $objectName_t : Text
var $button_o : Object

$numButtons_i:=Storage.Fnd.Nav.buttons.length
If ($numButtons_i>Num(Storage.Fnd.Nav.maxButtons))
	$numButtons_i:=Num(Storage.Fnd.Nav.maxButtons)
End if

For ($buttonNumber_i; 1; $numButtons_i)
	$button_o:=Storage.Fnd.Nav.buttons[$buttonNumber_i-1]
	$backgroundColor_i:=Num($button_o.backgroundColor)

	If ($backgroundColor_i=Background color)
		$color_i:=0x00DDDDDD  // Our default background color.
	Else
		$color_i:=$backgroundColor_i
	End if

	// The rectangle stays pale in a dark host while automatic text turns white,
	//   so automatic text is replaced by black or white to suit the rectangle.
	If (Num($button_o.foregroundColor)=Foreground color)
		$red_i:=($color_i >> 16) & 0x00FF
		$green_i:=($color_i >> 8) & 0x00FF
		$blue_i:=$color_i & 0x00FF
		$brightness_i:=(($red_i*299)+($green_i*587)+($blue_i*114))\1000
		If ($brightness_i>=128)
			$textColor_i:=0x0000
		Else
			$textColor_i:=0x00FFFFFF
		End if
	Else
		$textColor_i:=Num($button_o.foregroundColor)
	End if

	// No label fill: the rectangle alone carries the background.
	$objectName_t:="Fnd_Nav_Label"+String($buttonNumber_i)+"_t"
	OBJECT SET RGB COLORS(*; $objectName_t; $textColor_i; Background color none)

	$objectName_t:="Fnd_Nav_BackgroundRect"+String($buttonNumber_i)
	OBJECT SET RGB COLORS(*; $objectName_t; $color_i; $color_i)
End for
