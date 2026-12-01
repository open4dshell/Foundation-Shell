//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffEsc ($text_t : Text) --> $escaped_t : Text

// Escapes &, <, >, double and single quotes for HTML.

// Access: Private

// Parameters:
//   $text_t : Text : The text to escape

// Returns:
//   $escaped_t : Text : Text safe to place in HTML, in an attribute too

// Created by Wayne Stewart (Claude) on 2026-11-23
// ----------------------------------------------------

#DECLARE($text_t : Text) -> $escaped_t : Text

$escaped_t:=Replace string($text_t; "&"; "&amp;"; *)
$escaped_t:=Replace string($escaped_t; "<"; "&lt;"; *)
$escaped_t:=Replace string($escaped_t; ">"; "&gt;"; *)
$escaped_t:=Replace string($escaped_t; Char(Double quote); "&quot;"; *)
$escaped_t:=Replace string($escaped_t; "'"; "&#39;"; *)
