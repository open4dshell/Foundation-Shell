//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_CacheMaximumSize {(New Cache size)}  --> longint

// Allows you to get and set the maximum cache size
//   The default (and minimum) is 2 MB (2048*1024)

// Access: Shared

// Parameters: 
//   $inNewCacheSize_i : longint : The new cache size

// Returns: 
//   $bttnCacheMaximumSize_i : longint : The cache size

// Created by Wayne Stewart (2016-11-17)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// Wombat

#DECLARE($inNewCacheSize_i : Integer)->$bttnCacheMaximumSize_i : Integer

Fnd_Bttn_Init

If (Count parameters=1)
	If ($inNewCacheSize_i>(2048*1024))
		Use (Storage.Fnd.Bttn)
			Storage.Fnd.Bttn.cacheMaximumSize:=$inNewCacheSize_i
		End use 
	End if 
End if 

$bttnCacheMaximumSize_i:=Num(Storage.Fnd.Bttn.cacheMaximumSize)
