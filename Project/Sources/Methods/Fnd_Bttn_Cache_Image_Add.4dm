//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_Cache_Image_Add (composite name; image)

// Adds an image to the RAM cache of button images.

// Access: Private

// Parameters: 
//   $compositeName_t : Text : The name returned by the Fnd_Bttn_GetPictureName function
//   $image_pic : Picture : The picture to add to the cache

// Returns: Nothing

// Created by Mark Mitchenall on 20/9/01
//   Original Method Name: rollover_Cache_Image_Add
//   Part of the toolbar_Component, ©2001 mitchenall.com
//   Used with permission.
// Modified by Dave Batton on Feb 20, 2004
//   Updated specifically for use by the Foundation Shell.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($compositeName_t : Text; $image_pic : Picture)

var $width_i; $height_i : Integer
var $entry_o : Object

$entry_o:=Fnd.Bttn.cache.query("name = :1"; $compositeName_t).first()

If ($entry_o=Null)
	$entry_o:=New object("name"; $compositeName_t)
	Fnd.Bttn.cache.push($entry_o)
Else 
	Fnd.Bttn.cacheTotalSize:=Fnd.Bttn.cacheTotalSize-$entry_o.size  // The old picture is replaced below.
End if 

PICTURE PROPERTIES($image_pic; $width_i; $height_i)

$entry_o.picture:=$image_pic
$entry_o.width:=$width_i
$entry_o.size:=Picture size($image_pic)
$entry_o.tickcount:=Tickcount

Fnd.Bttn.cacheTotalSize:=Fnd.Bttn.cacheTotalSize+$entry_o.size
Fnd.Bttn.cacheTotalMisses:=Fnd.Bttn.cacheTotalMisses+1

// Clear any old images which now shouldn't be in the cache.
Fnd_Bttn_Cache_GarbageCollec
