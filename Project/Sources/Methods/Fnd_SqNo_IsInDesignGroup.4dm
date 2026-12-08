//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_IsInDesignGroup --> Boolean

// Returns True if the current user is the Designer or in a group
//    with a name that implies he's a designer.

// Access: Private

// Parameters: None

// Returns: 
//   $isDesigner_b : Boolean : True if the user is a Designer

// Created by Dave Batton on Nov 19, 2003
// Modified by Dave Batton on Jun 16, 2004
//   Localized the "Designer" current user name.
//   Simplified the Case statement by using wildcards.
// Modified by Gary Boudreaux on Mar 2, 2009
//  Use localized Lists to check for Designer
//  Add entry to 3 Lists: Fnd_SqNo, Fnd_SqNo_EN, Fnd_SqNo_FR to define the words for Designer
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

// Add some localized group names.


#DECLARE()->$isDesigner_b : Boolean

If (Fnd_Shell_IsPreemptive)
	$isDesigner_b:=Fnd_Gen_AskCooperative(Current method name)
	
Else 
	//%T-
	Case of 
		: (Current user=Fnd_Gen_GetString("Fnd_SqNo"; "Designer"))  //Gary Boudreaux - Mar 2, 2009  `was Get indexed string(133;1))  ` DB040616
			$isDesigner_b:=True
		
		: (User in group(Current user; "Design @"))
			$isDesigner_b:=True
		
		: (User in group(Current user; "Development @"))
			$isDesigner_b:=True
		
		Else 
			$isDesigner_b:=False
	End case
	//%T+
End if 
