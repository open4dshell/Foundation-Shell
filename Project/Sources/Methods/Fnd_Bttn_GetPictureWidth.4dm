//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_GetPictureWidth (icon; text{; variation}) --> Number

// Returns the width of the rollover picture that uses the specified icon and text.

// Access: Shared

// Parameters: 
//   $inIconName_t : Text : The name of the icon
//   $buttonLabel_t : Text : The button label
//   $variation_t : Text : The button variation ("current" or "menu")

// Returns: 
//   $width_i : Longint : The width of the picture button.

// Created by Mark Mitchenall on 11/2/02
//   Original Method Name: rollover_GetIconDisabled
//   Part of the toolbar_Component, ©2001 mitchenall.com
//   Used with permission.
// Modified by Dave Batton on Feb 20, 2004
//   Updated specifically for use by the Foundation Shell.
// Modified by Dave Batton on Nov 18, 2005
//   Added the new variation parameter.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inIconName_t : Text; $buttonLabel_t : Text; $variation_t : Text)->$width_i : Integer

var $height_i : Integer
var $entry_o : Object
var $iconName_t; $rolloverPictureName_t; $styleName_t : Text
var $rolloverButton_pic : Picture

$iconName_t:=$inIconName_t
If (Count parameters>=3)
End if 

Fnd_Bttn_Init

$width_i:=0
$iconName_t:=Fnd_Bttn_GetSizedIconName($iconName_t)

$rolloverPictureName_t:=Fnd_Bttn_GetPictureName($iconName_t; $buttonLabel_t; $variation_t)

//Now find out if the picture has been created already
$entry_o:=Fnd.Bttn.cache.query("name = :1"; $rolloverPictureName_t).first()

If ($entry_o#Null)
	$width_i:=$entry_o.width
Else 
	$rolloverButton_pic:=Fnd_Bttn_GetPicture($iconName_t; $buttonLabel_t; $variation_t)
	PICTURE PROPERTIES($rolloverButton_pic; $width_i; $height_i)
End if 
