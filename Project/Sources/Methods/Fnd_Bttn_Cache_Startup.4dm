//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_Cache_Startup

// These arrays keep track of those Rollovers we've created in the application.  We
//   will only be rollovers as well need them, then not creating the picture again.  
//   This allows us to easily switch languages and have all the text in the rollovers
//   be easily converted without storing loads of pictures in different languages.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Mark Mitchenall on 17/9/01
//   Original Method Name: rollover_Cache_Startup
//   Part of the toolbar_Component, ©2001 mitchenall.com
//   Used with permission.
// Modified by Dave Batton on Feb 20, 2004
//   Updated specifically for use by the Foundation Shell.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// Each entry: {name; picture; width; size; tickcount}. The tickcount is when the
//   picture was last used, for Fnd_Bttn_Cache_GarbageCollec.
Fnd.Bttn.cache:=New collection

// At startup, the cache is empty.
Fnd.Bttn.cacheTotalSize:=0

// These values can help you tune your cache to get the best performance from it.
Fnd.Bttn.cacheTotalHits:=0
Fnd.Bttn.cacheTotalMisses:=0
