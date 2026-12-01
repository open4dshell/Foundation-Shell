//%attributes = {"invisible":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_Init

// Builds Storage.Fnd.Bttn (the picture paths and the cache limit, shared by every
//   process) and Fnd.Bttn (this process's picture cache and the settings of the
//   current style and platform; Fnd_Bttn_SetVariables fills the settings in).

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Aug 29, 2003
// Modified by Dave Batton on Jun 25, 2004
//   Updated to version 4.0.3.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Bttn_Info method.
// [1] Added by: John Craig (12/10/09) - to use external image library
// Mod by Wayne Stewart, (2021-04-04) - Remove picture export routines
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Init  // All Init methods must include this method

If ((Storage.Fnd.Bttn=Null) || (Not(Bool(Storage.Fnd.Bttn.Initialized))))  // So we only do this once per session.
	Use (Storage.Fnd)
		If (Storage.Fnd.Bttn=Null)
			Storage.Fnd.Bttn:=New shared object
		End if
		Use (Storage.Fnd.Bttn)
			// The component's own pictures. [1] Added by: John Craig (12/10/09)
			Storage.Fnd.Bttn.picturePath:=Get 4D folder(Current resources folder)+"Fnd_Bttn_Pictures"+Folder separator
			Storage.Fnd.Bttn.altPicturePath:=String(Storage.Fnd.Bttn.altPicturePath)  // The host's, set through Fnd_Bttn_AlternativePicturePath; kept if a reload got here first.
			// The size of each process's picture cache. This really depends on how much
			//   available memory you've got in 4D or 4D Client.
			Storage.Fnd.Bttn.cacheMaximumSize:=2048*1024
			Storage.Fnd.Bttn.Initialized:=True
		End use
	End use
End if

If (Fnd.Bttn=Null)  // So we only do this once per process. It is made first, so the Fnd_Bttn_Platform call below finds it.
	Fnd.Bttn:=New object  // This process's picture cache and button settings.
	Fnd_Bttn_Cache_Startup
	
	Fnd.Bttn.style:="Large"
	Fnd.Bttn.platform:=""  // Fnd_Bttn_Platform("Auto") sets it below.
	
	// The position offsets of the four frames of a button: normal, clicked,
	//   mouse over, disabled. Element 0 is not used, so the frame number is the index.
	Fnd.Bttn.horizontalShift:=New collection(0; 0; 0; 0; 0)
	Fnd.Bttn.verticalShift:=New collection(0; 0; 0; 0; 0)
	
	Fnd_Bttn_Platform("Auto")  // Set the default button style name.
End if 
