//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_BuyNowButton

// Gets called from the Buy Now buttons.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Mar 6, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Case of 
	: (Form event code=On Clicked)
		OPEN URL(String(Fnd.Reg.buyNowURL); *)
End case 