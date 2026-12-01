//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Compiler_DeleteThese

// Method to stash variables and methods that can (or should) be deleted
// but have not been deleted yet pending code review

// Access: Private


// Created by Wayne Stewart (2021-07-26)
// ----------------------------------------------------




var _DeleteMe : Boolean
// This variable is not to be deleted but can be added to a method as a flag
_DeleteMe:=True
// however this should not be called: 
_DeleteMe:=False  // It's too confusing

var _RefactorMe : Boolean  // Not currently used, but we could

If (False)
	// Add methods here that should be deleted or considered for deletion
	
	
End if 