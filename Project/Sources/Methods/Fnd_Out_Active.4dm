//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_Active ({activate?}) --> Boolean

// Pass True to activate this component for the current process, or False to deactivate
//   for the current process. May also be called as a function to determine the current state.

// Access: Shared

// Parameters: 
//   $active : Boolean : Activate? (optional)

// Returns: 
//   $0 : Boolean : Active

// Created by Dave Batton on Nov 20, 2005
// Wayne Stewart 2022-04-21: Rewrite for ORDA
// ----------------------------------------------------

#DECLARE($active : Boolean) : Boolean

Fnd_Out_Init

If (Count parameters>=1)
	Fnd.out.active:=$active
End if 

return Fnd.out.active

