//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_Cache_Image_Delete (composite image name)

//Deletes an image from the cache using its composite name as the key.

// Access: Private

// Parameters: 
//   $compositeName_t : Text : The image name returned by Fnd_Bttn_GetPictureName

// Returns: Nothing

// Created by Mark Mitchenall on 17/9/01
//   Original Method Name: rollover_Cache_Image_Delete
//   Part of the toolbar_Component, ©2001 mitchenall.com
//   Used with permission.
// Modified by Dave Batton on Feb 20, 2004
//   Updated specifically for use by the Foundation Shell.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($compositeName_t : Text)

var $indices_c : Collection

$indices_c:=Fnd.Bttn.cache.indices("name = :1"; $compositeName_t)

If ($indices_c.length>0)
	// Adjust the cache size, then drop the entry.
	Fnd.Bttn.cacheTotalSize:=Fnd.Bttn.cacheTotalSize-Fnd.Bttn.cache[$indices_c[0]].size
	Fnd.Bttn.cache.remove($indices_c[0])
	
Else 
	Fnd_Gen_BugAlert(Current method name; "Attempted to delete an image not in cache.")
End if 
