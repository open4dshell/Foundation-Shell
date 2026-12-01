//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_Windows ({filter}) --> Collection

// Returns the live entries of the window registry, after dropping the dead ones.
//   Each entry is an object: window, process, processName, title, inMenu, closeable,
//   prime, disposable, slot and onClose.
// The result is a copy: changing it does not change the registry.

// Access: Shared

// Parameters:
//   $filter_o : Object : Return only entries having every property of this object, e.g. {process: 3} or {inMenu: True} (optional)

// Returns:
//   $windows_c : Collection : A non-shared collection of entry objects, oldest first

// Created by Wayne Stewart (Claude) on 2026-11-03
// ----------------------------------------------------

#DECLARE($filter_o : Object)->$windows_c : Collection

var $all_c : Collection
var $entry_o : Object
var $key_t : Text
var $match_b : Boolean

$windows_c:=[]

Fnd_Wnd_Init
Fnd_Wnd_Purge

$all_c:=Storage.Fnd.Wnd.windows.copy()

For each ($entry_o; $all_c)
	$match_b:=True
	
	If ($filter_o#Null)
		For each ($key_t; $filter_o)
			$match_b:=($match_b && ($entry_o[$key_t]=$filter_o[$key_t]))
		End for each 
	End if 
	
	If ($match_b)
		$windows_c.push($entry_o)
	End if 
End for each 
