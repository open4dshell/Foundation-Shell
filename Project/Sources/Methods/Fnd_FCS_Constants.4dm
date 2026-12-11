//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_Constants ({autoRestart})

// Creates the constants file for Foundation.

// Rebuilds only when $lastConstantUpdate_t below differs from the stamp in the
//   file, then offers a restart. Pass True to restart without asking.

// Access: Private

// Parameters:
//   $autoRestart_b : Boolean : Restart at once rather than prompting (optional)

// Returns: Nothing

// Created by Wayne Stewart (2022-04-18)
// Based on Cannon Smith's Constant routines
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart, 2026-12-10 - Fnd_Out_SpareWidth and its values; Foundation Toolbar group
// Wayne Stewart, 2026-12-11 - Fnd_Tlbr_Icons and its values
// Wayne Stewart, 2026-12-12 - Fnd_Out_ViewOptionsPanel and Fnd_Out_ViewOptionsToolbar
// ----------------------------------------------------

#DECLARE($autoRestart_b : Boolean)

var $lastConstantUpdate_t : Text

// Bump this whenever a constant below is added, removed or changed.
$lastConstantUpdate_t:="20261212"

If (False)
	Fnd_FCS_Constants
End if 

If ($lastConstantUpdate_t#Fnd_LastConstantUpdate)
	
	Constants_NewFile("Foundation Constants.xlf")
	
	Constants_NewGroup("Foundation")
	Constants_AddString("Fnd_LastConstantUpdate"; $lastConstantUpdate_t)
	
	//Mark: Foundation Dialog
	Constants_NewGroup("Foundation Dialog")
	Constants_AddLong("Fnd_Dlg_CenterOnScreen"; 1)
	Constants_AddLong("Fnd_Dlg_CentreOnScreen"; 1)
	Constants_AddLong("Fnd_Dlg_CenterOnWindow"; 2)
	Constants_AddLong("Fnd_Dlg_CentreOnWindow"; 2)
	Constants_AddLong("Fnd_Dlg_DefaultIcon"; 0)
	Constants_AddLong("Fnd_Dlg_MacOSXSheet"; 3)
	Constants_AddLong("Fnd_Dlg_NoteIcon"; 1)
	Constants_AddLong("Fnd_Dlg_StopIcon"; 3)
	Constants_AddLong("Fnd_Dlg_WarnIcon"; 2)
	
	//Mark: Foundation Find
	Constants_NewGroup("Foundation Find")
	Constants_AddString("Fnd_Find_DummyAttribute"; "Fnd_Find_DummyAttribute")
	Constants_AddString("Fnd_Find_Semaphore"; "Fnd_Find_Semaphore")
	
	//Mark: Foundation Form Types
	Constants_NewGroup("Foundation Form Types")
	Constants_AddLong("Fnd_Gen_AboutForm"; 6)
	Constants_AddLong("Fnd_Gen_InputForm"; 3)
	Constants_AddLong("Fnd_Gen_ListEditorForm"; 5)
	Constants_AddLong("Fnd_Gen_NoForm"; 0)
	Constants_AddLong("Fnd_Gen_OutputForm"; 2)
	Constants_AddLong("Fnd_Gen_PreferencesForm"; 4)
	Constants_AddLong("Fnd_Gen_SqNoEditorForm"; 7)
	Constants_AddLong("Fnd_Gen_UnknownForm"; 1)
	
	//Mark: Foundation Log
	Constants_NewGroup("Foundation Log")
	Constants_AddString("Fnd_Log_Writer"; "$Fnd_Log_Writer")
	Constants_AddLong("Fnd_Log_LevelDefault"; 0)
	Constants_AddLong("Fnd_Log_LevelInfo"; 1)
	Constants_AddLong("Fnd_Log_LevelWarning"; 2)
	Constants_AddLong("Fnd_Log_LevelError"; 4)
	Constants_AddLong("Fnd_Log_LevelNone"; -1)
	Constants_AddLong("Fnd_Log_LevelInherit"; -2)
	Constants_AddLong("Fnd_Log_ToDefault"; 0)
	Constants_AddLong("Fnd_Log_ToLocalFile"; 1)
	Constants_AddLong("Fnd_Log_ToServerFile"; 2)
	Constants_AddLong("Fnd_Log_ToRecord"; 4)
	Constants_AddString("Fnd_Log_OptionLevel"; "logLevel")
	Constants_AddString("Fnd_Log_OptionLabel"; "logLabel")
	Constants_AddString("Fnd_Log_OptionDestinations"; "destinations")
	Constants_AddString("Fnd_Log_OptionFlushNow"; "flushNow")
	Constants_AddString("Fnd_Log_UseBatch"; "useBatch")
	Constants_AddString("Fnd_Log_FlushInterval"; "flushInterval")
	Constants_AddString("Fnd_Log_FlushEntryLimit"; "flushEntryLimit")
	Constants_AddString("Fnd_Log_FlushCharLimit"; "flushCharLimit")
	Constants_AddString("Fnd_Log_IncludeSeverity"; "includeSeverity")
	Constants_AddString("Fnd_Log_IncludeMachineName"; "includeMachineName")
	
	//Mark: Foundation Miscellaneous
	Constants_NewGroup("Foundation Miscellaneous")
	Constants_AddLong("Fnd_Gen_ApplicationWide"; 2)
	Constants_AddLong("Fnd_Gen_DefaultStackSize"; 0)
	Constants_AddLong("Fnd_Gen_ExtrasVersion"; 600)
	Constants_AddLong("Fnd_Gen_NextAlertOnly"; 0)
	Constants_AddLong("Fnd_Gen_ProcessWide"; 1)
	Constants_AddLong("Fnd_Gen_ToDialog"; 1)
	Constants_AddLong("Fnd_Gen_ToLog"; 4)
	Constants_AddLong("Fnd_Gen_ToLogEvent"; 8)
	Constants_AddLong("Fnd_Gen_ToNotification"; 2)
	Constants_AddString("Fnd_UI_WorkerName"; "$Fnd_UI")
	
	//Mark: Foundation Types
	Constants_NewGroup("Foundation Types")  // Miscellaneous type definitions
	Constants_AddLong("Is Window Coordinates"; -1)
	
	//Mark: Foundation Preferences
	Constants_NewGroup("Foundation Preferences")
	Constants_AddLong("Fnd_Pref_Local"; 0)
	Constants_AddLong("Fnd_Pref_Server"; 1)
	Constants_AddLong("Fnd_Pref_Shared"; 2)
	Constants_AddString("Fnd_Pref_Semaphore"; "$Fnd_Pref_Semaphore")
	Constants_AddLong("Fnd_Pref_SemaphoreTimeout"; 1800)
	Constants_AddString("Fnd_Pref_SharedName"; "Fnd_Pref_Shared")  // Used in the Fnd_Pref.Owner field
	Constants_AddLong("Fnd_Pref_FileFormat"; 1)  // The format key in the local preferences file
	
	//Mark: Foundation Registration
	Constants_NewGroup("Foundation Registration")
	Constants_AddLong("Fnd_Reg_Demo"; 23002)
	Constants_AddLong("Fnd_Reg_Expired"; 23003)
	Constants_AddLong("Fnd_Reg_PreDemo"; 23001)
	Constants_AddLong("Fnd_Reg_Registered"; 23004)
	
	//Mark: Foundation Windows
	Constants_NewGroup("Foundation Windows")
	Constants_AddLong("Fnd_Wnd_CenterOnScreen"; 1)
	Constants_AddLong("Fnd_Wnd_CenterOnWindow"; 2)
	Constants_AddLong("Fnd_Wnd_MacOSXSheet"; 3)
	Constants_AddLong("Fnd_Wnd_Stacked"; 4)
	Constants_AddLong("Fnd_Wnd_StackedOnWindow"; 5)
	Constants_AddLong("Fnd_Wnd_Exact"; 6)
	Constants_AddLong("Fnd_Wnd_OnTheRight"; 10)
	Constants_AddLong("Fnd_Wnd_OnTheLeft"; 20)
	Constants_AddLong("Fnd_Wnd_AtTheTop"; 40)
	Constants_AddLong("Fnd_Wnd_AtTheBottom"; 80)
	
	Constants_AddLong("Fnd_Wnd_RelativeOnTheRight"; 1000)
	Constants_AddLong("Fnd_Wnd_RelativeOnTheLeft"; 2000)
	Constants_AddLong("Fnd_Wnd_RelativeAtTheTop"; 4000)
	Constants_AddLong("Fnd_Wnd_RelativeAtTheBottom"; 8000)
	
	Constants_AddString("Fnd_Wnd_Semaphore"; "$Fnd_Wnd_Semaphore")
	Constants_AddLong("Fnd_Wnd_SemaphoreTimeout"; 1800)
	Constants_AddLong("Fnd_Wnd_StackHOffset"; 20)
	Constants_AddLong("Fnd_Wnd_StackVOffset"; 20)
	
	//Mark: Foundation Password
	Constants_NewGroup("Foundation Password")
	Constants_AddString("Fnd_Pswd_BulletCharacter"; "🔒")
	Constants_AddString("Fnd_Pswd_TypePIN"; "pin")
	Constants_AddString("Fnd_Pswd_TypePronounceable"; "pronounceable")
	Constants_AddString("Fnd_Pswd_TypeRandom"; "random")
	
	
	//Mark: Foundation Out
	// These constants are just used to aid with building listbox definition
	Constants_NewGroup("Foundation Out")
	Constants_AddString("fo_column")
	Constants_AddString("fo_field")
	Constants_AddString("fo_type")
	Constants_AddString("fo_title")
	Constants_AddString("fo_width")
	Constants_AddString("fo_minWidth")
	Constants_AddString("fo_maxWidth")
	Constants_AddString("fo_hAlign")
	Constants_AddString("fo_vAlign")
	Constants_AddString("fo_visible")
	Constants_AddString("fo_style")
	Constants_AddString("fo_format")
	
	// Fnd_Out_Default tags
	Constants_AddString("Fnd_Out_FontName"; "fontName")
	Constants_AddString("Fnd_Out_TextSize"; "textSize")
	Constants_AddString("Fnd_Out_RowHeight"; "rowHeight")
	Constants_AddString("Fnd_Out_RowPixels"; "rowPixels")
	Constants_AddString("Fnd_Out_VAlign"; "vAlign")
	Constants_AddString("Fnd_Out_SpareWidth"; "spareWidth")
	Constants_AddString("Fnd_Out_SpareNone"; "none")  // Fnd_Out_SpareWidth values
	Constants_AddString("Fnd_Out_SpareLast"; "last")
	Constants_AddString("Fnd_Out_SpareText"; "text")
	Constants_AddString("Fnd_Out_Fill"; "fill")
	Constants_AddString("Fnd_Out_AltFill"; "altFill")
	Constants_AddString("Fnd_Out_RelationDepth"; "maxRelationDepth")
	Constants_AddString("Fnd_Out_MaxColumns"; "maxColumns")
	Constants_AddString("Fnd_Out_AllowCustom"; "allowCustom")
	Constants_AddString("Fnd_Out_AllowPublish"; "allowPublish")
	Constants_AddString("Fnd_Out_ViewOptionsPanel"; "panel")  // Fnd_Out_ViewOptionsShow parts
	Constants_AddString("Fnd_Out_ViewOptionsToolbar"; "toolbar")
	
	
	//Mark: Foundation Toolbar
	Constants_NewGroup("Foundation Toolbar")
	// Fnd_Tlbr_Appearance settings and their values
	Constants_AddString("Fnd_Tlbr_Background"; "background")
	Constants_AddString("Fnd_Tlbr_BackgroundAuto"; "Auto")
	Constants_AddString("Fnd_Tlbr_BackgroundLighter"; "Lighter")
	Constants_AddString("Fnd_Tlbr_BackgroundDarker"; "Darker")
	Constants_AddString("Fnd_Tlbr_BackgroundClear"; "Clear")
	Constants_AddString("Fnd_Tlbr_Buttons"; "buttons")
	Constants_AddString("Fnd_Tlbr_ButtonsPlain"; "Plain")
	Constants_AddString("Fnd_Tlbr_ButtonsRound"; "Round")
	Constants_AddString("Fnd_Tlbr_Colour"; "colour")
	Constants_AddString("Fnd_Tlbr_Color"; "colour")
	Constants_AddString("Fnd_Tlbr_ColourSingle"; "Single")
	Constants_AddString("Fnd_Tlbr_ColourTinted"; "Tinted")
	Constants_AddString("Fnd_Tlbr_Icons"; "icons")
	Constants_AddString("Fnd_Tlbr_IconsLucide"; "Lucide")
	Constants_AddString("Fnd_Tlbr_IconsPhosphor"; "Phosphor")
	Constants_AddString("Fnd_Tlbr_IconsClassic"; "Classic")
	// Fnd_Tlbr_Style
	Constants_AddString("Fnd_Tlbr_StyleLarge"; "Large")
	Constants_AddString("Fnd_Tlbr_StylePrefs"; "Prefs")
	Constants_AddString("Fnd_Tlbr_StyleSmall1"; "Small1")
	Constants_AddString("Fnd_Tlbr_StyleSmall2"; "Small2")
	
	Constants_SaveFile
	
	If ((Count parameters>=1) && ($autoRestart_b))
		RESTART 4D
		
	Else 
		CALL WORKER(1; "Fnd_FCS_SuggestRestart")
		
	End if 
	
End if 