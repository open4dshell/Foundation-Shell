//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_BuyNowURL ({feature code{; URL}}) --> Text

// Allows the developer to get and set the URL to go to if the Buy Now button is clicked.

// Access: Shared

// Parameters: 
//   $inFeatureCode_t : Text : A feaure code (optional)
//   $inUrl_t : Text : The URL (optional)

// Returns: 
//   $buyNowURL_t : Text : The URL

// Created by Dave Batton on Apr 27, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text; $inUrl_t : Text)->$buyNowURL_t : Text

var $entry_o : Object

Fnd_Reg_Init

$entry_o:=Fnd_Reg_FeatureEntry((Count parameters>=1) ? $inFeatureCode_t : "")
If (Count parameters>=2)
	Use ($entry_o)
		$entry_o.buyNowURL:=$inUrl_t
	End use 
End if 

$buyNowURL_t:=String($entry_o.buyNowURL)
