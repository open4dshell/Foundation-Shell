//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_MaxRelationDepth ($inDepth_i : Integer)

// Developer configuration hook: sets how many relations deep the View
//   Options palette looks for candidate columns on the current table. 1
//   offers "invoice.Total" but not "invoice.contact.LastName"; 0 offers the
//   table's own fields only. The default, when this is never called, is 5.

// Call from wherever the host configures Fnd_Out for a table (alongside
//   Fnd_Out_AddField calls). Mutates the in-memory developer configuration
//   only, exactly as Fnd_Out_HideField does.

// Access: Shared

// Parameters:
//   $inDepth_i : Integer : The most relations a candidate's path may cross

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-19
// ----------------------------------------------------

#DECLARE($inDepth_i : Integer)

var $config_o : Object

Fnd_Out_Init

If (Fnd.out.currentTable=0)
	Fnd.out.currentTable:=Table(Fnd_Gen_CurrentTable)
End if

$config_o:=Fnd_Out_DevConfigForTable(Fnd.out.currentTable)
$config_o.maxRelationDepth:=$inDepth_i
