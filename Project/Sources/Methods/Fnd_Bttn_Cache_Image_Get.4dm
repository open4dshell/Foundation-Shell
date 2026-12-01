//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Bttn_Cache_Image_Get (composite name) --> Picture


// Returns an image from the cache using its composite name.

// Modified from Mark's original design. This routine no longer displays an alert

//   if the image isn't found in the cache.  It just returns a blank image, so the 

//   developer needs to check to see if an image was returned.


// Access: Private


// Parameters: 

//   $name_t : Text : The name returned by the Fnd_Bttn_GetPictureName function


// Returns: 

//   $image_pic : Picture : The image from the cache


// Created by Mark Mitchenall on 17/9/01

//   Original Method Name: rollover_Cache_Image_Get

//   Part of the toolbar_Component, ©2001 mitchenall.com

//   Used with permission.

// Modified by Dave Batton on Feb 20, 2004

//   Updated specifically for use by the Foundation Shell.

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($name_t : Text)->$image_pic : Picture

var $entry_o : Object

// Find the composite name in the cache.
$entry_o:=Fnd.Bttn.cache.query("name = :1"; $name_t).first()

If ($entry_o#Null)
	// Get the picture from the cache.
	$image_pic:=$entry_o.picture
	
	// Update the last-used tickcount so that it doesn't get garbage collected too early.
	$entry_o.tickcount:=Tickcount
	
	// Update the cache hit value (for our own stats).
	Fnd.Bttn.cacheTotalHits:=Fnd.Bttn.cacheTotalHits+1
End if 

// A miss returns an empty picture.
