//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsSave ($inState_o : Object)

// The single write path for a table's View Options definition: fills in
//   defaults through Fnd_Out_ViewOptionsWithDefaults, then saves to the
//   table's own file (Fnd_Out_PrefWrite). Every
//   View Options write - Fnd_Out_LayoutApply, Save As, Rename, Delete, an
//   "offer" toggle in developer mode, and so on - goes through here, so the
//   pref can never end up with a property missing that a later read expects.

// Access: Private

// Parameters:
//   $inState_o : Object : The state to save, as built by
//               Fnd_Out_ViewOptionsWithDefaults or a caller extending it

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inState_o : Object)

var $state_o : Object

$state_o:=Fnd_Out_ViewOptionsWithDefaults($inState_o)

Fnd_Out_PrefWrite(Fnd.out.currentTable; $state_o)
