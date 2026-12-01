//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Bttn_GetPictureName (icon name; label{; variation}) --> Text


// Creates a composite name for the picture which will be used to

//   reference it quickly in the cache.


// Access: Shared


// Parameters: 

//   $iconName_t : Text : The button icon name

//   $buttonLabel_t : Text : The button label name

//   $inVariation_t : Text : The variaton name (optional)


// Returns: 

//   $rolloverPictureName_t : Text : The cache picture name


// Created by Mark Mitchenall on 17/9/01

//   Original Method Name: rollover_GetPictureName

//   Part of the toolbar_Component, ©2001 mitchenall.com

//   Used with permission.

// Modified by Dave Batton on Feb 20, 2004

//   Updated specifically for use by the Foundation Shell.

// Modified by Dave Batton on Apr 13, 2005

//   Added the new "variation" parameter to support Pref buttons.

//   Restored the Fnd_Bttn_Init call.

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($iconName_t : Text; $buttonLabel_t : Text; $inVariation_t : Text)->$rolloverPictureName_t : Text

var $variation_t : Text


If (Count parameters>=3)
	$variation_t:=$inVariation_t
Else 
	$variation_t:=""
End if 

Fnd_Bttn_Init  // DB050413


$rolloverPictureName_t:=Fnd.Bttn.style+"/"+Fnd.Bttn.platform+"/"+$iconName_t+"/"+$buttonLabel_t+"/"+$variation_t
