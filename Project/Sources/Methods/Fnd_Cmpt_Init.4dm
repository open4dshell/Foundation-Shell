//%attributes = {"invisible":true,"folder":"Fnd_Cmpt","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Cmpt_Init

// Initializes both the process and interprocess variables used by
//   the Foundation compatibility routines.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 27, 2003
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Cmpt_Info method.
// Modified by Wayne Stewart, 2018-04-16 - Remove call to Fnd_Gen_ComponentCheck 
// ----------------------------------------------------

Fnd_Init  // All INIT methods need to start with this

If (Fnd.Cmpt.Initialized=Null)
	Fnd.Cmpt:=New object(\
		"Boolean"; False; \
		"Longint"; 0)
	
	Compiler_Fnd_Cmpt
	
	Fnd.Cmpt.Initialized:=True
	
End if 

If (Undefined(gCenterWind) | Undefined(gSafetyOn) | Undefined(gUpperWind))
	//   This will cause us problems, so we give them a value here.
	gCenterWind:=False
	gSafetyOn:=False
	gUpperWind:=False
	
End if 

