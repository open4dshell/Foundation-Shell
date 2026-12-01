//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_DeveloperTools

// Initialises any 

// Access: Private

// Created by Wayne Stewart (2017-03-24)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($mode_t : Text)

If (Not(Is compiled mode))
	ARRAY TEXT($Components_at; 0)
	COMPONENT LIST($Components_at)
	
	Case of 
		: ($mode_t="@Startup@")
			Fnd_FCS_SchedStart()
			
			// The running version settles both forms. compilation_path does not
			//   come into it: 20.7 leaves it at "4" while having neither Direct
			//   typing nor the ellipsis, and 21 R4 compiled at all four paths.
			var $capabilities_o : Object
			$capabilities_o:=Fnd_FCS_VersionCapabilities
			
			Fnd_FCS_ToggleDeclarationBlocks($capabilities_o.ellipsis; True)
			Fnd_FCS_ToggleTypingBlock($capabilities_o.directTyping; True)
			
			// True, so a constants rebuild restarts rather than putting a
			//   CONFIRM on worker 1. Nothing headless can dismiss that, and the
			//   scheduler never comes back up behind it. It restarts at most
			//   once: after the restart the stamp in the file matches the one in
			//   Fnd_FCS_Constants, so nothing is rebuilt and nothing restarts.
			Fnd_FCS_Constants(True)  // Update constants if needed
			
			var $commandTable_o : Object
			$commandTable_o:=Fnd_FCS_CommandTableUpdate  // Update commands.json if needed
			
			If ($commandTable_o.outcome#"known")
				Fnd_Log_UseLog("Fnd_FCS")
				Fnd_Log_Enable(True)
				Fnd_Log_AddEntry("commands"; $commandTable_o.key; $commandTable_o.outcome)
			End if 
			
			// Check for components, only if all four are present
			If (Find in array($Components_at; "ORD - Code Analysis")>0)
				If (Find in array($Components_at; "Mainfest Generator")>0)
					If (Find in array($Components_at; "CodeSnippets")>0)
						If (Find in array($Components_at; "IH_Log")>0)
							EXECUTE METHOD("CA_OnStartup")
							EXECUTE METHOD("CA_ShowQuickLauncher")
							EXECUTE METHOD("Snippet_ShowSelectorWindow")
						End if 
					End if 
				End if 
			End if 
			
		: ($mode_t="@Exit@")
			Fnd_FCS_SchedStop
			
		Else 
			// Anything else?
			
	End case 
	
	Fnd_FCS_DeleteSyntaxFile
End if 