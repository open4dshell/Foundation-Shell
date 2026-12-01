//%attributes = {"invisible":true,"folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FontDiscovery

// Discovers the native fonts on this computer 

// Access: Private

// Created by Wayne Stewart (2019-06-22)
// ----------------------------------------------------



var $WindowID_i : Integer
var $Form_t : Text

$Form_t:="Fnd_FontDiscovery"

$WindowID_i:=Open window(Screen width(*)+10; Screen height(*)+10; -1; -1; Plain fixed size window)
DIALOG($Form_t)
CLOSE WINDOW