//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsLoad () --> $state_o : Object

// The single read path for a table's View Options pref (machine scope, key
//   Fnd_Out_<Table>Default), for the currently active table
//   (Fnd.out.currentTable). Always returns a complete object - see
//   Fnd_Out_ViewOptionsWithDefaults - whether or not anything was saved yet.

// Access: Private

// Parameters: None

// Returns:
//   $state_o : Object : columns, layout, edited, visibleColumns, fontName, textSize,
//               rowHeight, collapsed, layouts

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE()->$state_o : Object

var $saved_o : Object

$saved_o:=Fnd_Out_PrefRead(Fnd.out.currentTable)

$state_o:=Fnd_Out_ViewOptionsWithDefaults($saved_o)
