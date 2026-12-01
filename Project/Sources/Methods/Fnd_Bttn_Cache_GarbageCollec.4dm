//%attributes = {"invisible":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_Cache_GarbageCollec

//If the cache goes over it's maximum size, this method deletes the oldest images 
//until it's back within it's limit.  This is called whenever an image is added to
//the cache.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Mark Mitchenall on 20/9/01
//   Original Method Name: rollover_Cache_GarbageCollect
//   Part of the toolbar_Component, ©2001 mitchenall.com
//   Used with permission.
// Modified by Dave Batton on Feb 20, 2004
//   Updated specifically for use by the Foundation Shell.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $oldestFirst_c : Collection
var $entry_o : Object
var $maximum_i : Integer

$maximum_i:=Num(Storage.Fnd.Bttn.cacheMaximumSize)

If (Fnd.Bttn.cacheTotalSize>$maximum_i)
	// The oldest images go first, but the icon pictures are kept as long as
	//   possible as they take the longest to generate. The last entry is kept.
	$oldestFirst_c:=Fnd.Bttn.cache.orderBy("tickcount asc")

	For each ($entry_o; $oldestFirst_c) While ((Fnd.Bttn.cacheTotalSize>$maximum_i) & (Fnd.Bttn.cache.length>1))
		If ($entry_o.name#"iconPicture@")
			Fnd_Bttn_Cache_Image_Delete($entry_o.name)
		End if
	End for each

	// Now the icon pictures, if we're still out of cache space.
	$oldestFirst_c:=Fnd.Bttn.cache.orderBy("tickcount asc")

	For each ($entry_o; $oldestFirst_c) While ((Fnd.Bttn.cacheTotalSize>$maximum_i) & (Fnd.Bttn.cache.length>1))
		Fnd_Bttn_Cache_Image_Delete($entry_o.name)
	End for each
End if
