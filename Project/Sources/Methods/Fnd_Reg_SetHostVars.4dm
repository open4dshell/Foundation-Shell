//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_SetHostVars (->text; ->text; ->text; ->text; ->longint; ->longint; ->longint)

// Called by the Buy Now button method of the Fnd_Reg_DemoDialog form to
//   pass some pointers to host variables to the component.

// Access: Shared

// Parameters: 
//   $hostFeatureName_ptr : Pointer : Host feature name
//   $hostMessage1_ptr : Pointer : Host message 1
//   $hostMessage2_ptr : Pointer : Host message 2
//   $hostCountDown_ptr : Pointer : Host count down
//   $hostOKButton_ptr : Pointer : Host OK button
//   $hostRegisterButton_ptr : Pointer : Host Register button
//   $hostBuyNow_ptr : Pointer : Host Buy Now button

// Returns: Nothing

// Created by Dave Batton on Oct 8, 2007
// Modified by Gary Boudreaux on Dec 22, 2008
//   Added parameter descriptions and added 7th parameter to line 1 in header info
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($hostFeatureName_ptr : Pointer; $hostMessage1_ptr : Pointer; $hostMessage2_ptr : Pointer; $hostCountDown_ptr : Pointer; $hostOKButton_ptr : Pointer; $hostRegisterButton_ptr : Pointer; $hostBuyNow_ptr : Pointer)

Fnd_Reg_Init

Fnd.Reg.HostFeatureName_ptr:=$hostFeatureName_ptr
Fnd.Reg.HostMessage1_ptr:=$hostMessage1_ptr
Fnd.Reg.HostMessage2_ptr:=$hostMessage2_ptr
Fnd.Reg.HostCountDown_ptr:=$hostCountDown_ptr
Fnd.Reg.HostOKButton_ptr:=$hostOKButton_ptr
Fnd.Reg.HostRegisterButton_ptr:=$hostRegisterButton_ptr
Fnd.Reg.HostBuyNowButton_ptr:=$hostBuyNow_ptr
