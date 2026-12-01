//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: ____________Test_Index2

// Runs itself in a new, uniquely named process.

// Access: ??? Private or Shared

// Created by Wayne Stewart (2/12/2026)
// ----------------------------------------------------

var $processID_i; $stackSize_i : Integer
var $processName_t : Text

$stackSize_i:=0
$processName_t:=Current method name

If (Current process name=$processName_t)
	Fnd_Date_DateAndTimeToISO
Else 
	// For any number of processes, omit the * parameter
	$processID_i:=New process(Current method name; $stackSize_i; $processName_t; *)
	RESUME PROCESS($processID_i)
	SHOW PROCESS($processID_i)
	BRING TO FRONT($processID_i)
End if 


If (False)
	// Wayne's live listing of the test methods. Never run it: every line runs that test.
	// One line per test, kept in step with the register in ____________Test_Index.
	
	Test_Fnd_Bttn  // FND-35: Fnd_Bttn as it stands: styles, icon and picture lookup, the alternative picture path and its fallback (FND-101)
	Test_Fnd_Data  // FND-35: Fnd_Data: every public method
	Test_Fnd_Date  // Fnd_Date: every method that can be driven without a form
	Test_Fnd_Dlg  // FND-95: Fnd_Dlg_SetClickToCopy: on, off, and the setting surviving a rebuild of Fnd.Dlg; no dialog is opened
	Test_Fnd_FCS  // FND-34: Fnd_FCS_VersionCapabilities: version decode, including the hex R number that makes 20 R10 20A0
	Test_Fnd_FCS_OnValConvert  // The On Validate converter's text functions
	Test_Fnd_FCS_Sanity  // The sanity check: Fnd_FCS_SanityCheck, its checks and Fnd_FCS_SanityEventMap
	Test_Fnd_File  // Fnd_File: all five methods
	Test_Fnd_Gen  // FND-53: Fnd_Gen bug-alert policy layer and the UI-worker resolver; the state on Storage.Fnd.Gen
	Test_Fnd_Gen_Diff  // The diff engine: Fnd_Gen_DiffLines, Fnd_Gen_DiffMerge3, Fnd_Gen_DiffHtml and Fnd_Gen_DiffMergeHtml
	Test_Fnd_Gen_Hook  // The installer's hook update logic: normalising, template matching, the offer per hook
	Test_Fnd_IO_Routes  // The input form routes: Fnd_IO_RouteClassify, Fnd_IO_StripComments and their kin
	Test_Fnd_Incl  // Fnd_Incl: what needs no window
	Test_Fnd_List  // FND-35: Fnd_List without a host: the session state on Storage.Fnd.List
	Test_Fnd_Loc  // FND-35: Fnd_Loc string cache on Storage.Fnd.Loc and the current language
	Test_Fnd_Log  // FND-26: Fnd_Log: compatibility, override levels, routing, workers and batching
	Test_Fnd_Menu  // FND-35: Fnd_Menu: the menu bar on Storage.Fnd.Menu, the seven menus and their item numbers
	Test_Fnd_Msg  // FND-35: Fnd_Msg: parameter packing and the message queue on Storage.Fnd.Msg
	Test_Fnd_Nav  // FND-35: Fnd_Nav: the button list on Storage.Fnd.Nav.buttons; opens no palette
	Test_Fnd_Out  // FND-70: Fnd_Out characterisation: columns, selection, View Options, search, the ORDA optimization context
	Test_Fnd_Pref  // FND-52: Fnd_Pref: every method that can be driven without a form; the JSON store
	Test_Fnd_Pswd  // Fnd_Pswd: every method that can be driven without a form
	Test_Fnd_Reg  // FND-35: Fnd_Reg without a host: the settings and the feature table on Storage.Fnd.Reg
	Test_Fnd_SqNo  // FND-35: Fnd_SqNo without the host's [Fnd_SqNo] table: the Distributor's mailbox on Storage.Fnd.SqNo
	Test_Fnd_Text  // FND-35: Fnd_Text: every public method; MD5 and Base64 against the built-ins
	Test_Fnd_Tlbr  // FND-103: Fnd_Tlbr: the button stack behind Button_Add and its family; the composed picture array
	Test_Fnd_VS  // FND-35: Fnd_VS: the virtual structure on Storage.Fnd.VS.tables
	Test_Fnd_Wnd  // FND-54: Fnd_Wnd: the window registry on Storage.Fnd.Wnd, the cascade slots and registration
	
	
End if 