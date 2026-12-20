//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_AddEntry (text1{; text2..textN; options})

// Call this method to add a new entry to the log file. 
//   Safe to call even if we're not currently logging activity.

// Access: Shared

// Parameters: 
//   $1..N : Variant : Text columns; an options object supplies logLabel, logLevel,
//      destinations and flushNow. Numeric severity and Boolean flush are also accepted.
//      Last metadata value wins. Existing text calls retain their columns.
//
// Batching defaults on. Timestamp is local; severity and machine columns are opt-in.

// Returns: None

// Created by Dave Batton on May 25, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// ==== BEGIN COMPILER DECLARATION BLOCK
// ---- 4D 20 R3 and later
#DECLARE( ...  : Variant)
// ---- 4D 20 R2 and earlier
//C_VARIANT(${1})
// ==== END COMPILER DECLARATION BLOCK
var $columns_c : Collection
var $options_o; $value_o; $entry_o : Object
var $i : Integer
var $key_t : Text
$columns_c:=New collection
$options_o:=New object
For ($i; 1; Count parameters)
	Case of 
		: (Value type(${$i})=Is text)
			$columns_c.push(${$i})
		: (Value type(${$i})=Is object)
			$value_o:=${$i}
			If ($value_o#Null)
				For each ($key_t; $value_o)
					$options_o[$key_t]:=$value_o[$key_t]
				End for each 
			End if 
		: (Value type(${$i})=Is boolean)
			$options_o.flushNow:=${$i}
		: ((Value type(${$i})=Is real) || (Value type(${$i})=Is longint))
			$options_o.logLevel:=${$i}
	End case 
End for 
$entry_o:=Fnd_Log_Entry($columns_c; $options_o)
If ($entry_o#Null)
	Fnd_Log_DispatchEntry($entry_o)
End if 
