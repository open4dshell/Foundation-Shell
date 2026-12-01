//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_SortList (order)

// Sorts the commands in the command dialog by name. Call it from the hook
//   that adds them (Fnd_Hook_Shell_Administration, Fnd_Hook_Shell_Print or
//   Fnd_Hook_Shell_SpecialFunctions). Pass "asc" for A to Z, "desc" for Z to A,
//   or "none" to show them in the order they were added, which is the default.

// Access: Shared

// Parameters:
//   $order_t : Text : "asc", "desc" or "none"

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-24
// ----------------------------------------------------

#DECLARE($order_t : Text)

Fnd_List_Init

Fnd.List.sortOrder:=Choose(($order_t="asc") || ($order_t="desc"); $order_t; "none")
