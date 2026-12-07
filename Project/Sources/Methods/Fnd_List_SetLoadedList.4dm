//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_SetLoadedList ($listRef_i : Integer)

// Called by the host's formula, through Fnd_Host_ExecuteFormula, to hand a list
//   reference loaded in the host back to Foundation's list routines, which read it
//   from Fnd.List.loadedListRef. Host code should not call it.

// Access: Shared

// Parameters:
//   $listRef_i : Integer : The list reference the host loaded

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-02
// ----------------------------------------------------

#DECLARE($listRef_i : Integer)

Fnd.List.loadedListRef:=$listRef_i
