//%attributes = {"invisible":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Compiler_Fnd_FCS

// Compiler declarations for the Fnd_FCS module.

// The parameter typing entries below are commented out on purpose.

// They are repeated here so the Fnd_FCS module arrives complete.

// Copy them from here to another Compiler_ method, if you don't have Direct
//   Typing, and uncomment them there. That way changes made here won't trigger
//   a sync crisis whenever you swap between 4D versions.

// Leave the copies here commented, whatever the destination decides. This
//   method is inside the Fnd_FCS folder, which devSync pairs by name, so an
//   edit here is drift; and from 20 R7 a live C_XX(MethodName; $1) is an error
//   rather than merely redundant, with no toggle covering this file.

// This project is its own worked example. Its live entries are in
//   Compiler_Fnd_MethodParameters - Foundation's, not this folder's - inside
//   the block Fnd_FCS_ToggleTypingBlock switches by version.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (2019-10-30)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

//	C_OBJECT(Fnd_FCS_CommandTableUpdate; $0)
//
//	C_TEXT(Fnd_FCS_CompilationPath; $0)
//
//	C_BOOLEAN(Fnd_FCS_CompilerCheck; $1)
//	C_TEXT(Fnd_FCS_CompilerCheck; $2; $3; $4)
//
//	C_BOOLEAN(Fnd_FCS_ConfirmListExists; $0)
//	C_TEXT(Fnd_FCS_ConfirmListExists; $1)
//
//	C_BOOLEAN(Fnd_FCS_GetCommandNames; $1)
//	C_OBJECT(Fnd_FCS_GetCommandNames; $0)
//
//	C_TEXT(Fnd_FCS_Info; $1; $0)
//
//	C_BOOLEAN(Fnd_FCS_Manifest; $1)
//	C_TEXT(Fnd_FCS_Manifest; $0)
//
//	C_OBJECT(Fnd_FCS_ParseParameterLine; $0)
//	C_TEXT(Fnd_FCS_ParseParameterLine; $1)
//
//	C_OBJECT(Fnd_FCS_RequestEcho; $0)
//	C_TEXT(Fnd_FCS_RequestEcho; $1; $2)
//
//	C_BOOLEAN(Fnd_FCS_TestAssert; $1)
//	C_TEXT(Fnd_FCS_TestAssert; $2)
//
//	C_TEXT(Fnd_FCS_TestRunner; $1; $2)
//
//	C_OBJECT(Fnd_FCS_VersionCapabilities; $0)
//	C_TEXT(Fnd_FCS_VersionCapabilities; $1)
//
//	C_BOOLEAN(Fnd_FCS_WriteDocumentation; $2; $3; $4; $5)
//	C_VARIANT(Fnd_FCS_WriteDocumentation; $1)  // An options object, or the method name as text
//
//	C_TEXT(Fnd_FCS_WriteFailedResult; $1; $2; $3)
