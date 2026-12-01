//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_CreateButton (->button object; ->picture variable; icon name; label)

// Helps the developer create and size a picture button created with the
//   Foundation Buttons component.  
// Creates the image needed from the icon name and label, assigns it to the picture
//   variable, then assigns the picture variable to the button.

// Access: Shared

// Parameters: 
//   $button_ptr : Pointer : The form button object
//   $picture_ptr : Pointer : A picture variable
//   $iconName_t : Text : An icon name
//   $label_t : Text : Any text

// Returns: Nothing

// Created by Dave Batton on Feb 20, 2005
// Modified by Gary Boudreaux on Dec 21, 2008
//   Corrected parameter list in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($button_ptr : Pointer; $picture_ptr : Pointer; $iconName_t : Text; $label_t : Text)

var $pictureVarName_t : Text
var $left_i; $top_i; $right_i; $bottom_i; $width_i; $height_i; $tableNumber_i; $fieldNumber_i : Integer


// Fnd_Bttn_GetPicture will call Fnd_Bttn_Init for us.

// Assign an image to the picture variable.
$picture_ptr->:=Fnd_Bttn_GetPicture($iconName_t; $label_t)

// Resize the button to fit the picture.
PICTURE PROPERTIES($picture_ptr->; $width_i; $height_i)
OBJECT GET COORDINATES($button_ptr->; $left_i; $top_i; $right_i; $bottom_i)
$right_i:=$left_i+$width_i
$bottom_i:=$top_i+($height_i/4)
OBJECT MOVE($button_ptr->; $left_i; $top_i; $right_i; $bottom_i; *)

// Set the object properties to behave properly.
RESOLVE POINTER($picture_ptr; $pictureVarName_t; $tableNumber_i; $fieldNumber_i)

OBJECT SET FORMAT($button_ptr->; "1;4;"+$pictureVarName_t+";176;0")  // cols;lines;picture;flags;ticks