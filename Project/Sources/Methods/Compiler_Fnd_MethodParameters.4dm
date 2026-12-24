//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Compiler_Fnd_MethodParameters

// Method parameter declarations gathered from every Compiler_ method.
// Direct typing arrived in 4D 20 R4 and makes these redundant - that is the
//   release Fnd_FCS_VersionCapabilities.directTyping gates on. From 20 R7 the
//   C_XXX(methodName; $n) form is reported as an error outright, so on those
//   versions the block below has to be commented out rather than merely left
//   unread; Fnd_FCS_ToggleTypingBlock does that at startup.
// On 20.x LTS - the floor - the entries are still required, whatever
//   compilation_path says: 20 LTS shrugs at the setting and syntax checks with
//   them anyway.
// Comment markers /* */ should be added or removed depending on the version

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (2026-08-07)
// ----------------------------------------------------

// ==== BEGIN COMPILER TYPING BLOCK — commented out under Direct typing ====
/*



If (False)  // So we never run this as code.
	
	
	
	
	C_OBJECT(Fnd_Log_Acknowledge; $1)
	C_TEXT(Fnd_Log_DeclareServer; $1)
	C_OBJECT(Fnd_Log_DeclareServer; $2)
	C_BOOLEAN(Fnd_Log_DeclareServer; $3)
	C_BOOLEAN(Fnd_Log_This; $0)
	C_TEXT(Fnd_Log_Timer; $1)
	C_BOOLEAN(Fnd_Log_TestAssert; $1)
	C_TEXT(Fnd_Log_TestAssert; $2)
	// Logging engine additions (FND-26)
	C_OBJECT(Fnd_Log_BufferEntry; $1)
	C_TEXT(Fnd_Log_CloseLog; $1)
	C_OBJECT(Fnd_Log_Config; $0)
	C_OBJECT(Fnd_Log_Config; $1)
	C_TEXT(Fnd_Log_Control; $1)
	C_TEXT(Fnd_Log_Control; $2)
	C_BOOLEAN(Fnd_Log_Control; $3)
	C_OBJECT(Fnd_Log_CreateTable; $0)
	C_TEXT(Fnd_Log_DeclareLog; $1)
	C_TEXT(Fnd_Log_DeclareLog; $2)
	C_TEXT(Fnd_Log_DeclareLog; $3)
	C_OBJECT(Fnd_Log_DeclareLog; $4)
	C_BOOLEAN(Fnd_Log_DeclareLog; $5)
	C_OBJECT(Fnd_Log_DispatchEntry; $1)
	C_OBJECT(Fnd_Log_Entry; $0)
	C_COLLECTION(Fnd_Log_Entry; $1)
	C_OBJECT(Fnd_Log_Entry; $2)
	C_TEXT(Fnd_Log_FileName; $0)
	C_TEXT(Fnd_Log_FileName; $1)
	C_TEXT(Fnd_Log_Flush; $1)
	C_TEXT(Fnd_Log_FlushBuffers; $1)
	C_BOOLEAN(Fnd_Log_FlushBuffers; $2)
	C_TEXT(Fnd_Log_Label; $0)
	C_LONGINT(Fnd_Log_OverrideLevel; $0)
	C_LONGINT(Fnd_Log_OverrideLevel; $1)
	C_BOOLEAN(Fnd_Log_OverrideLevel; $2)
	C_TEXT(Fnd_Log_Path; $0)
	C_TEXT(Fnd_Log_Path; $1)
	C_OBJECT(Fnd_Log_QueueEntry; $1)
	C_OBJECT(Fnd_Log_RecordFailure; $1)
	C_TEXT(Fnd_Log_RecordFailure; $2)
	C_TEXT(Fnd_Log_RecordProblem; $0)
	C_TEXT(Fnd_Log_ServerControl; $1)
	C_TEXT(Fnd_Log_ServerControl; $2)
	C_BOOLEAN(Fnd_Log_ServerControl; $3)
	C_OBJECT(Fnd_Log_ServerEntry; $1)
	C_OBJECT(Fnd_Log_Settings; $0)
	C_OBJECT(Fnd_Log_Settings; $1)
	C_BOOLEAN(Fnd_Log_StopLogWriter; $1)
	C_TEXT(Fnd_Log_UseLog; $1)
	C_TEXT(Fnd_Log_WorkerControl; $1)
	C_TEXT(Fnd_Log_WorkerControl; $2)
	C_TEXT(Fnd_Log_WorkerFor; $0)
	C_TEXT(Fnd_Log_WorkerFor; $1)
	C_TEXT(Fnd_Log_WorkerFor; $2)
	C_BOOLEAN(Fnd_Log_WorkerFor; $3)
	C_TEXT(Fnd_Log_WriteBuffer; $1)
	C_OBJECT(Fnd_Log_WriteRecord; $1)
	
	//MARK:- Testing scaffolding, all test methods should go here
	// This section will necessarily be ephememeral
	
	//C_TEXT(_Testing_Drain; $1)
	//C_LONGINT(_Testing_Drain; $0)
	
	//MARK: aaa
	// Retired 2026-09-13 with the developer's deleted trim example.
	//C_TEXT(_____exampleTrim; $0; $1)
	//C_LONGINT(_____exampleTrim; $2)
	//C_VARIANT(_____exampleTrim; $3)
	
	//MARK: Fnd_Test
	C_BOOLEAN(Fnd_Test_IsRunning; $0)
	C_BOOLEAN(Fnd_Test_Assert; $1)
	C_TEXT(Fnd_Test_Assert; $2)
	
	
	// End of Testing methods
	
	//MARK:- Third party modules added to aid development
	
	
	//MARK: Cannon Smith's Constants module
	C_TEXT(Constants_NewFile; $1)
	C_TEXT(Constants_NewGroup; $1)
	C_TEXT(Constants_AddLong; $1)
	C_LONGINT(Constants_AddLong; $2)
	C_TEXT(Constants_AddReal; $1)
	C_REAL(Constants_AddReal; $2)
	C_TEXT(Constants_AddString; $1)
	C_TEXT(Constants_AddString; $2)
	
	
	
	//MARK:- Foundation Component Modules
	
	//MARK: Fnd_Art
	C_TEXT(Fnd_Art_Info; $0; $1)
	
	C_TEXT(Fnd_Art_SetAboutForm; $1; $0)
	
	C_TEXT(Fnd_Art_SetBestFontSize; $1)
	C_LONGINT(Fnd_Art_SetBestFontSize; $2)
	
	C_TEXT(Fnd_Art_SetStartupDialogForm; $1; $0)
	
	C_TEXT(Fnd_Art_VersionHistory; $1; $0)
	
	
	//MARK: Fnd_Bttn
	C_TEXT(Fnd_Bttn_Cache_Image_Add; $1)
	C_PICTURE(Fnd_Bttn_Cache_Image_Add; $2)
	
	C_TEXT(Fnd_Bttn_Cache_Image_Delete; $1)
	
	C_PICTURE(Fnd_Bttn_Cache_Image_Get; $0)
	C_TEXT(Fnd_Bttn_Cache_Image_Get; $1)
	
	C_TEXT(Fnd_Bttn_ColorToString; $0)
	C_LONGINT(Fnd_Bttn_ColorToString; $1)
	
	C_POINTER(Fnd_Bttn_CreateButton; $1; $2)
	C_TEXT(Fnd_Bttn_CreateButton; $3; $4)
	
	C_PICTURE(Fnd_Bttn_GetIcon; $0)
	C_TEXT(Fnd_Bttn_GetIcon; $1; $2)
	
	C_PICTURE(Fnd_Bttn_GetPicture; $0)
	C_TEXT(Fnd_Bttn_GetPicture; $1; $2; $3)
	
	C_TEXT(Fnd_Bttn_GetPictureName; $0; $1; $2; $3)
	
	C_LONGINT(Fnd_Bttn_GetPictureWidth; $0)
	C_TEXT(Fnd_Bttn_GetPictureWidth; $1; $2; $3)
	
	C_TEXT(Fnd_Bttn_Info; $0; $1)
	
	C_PICTURE(Fnd_Bttn_MakeBackground; $0)
	C_LONGINT(Fnd_Bttn_MakeBackground; $1)
	
	C_TEXT(Fnd_Bttn_MakeButton; $1; $2; $3)
	C_PICTURE(Fnd_Bttn_MakeButton; $0)
	
	C_PICTURE(Fnd_Bttn_MakeCrntBackground; $0)
	C_LONGINT(Fnd_Bttn_MakeCrntBackground; $1)
	
	C_PICTURE(Fnd_Bttn_MakeIconPicture; $0)
	C_TEXT(Fnd_Bttn_MakeIconPicture; $1)
	
	C_PICTURE(Fnd_Bttn_MakeTextPicture; $0)
	C_TEXT(Fnd_Bttn_MakeTextPicture; $1)
	
	C_PICTURE(Fnd_Bttn_MakeMenuIndicatorPic; $0)
	
	C_TEXT(Fnd_Bttn_Platform; $0; $1)
	
	C_TEXT(Fnd_Bttn_GetSizedIconName; $0; $1)
	
	C_TEXT(Fnd_Bttn_Style; $0; $1)
	
	C_PICTURE(Fnd_Bttn_TextToPict; $0)
	C_TEXT(Fnd_Bttn_TextToPict; $1; $2)
	C_LONGINT(Fnd_Bttn_TextToPict; $3; $4; $5; $6; $7)
	
	C_TEXT(Fnd_Bttn_SetTextProperties; $1)
	C_LONGINT(Fnd_Bttn_SetTextProperties; $2; $3)
	
	C_PICTURE(Fnd_Bttn_SetBackgroundPict; $1; $2; $3; $4; $5; $6)
	
	C_LONGINT(Fnd_Bttn_CacheMaximumSize; $1; $0)
	
	C_TEXT(Fnd_Bttn_AlternativePicturePath; $1; $0)
	
	//MARK: Fnd_Cmpt
	C_TEXT(Alert2; $1; $3; $4)
	C_LONGINT(Alert2; $2)
	
	C_TEXT(BugAlert; $1; $2)
	
	C_LONGINT(CenterWindow; $1; $2; $3)
	C_TEXT(CenterWindow; $4; $5)
	
	C_LONGINT(ChoiceList; $0; $4)
	C_TEXT(ChoiceList; $1; $3)
	C_POINTER(ChoiceList; $2)
	
	C_TEXT(Confirm2; $1; $3; $4; $5)
	C_LONGINT(Confirm2; $2)
	
	
	C_BOOLEAN(Fnd_Cmpt_GetBooleanValue; $0)
	C_TEXT(Fnd_Cmpt_GetBooleanValue; $1)
	
	C_LONGINT(Fnd_Cmpt_GetLongintValue; $0)
	C_TEXT(Fnd_Cmpt_GetLongintValue; $1)
	
	C_TEXT(Fnd_Cmpt_Info; $0; $1)
	
	C_TEXT(Fnd_Cmpt_SetBooleanValue; $1)
	C_BOOLEAN(Fnd_Cmpt_SetBooleanValue; $2)
	
	C_TEXT(Fnd_Cmpt_SetLongintValue; $1)
	C_LONGINT(Fnd_Cmpt_SetLongintValue; $2)
	
	C_TEXT(Message2; $1; $2)
	
	C_LONGINT(OutputSort; $1)
	C_POINTER(OutputSort; $2)
	
	C_TEXT(PrefsGet; $0; $1)
	
	C_TEXT(PrefsPut; $1; $2)
	
	C_LONGINT(ProgOpen; $1)
	C_TEXT(ProgOpen; $2; $3; $4)
	
	C_LONGINT(ProgUpdate; $1)
	
	C_TEXT(Request2; $0; $1; $2; $4; $5; $6)
	C_LONGINT(Request2; $3)
	
	C_BOOLEAN(SelfStart; $0)
	C_TEXT(SelfStart; $1; $2)
	
	C_LONGINT(SetMenuBar; $1)
	
	C_TEXT(YesNoCancel; $0; $1; $2)
	
	//MARK: Fnd_Data
	C_BOOLEAN(Fnd_Data_FormatBypass; $0)
	
	C_LONGINT(Fnd_Data_FormatBypassKey; $0; $1)
	
	C_LONGINT(Fnd_Data_FormatError; $0)
	
	C_TEXT(Fnd_Data_FormatPhone; $1; $0)
	C_VARIANT(Fnd_Data_FormatPhone; $2)  // A legacy style Longint, or an options object
	
	C_TEXT(Fnd_Data_FormatText; $1; $0)
	C_VARIANT(Fnd_Data_FormatText; $2)  // An options object
	
	C_TEXT(Fnd_Data_FormatWebURL; $0; $1)
	C_VARIANT(Fnd_Data_FormatWebURL; $2)  // An options object
	
	C_TEXT(Fnd_Data_FormatPostalCode; $1; $0)
	C_VARIANT(Fnd_Data_FormatPostalCode; $2)  // A legacy style Longint, or an options object
	
	C_TEXT(Fnd_Data_Info; $0; $1)
	
	C_OBJECT(Fnd_Data_ParseName; $0)
	C_TEXT(Fnd_Data_ParseName; $1)
	C_POINTER(Fnd_Data_ParseName; $2; $3; $4)
	
	C_LONGINT(Fnd_Data_EmailAddressError; $0)
	C_TEXT(Fnd_Data_EmailAddressError; $1)
	C_POINTER(Fnd_Data_EmailAddressError; $2)
	
	//MARK: Fnd_Date
	C_BOOLEAN(Fnd_Date_Calendar; $0)
	C_POINTER(Fnd_Date_Calendar; $1)
	
	C_TEXT(Fnd_Date_CalendarSetDate; $1; $2)
	
	C_TEXT(Fnd_Date_DateAndTimeToISO; $0)
	C_DATE(Fnd_Date_DateAndTimeToISO; $1)
	C_TIME(Fnd_Date_DateAndTimeToISO; $2)
	
	C_TEXT(Fnd_Date_DateToString; $0; $3)
	C_DATE(Fnd_Date_DateToString; $1; $2)
	
	C_DATE(Fnd_Date_EndOfMonth; $0; $1)
	
	C_POINTER(Fnd_Date_EntryFilter; $1)
	
	C_TEXT(Fnd_Date_Info; $0; $1)
	
	C_DATE(Fnd_Date_ISOtoDate; $0)
	C_TEXT(Fnd_Date_ISOtoDate; $1)
	
	C_TIME(Fnd_Date_ISOtoTime; $0)
	C_TEXT(Fnd_Date_ISOtoTime; $1)
	
	C_TEXT(Fnd_Date_MonthName; $0)
	C_LONGINT(Fnd_Date_MonthName; $1)
	
	C_TEXT(Fnd_Date_LoadMonths; $1)
	
	C_TIME(Fnd_Date_RoundTime; $0; $1; $2)
	
	C_TIME(Fnd_Date_RoundTimeDown; $0; $1)
	
	C_TIME(Fnd_Date_RoundTimeNear; $0; $1)
	
	C_DATE(Fnd_Date_StringToDate; $0)
	C_TEXT(Fnd_Date_StringToDate; $1; $2)
	
	C_TEXT(Fnd_Date_SystemDateFormat; $0)
	
	C_DATE(Fnd_Date_YearMonthDayToDate; $0)
	C_LONGINT(Fnd_Date_YearMonthDayToDate; $1; $2; $3)
	
	C_TEXT(Fnd_Date_LocalTimestamp; $0)
	
	//MARK: Fnd_Dict
	C_LONGINT(Fnd_Dict_New; $0)
	C_TEXT(Fnd_Dict_New; $1)
	
	C_LONGINT(Fnd_Dict_Release; $1)
	
	C_LONGINT(Fnd_Dict_SetText; $1)
	C_TEXT(Fnd_Dict_SetText; $2; $3)
	
	C_TEXT(Fnd_Dict_GetText; $0; $2)
	C_LONGINT(Fnd_Dict_GetText; $1)
	
	C_LONGINT(Fnd_Dict_ID; $0)
	C_TEXT(Fnd_Dict_ID; $1)
	
	C_BOOLEAN(Fnd_Dict_IsValid; $0)
	C_LONGINT(Fnd_Dict_IsValid; $1)
	
	C_BOOLEAN(Fnd_Dict_HasKey; $0)
	C_LONGINT(Fnd_Dict_HasKey; $1)
	C_TEXT(Fnd_Dict_HasKey; $2)
	
	C_LONGINT(Fnd_Dict_SetLongint; $1; $3)
	C_TEXT(Fnd_Dict_SetLongint; $2)
	
	C_LONGINT(Fnd_Dict_SetReal; $1)
	C_TEXT(Fnd_Dict_SetReal; $2)
	C_REAL(Fnd_Dict_SetReal; $3)
	
	C_LONGINT(Fnd_Dict_SetDate; $1)
	C_TEXT(Fnd_Dict_SetDate; $2)
	C_DATE(Fnd_Dict_SetDate; $3)
	
	C_LONGINT(Fnd_Dict_SetTime; $1)
	C_TEXT(Fnd_Dict_SetTime; $2)
	C_TIME(Fnd_Dict_SetTime; $3)
	
	C_LONGINT(Fnd_Dict_SetBoolean; $1)
	C_TEXT(Fnd_Dict_SetBoolean; $2)
	C_BOOLEAN(Fnd_Dict_SetBoolean; $3)
	
	C_LONGINT(Fnd_Dict_SetPointer; $1)
	C_TEXT(Fnd_Dict_SetPointer; $2)
	C_POINTER(Fnd_Dict_SetPointer; $3)
	
	C_LONGINT(Fnd_Dict_GetLongint; $0; $1)
	C_TEXT(Fnd_Dict_GetLongint; $2)
	
	C_REAL(Fnd_Dict_GetReal; $0)
	C_LONGINT(Fnd_Dict_GetReal; $1)
	C_TEXT(Fnd_Dict_GetReal; $2)
	
	C_DATE(Fnd_Dict_GetDate; $0)
	C_LONGINT(Fnd_Dict_GetDate; $1)
	C_TEXT(Fnd_Dict_GetDate; $2)
	
	C_TIME(Fnd_Dict_GetTime; $0)
	C_LONGINT(Fnd_Dict_GetTime; $1)
	C_TEXT(Fnd_Dict_GetTime; $2)
	
	C_BOOLEAN(Fnd_Dict_GetBoolean; $0)
	C_LONGINT(Fnd_Dict_GetBoolean; $1)
	C_TEXT(Fnd_Dict_GetBoolean; $2)
	
	C_POINTER(Fnd_Dict_GetPointer; $0)
	C_LONGINT(Fnd_Dict_GetPointer; $1)
	C_TEXT(Fnd_Dict_GetPointer; $2)
	
	C_LONGINT(Fnd_Dict_Keys; $1)
	C_POINTER(Fnd_Dict_Keys; $2)
	
	C_LONGINT(Fnd_Dict_Values; $1)
	C_POINTER(Fnd_Dict_Values; $2)
	
	C_TEXT(Fnd_Dict_Info; $0; $1)
	
	C_LONGINT(Fnd_Dict_ItemCount; $0; $1)
	
	C_TEXT(Fnd_Dict_Key; $0)
	C_LONGINT(Fnd_Dict_Key; $1; $2)
	
	C_LONGINT(Fnd_Dict_Remove; $1)
	C_TEXT(Fnd_Dict_Remove; $2)
	
	C_LONGINT(Fnd_Dict_SetValue; $1; $4)
	C_TEXT(Fnd_Dict_SetValue; $2; $3)
	
	C_TEXT(Fnd_Dict_GetValue; $0; $2)
	C_LONGINT(Fnd_Dict_GetValue; $1)
	
	C_LONGINT(Fnd_Dict_Retain; $1)
	
	C_LONGINT(Fnd_Dict_RetainCount; $0; $1)
	
	C_TEXT(Fnd_Dict_Name; $0)
	C_LONGINT(Fnd_Dict_Name; $1)
	
	C_LONGINT(Fnd_Dict_DataType; $0; $1)
	C_TEXT(Fnd_Dict_DataType; $2)
	
	C_LONGINT(Fnd_Dict_SaveToBlob; $1)
	C_POINTER(Fnd_Dict_SaveToBlob; $2)
	
	C_LONGINT(Fnd_Dict_Save; $1)
	C_POINTER(Fnd_Dict_Save; $2)
	
	C_LONGINT(Fnd_Dict_SaveToFile; $1)
	C_TEXT(Fnd_Dict_SaveToFile; $2)
	
	C_LONGINT(Fnd_Dict_LoadFromBlob; $0)
	C_POINTER(Fnd_Dict_LoadFromBlob; $1)
	
	C_LONGINT(Fnd_Dict_LoadFromFile; $0)
	C_TEXT(Fnd_Dict_LoadFromFile; $1)
	
	C_LONGINT(Fnd_Dict_Load; $0)
	C_POINTER(Fnd_Dict_Load; $1)
	
	C_LONGINT(Fnd_Dict_SetArray; $1)
	C_TEXT(Fnd_Dict_SetArray; $2)
	C_POINTER(Fnd_Dict_SetArray; $3)
	
	C_LONGINT(Fnd_Dict_GetArray; $1)
	C_TEXT(Fnd_Dict_GetArray; $2)
	C_POINTER(Fnd_Dict_GetArray; $3)
	
	C_BOOLEAN(Fnd_Dict_LockInternalState; $1)
	
	//MARK: Fnd_Dlg
	C_LONGINT(Fnd_Dlg_Alert; $0)
	C_TEXT(Fnd_Dlg_Alert; $1; $2)
	
	C_LONGINT(Fnd_Dlg_Confirm; $0)
	C_TEXT(Fnd_Dlg_Confirm; $1; $2; $3)
	
	C_TEXT(Fnd_Dlg_CustomIcon; $0; $1)
	
	C_LONGINT(Fnd_Dlg_Display; $0)
	
	C_TEXT(Fnd_Dlg_GetRequest; $0)
	
	C_TEXT(Fnd_Dlg_Info; $0; $1)
	
	C_TEXT(Fnd_Dlg_Message; $1)
	
	C_BOOLEAN(Fnd_Dlg_MessageCanceled; $0)
	
	C_TEXT(Fnd_Dlg_MessageOpen2; $1)
	
	C_BOOLEAN(Fnd_Dlg_PasswordEntry; $0)
	C_POINTER(Fnd_Dlg_PasswordEntry; $1; $2)
	
	C_LONGINT(Fnd_Dlg_MessageUpdate; $1)
	
	C_TEXT(Fnd_Dlg_Request; $0; $1; $2; $3; $4)
	
	C_TEXT(Fnd_Dlg_SetButtons; $1; $2; $3)
	
	C_LONGINT(Fnd_Dlg_SetProgress; $1; $2)
	
	C_TEXT(Fnd_Dlg_SetText; $1; $2)
	
	C_LONGINT(Fnd_Dlg_SetIcon; $1)
	
	C_BOOLEAN(Fnd_Dlg_SetCancelable; $1)
	
	C_BOOLEAN(Fnd_Dlg_SetClickToCopy; $1)
	
	C_TEXT(Fnd_Dlg_SetRequest; $1)
	
	//MARK: Fnd_Ext
	C_TEXT(Fnd_Ext_TextLines; $1; $3)
	C_LONGINT(Fnd_Ext_TextLines; $0; $2; $4; $5)
	
	C_LONGINT(Fnd_Ext_TextWidth; $0)
	C_TEXT(Fnd_Ext_TextWidth; $1; $2)
	C_LONGINT(Fnd_Ext_TextWidth; $3; $4)
	
	C_REAL(Fnd_SVG_GetStringWidth; $0)
	C_TEXT(Fnd_SVG_GetStringWidth; $1)
	C_TEXT(Fnd_SVG_GetStringWidth; $2)
	C_LONGINT(Fnd_SVG_GetStringWidth; $3)
	C_LONGINT(Fnd_SVG_GetStringWidth; $4)
	
	C_REAL(Fnd_SVG_GetStringHeight; $0)
	C_TEXT(Fnd_SVG_GetStringHeight; $1)
	C_TEXT(Fnd_SVG_GetStringHeight; $2)
	C_LONGINT(Fnd_SVG_GetStringHeight; $3)
	C_LONGINT(Fnd_SVG_GetStringHeight; $4)
	
	//MARK: Fnd_FCS
	
	C_TEXT(Fnd_FCS_Info; $1; $0)
	
	C_TEXT(Fnd_FCS_CompilationPath; $0)
	
	
	C_OBJECT(Fnd_Obj_SaveToFile; $1)
	C_TEXT(Fnd_Obj_SaveToFile; $2)
	C_BOOLEAN(Fnd_Obj_SaveToFile; $3)
	
	C_BOOLEAN(Fnd_FCS_ConfirmListExists; $0)
	C_TEXT(Fnd_FCS_ConfirmListExists; $1)
	
	
	C_OBJECT(Fnd_FCS_BuildComponent; $0)
	C_TEXT(Fnd_FCS_BuildComponent; $1)
	C_BOOLEAN(Fnd_FCS_BuildSetAside; $1)
	C_BOOLEAN(Fnd_FCS_BuildAddGuide; $1)
	C_OBJECT(Fnd_FCS_BuildAddMacros; $1)
	C_TEXT(Fnd_FCS_BuildAddMacros; $2)
	C_BOOLEAN(Fnd_FCS_BuildAddMacros; $0)
	
	C_VARIANT(Fnd_FCS_WriteDocumentation; $1)  // An options object, or the method name as text
	C_BOOLEAN(Fnd_FCS_WriteDocumentation; $2; $3; $4; $5)
	C_OBJECT(Fnd_Dev_WriteDocumentation; $1)
	C_OBJECT(Fnd_Dev_SanityCheck; $0)
	C_TEXT(Fnd_Dev_CompilerCheck; $1)
	C_TEXT(Fnd_Dev_Macro; $1)
	C_OBJECT(Fnd_Dev_ConvertInputForm; $0)
	C_POINTER(Fnd_Dev_ConvertInputForm; $1)
	C_TEXT(Fnd_Dev_ConvertInputForm; $2; $3)
	C_BOOLEAN(Fnd_Dev_ConvertInputForm; $4)
	C_TEXT(Fnd_Dev_MacroTemplate; $0; $1)
	C_LONGINT(Fnd_Dev_ToolbarIcons; $0)
	C_TEXT(Fnd_Dev_ToolbarIcons; $1)
	C_COLLECTION(Fnd_Dev_ToolbarIcons; $2)
	C_LONGINT(Fnd_Dev_ToolbarIconsConvert; $0)
	C_TEXT(Fnd_Dev_ToolbarIconsConvert; $1)
	C_COLLECTION(Fnd_Dev_ToolbarIconsConvert; $2)
	C_TEXT(Fnd_Dev_ToolbarMode; $1)
	
	C_OBJECT(Fnd_FCS_ConvertFormLayout; $1; $2)
	
	C_OBJECT(Fnd_FCS_ConvertInputForm; $0)
	C_POINTER(Fnd_FCS_ConvertInputForm; $1)
	C_TEXT(Fnd_FCS_ConvertInputForm; $2; $3)
	C_TEXT(Fnd_FCS_ParseParameterLine; $1)
	C_OBJECT(Fnd_FCS_ParseParameterLine; $0)
	
	C_BOOLEAN(Fnd_FCS_CompilerCheck; $1)
	C_TEXT(Fnd_FCS_CompilerCheck; $2; $3; $4)
	
	C_TEXT(UTIL_CodeAvailable; $1)
	C_BOOLEAN(UTIL_CodeAvailable; $0)
	
	C_BOOLEAN(Fnd_FCS_Manifest; $1)
	C_TEXT(Fnd_FCS_Manifest; $0)
	
	C_BOOLEAN(Fnd_FCS_TestAssert; $1)
	C_TEXT(Fnd_FCS_TestAssert; $2)
	
	C_TEXT(Fnd_FCS_WriteFailedResult; $1; $2; $3)
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	C_OBJECT(Fnd_FCS_ToggleDeclarationBlocks; $0)
	C_BOOLEAN(Fnd_FCS_ToggleDeclarationBlocks; $1; $2)
	
	C_OBJECT(Fnd_FCS_ToggleTypingBlock; $0)
	C_BOOLEAN(Fnd_FCS_ToggleTypingBlock; $1; $2)
	
	C_OBJECT(Fnd_FCS_CommandTableUpdate; $0)
	C_BOOLEAN(Fnd_FCS_Constants; $1)
	
	C_BOOLEAN(Fnd_FCS_GetCommandNames; $1)
	C_OBJECT(Fnd_FCS_GetCommandNames; $0)
	
	C_OBJECT(Fnd_FCS_VersionCapabilities; $0)
	C_TEXT(Fnd_FCS_VersionCapabilities; $1)
	
	C_TEXT(Fnd_FCS_TestRunner; $1; $2)
	
	C_OBJECT(Fnd_FCS_RequestEcho; $0)
	C_TEXT(Fnd_FCS_RequestEcho; $1; $2)
	
	C_TEXT(Fnd_FCS_OnValAction; $1)
	
	C_OBJECT(Fnd_FCS_OnValCaseEnd; $0)
	C_COLLECTION(Fnd_FCS_OnValCaseEnd; $1)
	C_LONGINT(Fnd_FCS_OnValCaseEnd; $2)
	
	C_COLLECTION(Fnd_FCS_OnValCases; $0)
	
	C_OBJECT(Fnd_FCS_OnValDraft; $1)
	C_TEXT(Fnd_FCS_OnValDraft; $2)
	
	C_OBJECT(Fnd_FCS_OnValExtract; $0)
	C_TEXT(Fnd_FCS_OnValExtract; $1)
	
	C_TEXT(Fnd_FCS_OnValHandling; $0; $1)
	
	C_TEXT(Fnd_FCS_OnValIndent; $0; $1)
	
	C_COLLECTION(Fnd_FCS_OnValIndentAll; $0; $1)
	C_TEXT(Fnd_FCS_OnValIndentAll; $2)
	
	C_TEXT(Fnd_FCS_OnValIsBranch; $0; $1)
	
	C_COLLECTION(Fnd_FCS_OnValLocals; $0)
	C_TEXT(Fnd_FCS_OnValLocals; $1)
	
	C_OBJECT(Fnd_FCS_OnValMergeHook; $0)
	C_TEXT(Fnd_FCS_OnValMergeHook; $1; $2; $3; $4)
	
	C_OBJECT(Fnd_FCS_OnValReadCode; $0)
	C_TEXT(Fnd_FCS_OnValReadCode; $1)
	
	C_COLLECTION(Fnd_FCS_OnValUndeclared; $0)
	C_TEXT(Fnd_FCS_OnValUndeclared; $1)
	
	C_BOOLEAN(Fnd_FCS_OnValWrite; $0)
	C_TEXT(Fnd_FCS_OnValWrite; $1; $2)
	
	C_OBJECT(Fnd_FCS_SanityCheck; $0; $1)
	
	C_OBJECT(Fnd_FCS_SanityChkDialog; $1)
	
	C_OBJECT(Fnd_FCS_SanityChkEvents; $1)
	
	C_OBJECT(Fnd_FCS_SanityChkSchema; $1)
	
	C_OBJECT(Fnd_FCS_SanityContext; $0)
	
	C_COLLECTION(Fnd_FCS_SanityEventMap; $0)
	C_OBJECT(Fnd_FCS_SanityEventMap; $1)
	
	C_COLLECTION(Fnd_FCS_SanityEventsTested; $0; $2)
	C_TEXT(Fnd_FCS_SanityEventsTested; $1)
	
	C_COLLECTION(Fnd_FCS_SanityObjects; $0)
	C_OBJECT(Fnd_FCS_SanityObjects; $1)
	
	C_TEXT(Fnd_FCS_SanityRun; $1; $2)
	
	C_OBJECT(Fnd_FCS_SanitySchema; $0)
	
	
	
	//MARK: Fnd_File
	C_TEXT(Fnd_File_DeleteFolder; $1)
	C_TEXT(Fnd_File_DeleteEmptyFolder; $1)
	C_TEXT(Fnd_File_FilePathToFileName; $1; $0)
	C_TEXT(Fnd_File_FilePathToFolderName; $0; $1)
	
	C_VARIANT(Fnd_File_Compress; $1)
	C_BOOLEAN(Fnd_File_Compress; $2)
	
	//MARK: Fnd_Find
	C_TEXT(Fnd_Find_AddCustom; $1; $2)
	C_LONGINT(Fnd_Find_AddCustom; $3)
	
	C_POINTER(Fnd_Find_AddField; $1)
	C_LONGINT(Fnd_Find_AddField; $2)
	
	C_LONGINT(Fnd_Find_AddItem; $1; $5)
	C_TEXT(Fnd_Find_AddItem; $2; $3)
	C_POINTER(Fnd_Find_AddItem; $4)
	
	C_POINTER(Fnd_Find_AddMultiField; $1)
	C_TEXT(Fnd_Find_AddMultiField; $2)
	C_LONGINT(Fnd_Find_AddMultiField; $3)
	
	C_LONGINT(Fnd_Find_AddSeparator; $1)
	
	C_POINTER(Fnd_Find_AddSubfield; $1)
	C_LONGINT(Fnd_Find_AddSubfield; $2; $3)
	
	C_POINTER(Fnd_Find_AddTable; $1)
	C_LONGINT(Fnd_Find_AddTable; $2)
	
	C_LONGINT(Fnd_Find_BestPopupSize; $0)
	C_POINTER(Fnd_Find_BestPopupSize; $1)
	C_TEXT(Fnd_Find_BestPopupSize; $2)
	
	C_LONGINT(Fnd_Find_GetExtraWidth; $0)
	
	C_TEXT(Fnd_Find_Engine; $1)
	C_LONGINT(Fnd_Find_Engine; $2)
	
	C_TEXT(Fnd_Find_Engine2; $1; $3)
	C_POINTER(Fnd_Find_Engine2; $2)
	
	C_TEXT(Fnd_Find_Engine3; $1; $3)
	C_POINTER(Fnd_Find_Engine3; $2)
	
	C_TEXT(Fnd_Find_Info; $0; $1)
	
	C_TEXT(Fnd_Find_Now; $1)
	
	C_TEXT(Fnd_Find_PrefsGet; $0; $1)
	
	C_TEXT(Fnd_Find_PrefsPut; $1; $2)
	
	C_TEXT(Fnd_Find_SetEditorButton; $1; $2)
	
	C_LONGINT(Fnd_Find_SizeArrayObject; $0; $2)
	C_POINTER(Fnd_Find_SizeArrayObject; $1)
	C_TEXT(Fnd_Find_SizeArrayObject; $3)
	
	C_LONGINT(Fnd_Find_UpdateOperators; $1)
	C_OBJECT(Fnd_Find_UpdateOperators; $2)
	
	//MARK: Fnd_Info
	C_TEXT(Fnd_Info; $0; $1)
	
	//MARK: Fnd_Gen
	// BEGIN Modification by : Vincent TOURNIER(9/12/11)
	C_BOOLEAN(Fnd_Gen_IsRunning; $0)
	
	C_BOOLEAN(Fnd_Gen_Quitting; $1)
	C_BOOLEAN(Fnd_Gen_Quitting; $0)
	// END Modification by : Vincent TOURNIER(9/12/11)
	
	C_TEXT(Fnd_Gen_Alert; $1; $2)
	
	C_BOOLEAN(Fnd_Gen_Assert; $0; $1)
	C_TEXT(Fnd_Gen_Assert; $2)
	C_TEXT(Fnd_Gen_BugAlert; $1; $2)
	C_OBJECT(Fnd_Gen_BugAlert; $3)
	C_TEXT(Fnd_Gen_BugAlert2; $1; $2)
	C_OBJECT(Fnd_Gen_BugAlert2; $3)
	C_TEXT(Fnd_Gen_BugAlertDialog; $1; $2)
	C_LONGINT(Fnd_Gen_BugAlertDialog; $3)
	
	C_VARIANT(Fnd_Gen_UIWorker; $0)
	
	C_TEXT(Fnd_Gen_RunLoader; $1)
	C_TEXT(Fnd_Gen_RunCooperative; $1; $2)
	C_TEXT(Fnd_Gen_AnswerCooperative; $1)
	C_VARIANT(Fnd_Gen_AskCooperative; $0)
	C_TEXT(Fnd_Gen_AskCooperative; $1)
	C_COLLECTION(Fnd_Gen_AskCooperative; $2)
	C_TEXT(Fnd_Gen_StoreList; $1)
	C_TEXT(Fnd_Gen_ListToArray; $1)
	C_POINTER(Fnd_Gen_ListToArray; $2)
	
	C_BOOLEAN(Fnd_Gen_CanCallHostMethod; $0)
	C_TEXT(Fnd_Gen_CanCallHostMethod; $1)
	
	C_LONGINT(Fnd_Gen_ButtonText; $0; $3)
	C_VARIANT(Fnd_Gen_ButtonText; $1; ${4})
	C_TEXT(Fnd_Gen_ButtonText; $2)
	
	C_LONGINT(Fnd_Gen_CenterWindow; $0; $1; $2; $3; $4)
	C_TEXT(Fnd_Gen_CenterWindow; $5)
	C_BOOLEAN(Fnd_Gen_CenterWindow; $6)
	
	C_BOOLEAN(Fnd_Gen_ComponentAvailable; $0)
	C_TEXT(Fnd_Gen_ComponentAvailable; $1)
	C_TEXT(Fnd_Gen_FindComponent; $1)
	
	C_TEXT(Fnd_Gen_ComponentCheck; $1; $2)
	
	C_POINTER(Fnd_Gen_ComponentData; $1; $2; $3)
	
	C_TEXT(Fnd_Gen_ComponentInfo; $0; $1; $2)
	
	C_LONGINT(Fnd_Gen_CurrentFormType; $0; $1)
	
	C_POINTER(Fnd_Gen_CurrentTable; $0; $1)
	
	C_TEXT(Fnd_Gen_FileName; $0; $1)
	
	C_LONGINT(Fnd_Gen_GetArrayWidth; $0; $3; $4)
	C_POINTER(Fnd_Gen_GetArrayWidth; $1)
	C_TEXT(Fnd_Gen_GetArrayWidth; $2)
	
	C_TEXT(Fnd_Gen_GetDatabaseInfo; $0; $1)
	
	C_TEXT(Fnd_Gen_GetString; $0; $1; $2; $3; $4; $5; $6)
	
	C_TEXT(Fnd_Gen_Info; $0; $1)
	
	C_BOOLEAN(Fnd_Gen_LaunchAsNewProcess; $0)
	C_TEXT(Fnd_Gen_LaunchAsNewProcess; $1; $2)
	
	C_TEXT(Fnd_Gen_MenuBar; $1)
	
	C_LONGINT(Fnd_Gen_Platform; $0)
	
	C_BOOLEAN(Fnd_Gen_PlugInAvailable; $0)
	C_TEXT(Fnd_Gen_PlugInAvailable; $1)
	
	C_LONGINT(Fnd_Gen_PositionR; $0)
	C_TEXT(Fnd_Gen_PositionR; $1; $2)
	
	C_BOOLEAN(Fnd_Gen_QuitNow; $0; $1)
	
	C_TEXT(Fnd_Gen_GeneratedReport; $1; $2)
	
	C_BOOLEAN(Fnd_Gen_HasTypingEntries; $0)
	C_TEXT(Fnd_Gen_HasTypingEntries; $1; $2)
	
	C_TEXT(Fnd_Gen_MethodBody; $0; $1)
	C_TEXT(Fnd_Gen_MethodSignature; $0; $1)
	
	C_TEXT(Fnd_Gen_RequiredHostMethod; $1)
	C_TEXT(Fnd_Gen_RequiredHookMethod; $1)  // Added  by: Walt Nelson(Apr 25 2009)
	
	C_TEXT(Fnd_Gen_SetDatabaseInfo; $1; $2)
	
	C_TEXT(Fnd_Gen_SetLocalizationStrings; $1)
	C_POINTER(Fnd_Gen_SetLocalizationStrings; $2; $3)
	
	C_BOOLEAN(Fnd_Gen_TableExists; $0)
	C_TEXT(Fnd_Gen_TableExists; $1)
	C_BOOLEAN(Fnd_Gen_ConfirmCreateTable; $0)
	C_TEXT(Fnd_Gen_ConfirmCreateTable; $1)
	C_BOOLEAN(Fnd_Gen_ConfirmHostChanges; $0)
	C_COLLECTION(Fnd_Gen_InstallerItems; $0)
	C_BOOLEAN(Fnd_Gen_InstallerItems; $1)
	C_TEXT(Fnd_Gen_InstallerIconHtml; $0)
	C_COLLECTION(Fnd_Gen_InstallerIconHtml; $1)
	C_OBJECT(Fnd_Gen_InstallerIconHtml; $2; $3)
	C_BOOLEAN(Fnd_Gen_InstallerRun; $0)
	C_BOOLEAN(Fnd_Gen_InstallerRun; $1)
	C_BOOLEAN(Fnd_Gen_InstallerRun; $2)
	C_TEXT(Fnd_Gen_TableUpgradeReason; $0; $1)
	C_BOOLEAN(Fnd_Gen_UpgradeTable; $0)
	C_TEXT(Fnd_Gen_UpgradeTable; $1)
	C_BOOLEAN(Fnd_Gen_InstallHostForm; $0)
	C_TEXT(Fnd_Gen_InstallHostForm; $1)
	C_COLLECTION(Fnd_Gen_CfgItems; $0)
	C_TEXT(Fnd_Gen_CfgToolbarMode; $0)
	C_TEXT(Fnd_Gen_CfgPrefCategory; $0; $1)
	C_VARIANT(Fnd_Gen_CfgPrefCategory; $2)
	C_LONGINT(Fnd_Gen_CfgPrefCategory; $3)
	C_OBJECT(Fnd_Gen_CfgPrefsReset; $0; $1)
	C_OBJECT(Fnd_Gen_CfgStartup; $0)
	C_OBJECT(Fnd_Gen_CfgFormsReinstall; $0)
	C_COLLECTION(Fnd_Gen_CfgInstall; $0; $1)
	C_TEXT(Fnd_Gen_CfgPageHtml; $0)
	C_OBJECT(Fnd_Gen_CfgPageHtml; $1)
	C_COLLECTION(Fnd_Gen_CfgPageHtml; $2)
	C_TEXT(Fnd_Gen_CfgPageShow; $0; $1; $2)
	C_BOOLEAN(Fnd_Gen_CfgFormUpdate; $1)
	C_LONGINT(Fnd_Gen_CfgProgressNew; $0)
	C_TEXT(Fnd_Gen_CfgProgressNew; $1)
	C_REAL(Fnd_Gen_CfgProgressNew; $2)
	C_TEXT(Fnd_Gen_CfgProgressNew; $3)
	C_TEXT(Fnd_Gen_CfgIconName; $0; $1)
	C_COLLECTION(Fnd_Gen_CfgIconFiles; $0; $1)
	C_OBJECT(Fnd_Gen_CfgIconGroup; $0)
	C_COLLECTION(Fnd_Gen_CfgIconGroup; $1; $2)
	C_BOOLEAN(Fnd_Gen_CfgIconExists; $0)
	C_TEXT(Fnd_Gen_CfgIconExists; $1)
	C_OBJECT(Fnd_Gen_CfgIconExists; $2)
	C_OBJECT(Fnd_Gen_CfgIconCheck; $1; $2)
	C_OBJECT(Fnd_Gen_CfgIconHostSet; $0; $1)
	C_TEXT(Fnd_Gen_CfgIconWarnings; $0)
	C_OBJECT(Fnd_Gen_CfgIconWarnings; $1)
	C_COLLECTION(Fnd_Gen_CfgIconDrop; $1)
	C_BOOLEAN(Fnd_Gen_CfgIconDrop; $2)
	C_OBJECT(Fnd_Gen_CfgIconPreview; $1)
	C_OBJECT(Fnd_Gen_CfgIconRun; $0; $2)
	C_COLLECTION(Fnd_Gen_CfgIconRun; $1)
	C_BOOLEAN(Fnd_Gen_CfgIconRun; $3)
	C_LONGINT(Fnd_Gen_CfgIconCanDrop; $0)
	C_BOOLEAN(Fnd_Gen_CfgIconRemove; $1)
	C_TEXT(Fnd_Gen_HostFileHash; $0)
	C_OBJECT(Fnd_Gen_HostFileHash; $1)
	C_BOOLEAN(Fnd_Gen_HostFoldersMatch; $0)
	C_OBJECT(Fnd_Gen_HostFoldersMatch; $1; $2)
	C_COLLECTION(Fnd_Gen_HostFileStates; $0)
	C_OBJECT(Fnd_Gen_HostFileStates; $1; $2)
	C_TEXT(Fnd_Gen_HookTemplate; $0; $1)
	C_COLLECTION(Fnd_Gen_HookLines; $0)
	C_TEXT(Fnd_Gen_HookLines; $1)
	C_BOOLEAN(Fnd_Gen_HookLines; $2)
	C_TEXT(Fnd_Gen_HookNormalise; $0; $1)
	C_OBJECT(Fnd_Gen_HookUpdate; $0)
	C_TEXT(Fnd_Gen_HookUpdate; $1; $2)
	C_COLLECTION(Fnd_Gen_HookStates; $0)
	C_BOOLEAN(Fnd_Gen_HookApply; $0)
	C_OBJECT(Fnd_Gen_HookApply; $1)
	C_TEXT(Fnd_Gen_HookApply; $2; $3)
	C_OBJECT(Fnd_Gen_HookPropose; $1)
	C_OBJECT(Fnd_Gen_HookBackupTidy; $1)
	C_LONGINT(Fnd_Gen_HookBackupTidy; $2)
	C_OBJECT(Fnd_Gen_HookStage; $0; $2)
	C_COLLECTION(Fnd_Gen_HookStage; $1)
	C_TEXT(Fnd_Gen_HookReviewPage; $0)
	C_OBJECT(Fnd_Gen_HookReviewPage; $1; $2)
	C_TEXT(Fnd_Gen_HookReviewAct; $1)
	C_COLLECTION(Fnd_Gen_HookAliases; $0)
	C_TEXT(Fnd_Gen_HookAliases; $1; $2)
	C_TEXT(Fnd_Gen_HookMerge; $0; $2)
	C_OBJECT(Fnd_Gen_HookMerge; $1)
	C_BOOLEAN(Fnd_Gen_HookIsOpen; $0)
	C_TEXT(Fnd_Gen_HookIsOpen; $1)
	C_COLLECTION(Fnd_Gen_HookUncommentKeys; $0; $1)
	C_BOOLEAN(Fnd_Gen_UpdateNoticeDue; $0)
	C_OBJECT(Fnd_Gen_UpdateNoticeDue; $1)
	C_TEXT(Fnd_Gen_UpdateNoticeDue; $2)
	C_OBJECT(Fnd_Gen_UpdateRecord; $0; $1)
	C_COLLECTION(Fnd_Gen_DiffLines; $0; $1; $2)
	C_COLLECTION(Fnd_Gen_DiffKeyed; $0; $1; $2)
	C_LONGINT(Fnd_Gen_DiffCode; $0)
	C_TEXT(Fnd_Gen_DiffCode; $1)
	C_OBJECT(Fnd_Gen_DiffCode; $2)
	C_COLLECTION(Fnd_Gen_DiffCode; $3)
	C_POINTER(Fnd_Gen_DiffLCS; $1; $2; $5; $6; $9; $10)
	C_LONGINT(Fnd_Gen_DiffLCS; $3; $4; $7; $8)
	C_POINTER(Fnd_Gen_DiffSMS; $1; $4; $7; $8; $9; $10)
	C_LONGINT(Fnd_Gen_DiffSMS; $2; $3; $5; $6)
	C_POINTER(Fnd_Gen_DiffOptimise; $1; $2)
	C_LONGINT(Fnd_Gen_DiffOptimise; $3)
	C_COLLECTION(Fnd_Gen_DiffList; $0)
	C_POINTER(Fnd_Gen_DiffList; $1; $2)
	C_LONGINT(Fnd_Gen_DiffList; $3; $4)
	C_COLLECTION(Fnd_Gen_DiffSide; $0; $1; $2)
	C_TEXT(Fnd_Gen_DiffSide; $3)
	C_LONGINT(Fnd_Gen_DiffSide; $4; $5; $6)
	C_BOOLEAN(Fnd_Gen_DiffSame; $0)
	C_COLLECTION(Fnd_Gen_DiffSame; $1; $2)
	C_OBJECT(Fnd_Gen_DiffMerge3; $0; $4)
	C_COLLECTION(Fnd_Gen_DiffMerge3; $1; $2; $3)
	C_TEXT(Fnd_Gen_DiffEsc; $0; $1)
	C_TEXT(Fnd_Gen_DiffHead; $0; $1; $2)
	C_TEXT(Fnd_Gen_DiffRow; $0; $1; $3; $4; $6)
	C_LONGINT(Fnd_Gen_DiffRow; $2; $5)
	C_TEXT(Fnd_Gen_DiffHtml; $0; $3; $4)
	C_COLLECTION(Fnd_Gen_DiffHtml; $1; $2)
	C_OBJECT(Fnd_Gen_DiffHtml; $5)
	C_TEXT(Fnd_Gen_DiffMergeHtml; $0)
	C_OBJECT(Fnd_Gen_DiffMergeHtml; $1; $2)
	
	C_BOOLEAN(Fnd_Gen_ToolbarDisplayed; $0)
	
	C_POINTER(Fnd_Gen_VerifyStructureItem; $0)
	C_TEXT(Fnd_Gen_VerifyStructureItem; $1; $2)
	C_LONGINT(Fnd_Gen_VerifyStructureItem; $3)
	C_BOOLEAN(Fnd_Gen_VerifyStructureItem; $4)
	
	C_BOOLEAN(Fnd_Gen_RunningInHost; $1; $0)  // Modified by: Wayne Stewart(2nd March 2009)
	C_BOOLEAN(Fnd_Gen_WaitToContinue; $1; $0)  // Modified by: Walt Nelson(2/19/10)per Wayne Stewart
	
	C_BOOLEAN(Fnd_Tbl_UserCanAccess; $0)  // Added by: Doug Hall 7 February, 2023
	C_POINTER(Fnd_Tbl_UserCanAccess; $1)  // Added by: Doug Hall 7 February, 2023
	
	C_POINTER(Fnd_Gen_TableOf; $1; $0)
	
	C_VARIANT(Fnd_Gen_TablePointer; $1)
	C_POINTER(Fnd_Gen_TablePointer; $0)
	
	
	C_VARIANT(Fnd_Gen_TableIsVisible; $1)
	C_BOOLEAN(Fnd_Gen_TableIsVisible; $0)
	
	C_VARIANT(Fnd_Gen_FieldIsVisible; $1)
	C_LONGINT(Fnd_Gen_FieldIsVisible; $2)
	C_BOOLEAN(Fnd_Gen_FieldIsVisible; $0)
	
	
	//MARK: Fnd_Grid
	
	C_LONGINT(Fnd_Grid_ColumnDef; $1)
	C_VARIANT(Fnd_Grid_ColumnDef; $2)
	C_OBJECT(Fnd_Grid_ColumnDef; $0; $3)
	
	C_TEXT(Fnd_Grid_ColumnName; $0; $1; $2; $3)
	
	C_LONGINT(Fnd_Grid_ColumnDefaults; $1)
	C_TEXT(Fnd_Grid_ColumnDefaults; $2)
	C_OBJECT(Fnd_Grid_ColumnDefaults; $0)
	
	C_OBJECT(Fnd_Grid_InsertColumn; $1)
	C_LONGINT(Fnd_Grid_InsertColumn; $2)
	C_TEXT(Fnd_Grid_InsertColumn; $3)
	
	C_TEXT(Fnd_Grid_ColumnObjectName; $0; $1)
	
	C_POINTER(Fnd_Grid_FieldPointer; $0)
	C_OBJECT(Fnd_Grid_FieldPointer; $1)
	C_TEXT(Fnd_Grid_FieldPointer; $2)
	
	C_TEXT(Fnd_Grid_FormulaType; $1)
	C_OBJECT(Fnd_Grid_FormulaType; $2)
	C_LONGINT(Fnd_Grid_FormulaType; $0)
	
	C_LONGINT(Fnd_Grid_FitColumnsWidth; $0; $1; $2; $3)
	
	C_VARIANT(Fnd_Grid_FieldType; $1)
	C_LONGINT(Fnd_Grid_FieldType; $0; $2)
	
	C_TEXT(Fnd_Grid_FieldName; $0; $1)
	C_LONGINT(Fnd_Grid_FieldName; $2)
	
	C_LONGINT(Fnd_Grid_PrimaryKey; $0; $1)
	
	C_TEXT(Fnd_Grid_RelatedPath; $1)
	C_POINTER(Fnd_Grid_RelatedPath; $2)
	C_OBJECT(Fnd_Grid_RelatedPath; $0)
	
	
	//MARK: Fnd_IO2
	C_BOOLEAN(Fnd_IO_AddMultipleRecords; $0; $1)
	
	C_POINTER(Fnd_IO_CallOnValidate; $1)
	C_TEXT(Fnd_IO_CallOnValidate; $2)
	
	C_BOOLEAN(Fnd_IO_DisplayNavButtons; $0; $1)
	
	C_LONGINT(Fnd_IO_DisplayRecord; $0)
	C_VARIANT(Fnd_IO_DisplayRecord; $1)
	C_LONGINT(Fnd_IO_DisplayRecord; $2)
	C_BOOLEAN(Fnd_IO_DisplayRecord; $3)  // [1] Added by: John Craig (12/14/09)
	
	C_VARIANT(Fnd_IO_DisplayRecord2; $1)
	C_LONGINT(Fnd_IO_DisplayRecord2; $2; $3)
	C_BOOLEAN(Fnd_IO_DisplayRecord2; $4)  // [1] Added by: John Craig (12/14/09)
	
	C_LONGINT(Fnd_IO_DisplayRecord3; $1)
	
	C_POINTER(Fnd_IO_DisplayTable; $1)
	C_BOOLEAN(Fnd_IO_DisplayTable; $2)
	
	C_POINTER(Fnd_IO_DisplayTable2; $1)
	
	C_TEXT(Fnd_IO_Info; $0; $1)
	
	C_BOOLEAN(Fnd_IO_InputFormClose; $0)
	
	C_TEXT(Fnd_IO_InputFormName; $0; $1)
	C_OBJECT(Fnd_IO_InputFormName; $2)
	C_VARIANT(Fnd_IO_InputFormDialog; $1)
	C_OBJECT(Fnd_IO_InputFormDialog; $2)
	C_VARIANT(Fnd_IO_InputFormShown; $0)
	C_BOOLEAN(Fnd_IO_InputFormResize; $1)
	
	C_POINTER(Fnd_IO_InputFormObjectMethod; $1)
	C_TEXT(Fnd_IO_InputFormObjectMethod; $2)  // Modified by: Walt Nelson (3/1/10) per DGN
	
	C_TEXT(Fnd_IO_GetWindowTitle; $0)
	C_POINTER(Fnd_IO_GetWindowTitle; $1)
	C_LONGINT(Fnd_IO_GetWindowTitle; $2)
	
	C_BOOLEAN(Fnd_IO_MultiWindow; $0; $1)
	
	C_TEXT(Fnd_IO_OutputFormName; $0; $1)
	
	C_POINTER(Fnd_IO_NotifyList; $1)
	
	C_POINTER(Fnd_IO_RecordDialog; $1)
	C_BOOLEAN(Fnd_IO_RecordDialog; $2)
	C_COLLECTION(Fnd_IO_RecordDialog; $3)
	
	C_LONGINT(Fnd_IO_RecordEdited; $0; $2)
	C_POINTER(Fnd_IO_RecordEdited; $1)
	
	C_TEXT(Fnd_IO_RouteClassify; $0; $1)
	
	C_OBJECT(Fnd_IO_RouteScan; $0)
	
	C_TEXT(Fnd_IO_StripComments; $0; $1)
	
	C_TEXT(Fnd_IO_ToolbarIconGroup; $0; $1)
	
	C_BOOLEAN(Fnd_IO_UseDialog; $0; $3)
	C_VARIANT(Fnd_IO_UseDialog; $1; $2)
	
	C_BOOLEAN(Fnd_IO_KeepPage; $0; $3)
	C_VARIANT(Fnd_IO_KeepPage; $1; $2)
	
	//MARK: Fnd_Incl
	C_TEXT(Fnd_Incl_AddRow; $1)
	
	C_TEXT(Fnd_Incl_AddColumn; $1; $4; $6)
	C_VARIANT(Fnd_Incl_AddColumn; $2)
	C_LONGINT(Fnd_Incl_AddColumn; $3; $5)
	C_BOOLEAN(Fnd_Incl_AddColumn; $7)
	
	C_VARIANT(Fnd_Incl_AddField; $1)
	C_LONGINT(Fnd_Incl_AddField; $2; $4)
	C_TEXT(Fnd_Incl_AddField; $3; $5)
	C_BOOLEAN(Fnd_Incl_AddField; $6)
	
	C_VARIANT(Fnd_Incl_Table; $1)
	C_TEXT(Fnd_Incl_Table; $2)
	C_POINTER(Fnd_Incl_Table; $0)
	
	C_TEXT(Fnd_Incl_AttachIn; $1)
	C_BOOLEAN(Fnd_Incl_AttachIn; $2)
	C_COLLECTION(Fnd_Incl_AttachIn; $3)
	
	C_TEXT(Fnd_Incl_AttachPending; $1)
	
	C_TEXT(Fnd_Incl_AddColumnIn; $1)
	C_VARIANT(Fnd_Incl_AddColumnIn; $2)
	C_OBJECT(Fnd_Incl_AddColumnIn; $3)
	
	C_TEXT(Fnd_Incl_InSubform; $1)
	C_BOOLEAN(Fnd_Incl_InSubform; $0)
	
	C_TEXT(Fnd_Incl_FilterHide; $1)
	
	C_TEXT(Fnd_Incl_Attach; $1; $2)
	C_COLLECTION(Fnd_Incl_Attach; $3)
	C_OBJECT(Fnd_Incl_Attach; $4)
	
	C_OBJECT(Fnd_Incl_ButtonMethod; $1)
	
	C_TEXT(Fnd_Incl_Callback; $1)
	C_OBJECT(Fnd_Incl_Callback; $2)
	C_BOOLEAN(Fnd_Incl_Callback; $0)
	
	C_TEXT(Fnd_Incl_CellChanged; $1; $3)
	C_LONGINT(Fnd_Incl_CellChanged; $2)
	
	
	
	C_TEXT(Fnd_Incl_Info; $0; $1)
	
	C_TEXT(Fnd_Incl_InsertColumn; $1)
	C_OBJECT(Fnd_Incl_InsertColumn; $2)
	C_LONGINT(Fnd_Incl_InsertColumn; $3)
	
	C_TEXT(Fnd_Incl_List; $1)
	C_OBJECT(Fnd_Incl_List; $0)
	
	C_TEXT(Fnd_Incl_Load; $1)
	
	C_TEXT(Fnd_Incl_ReadLayout; $1; $2)
	
	C_TEXT(Fnd_Incl_RelationTarget; $0; $1; $2)
	
	C_TEXT(Fnd_Incl_ToManyNames; $1)
	C_COLLECTION(Fnd_Incl_ToManyNames; $0)
	
	C_TEXT(Fnd_Incl_DeleteRow; $1)
	
	C_TEXT(Fnd_Incl_EditRow; $1)
	
	C_TEXT(Fnd_Incl_FillLastColumn; $1)
	
	C_LONGINT(Fnd_Incl_FilterBackdrop; $1; $2)
	C_BOOLEAN(Fnd_Incl_FilterBackdrop; $3)
	C_PICTURE(Fnd_Incl_FilterBackdrop; $0)
	
	C_TEXT(Fnd_Incl_FilterLabel; $0; $1)
	
	C_LONGINT(Fnd_Incl_FilterOperators; $1)
	C_COLLECTION(Fnd_Incl_FilterOperators; $0)
	
	C_OBJECT(Fnd_Incl_FilterQuery; $0; $1)
	
	C_TEXT(Fnd_Incl_FilterShow; $1; $2)
	
	C_COLLECTION(Fnd_Incl_LayoutPosition; $1; $2)
	C_TEXT(Fnd_Incl_LayoutPosition; $3)
	C_LONGINT(Fnd_Incl_LayoutPosition; $0)
	
	C_TEXT(Fnd_Incl_LayoutSave; $1)
	
	C_TEXT(Fnd_Incl_OpenModal; $1)
	C_LONGINT(Fnd_Incl_OpenModal; $2)
	C_COLLECTION(Fnd_Incl_OpenModal; $3)
	
	C_OBJECT(Fnd_Incl_OpenMode; $1)
	C_TEXT(Fnd_Incl_OpenMode; $0)
	
	C_TEXT(Fnd_Incl_OpenRow; $1)
	C_OBJECT(Fnd_Incl_OpenRow; $2)
	
	C_OBJECT(Fnd_Incl_ParentKey; $0; $1)
	
	C_OBJECT(Fnd_Incl_SaveEntity; $0; $1)
	C_BOOLEAN(Fnd_Incl_SaveEntity; $2)
	
	C_TEXT(Fnd_Incl_SaveFailed; $1)
	C_OBJECT(Fnd_Incl_SaveFailed; $2; $3)
	
	C_TEXT(Fnd_Incl_UpdateButtons; $1)
	
	C_TEXT(Fnd_Incl_Update; $1)
	
	//MARK: Fnd_List
	C_TEXT(Fnd_List_AddButton; $1)
	
	C_TEXT(Fnd_List_AddItem; $1; $2)
	
	C_TEXT(Fnd_List_SortList; $1)
	
	C_TEXT(Fnd_List_AddToListEditor; $1)
	
	C_LONGINT(Fnd_List_ChoiceList; $0)
	C_TEXT(Fnd_List_ChoiceList; $1)
	C_POINTER(Fnd_List_ChoiceList; $2)
	
	C_TEXT(Fnd_List_EditOne; $1)
	
	C_TEXT(Fnd_List_EditOne2; $1)
	
	C_TEXT(Fnd_List_XML_GetDateTime; $0)
	
	C_TEXT(Fnd_List_Info; $0; $1)
	
	C_TEXT(Fnd_List_ListToRecord; $1)
	
	C_LONGINT(Fnd_List_SetLoadedList; $1)
	
	C_OBJECT(Fnd_List_Dataclass; $0)
	
	C_BOOLEAN(Fnd_List_SaveEntity; $0)
	C_OBJECT(Fnd_List_SaveEntity; $1)
	C_LONGINT(Fnd_List_SaveEntity; $2)
	
	C_BOOLEAN(Fnd_List_RecordLoaded; $0)
	C_POINTER(Fnd_List_RecordLoaded; $1)
	C_LONGINT(Fnd_List_RecordLoaded; $2)
	
	C_TEXT(Fnd_List_XML_SetDateTime; $1)
	
	C_TEXT(Fnd_List_XML_FilePath; $0)
	
	C_BOOLEAN(Fnd_List_UseTypeAhead; $1; $0)
	C_TEXT(Fnd_List_TypeAhead; $1)
	
	C_BOOLEAN(Fnd_List_DoesListExist; $0)
	C_TEXT(Fnd_List_DoesListExist; $1)
	
	//MARK: Fnd_Loc
	C_POINTER(Fnd_Loc_FixButtonWidths; ${1})
	
	C_LONGINT(Fnd_Loc_Editor; $1)
	
	C_POINTER(Fnd_Loc_Editor_ArrayToList; $1)
	C_TEXT(Fnd_Loc_Editor_ArrayToList; $2)
	
	C_BOOLEAN(Fnd_Loc_Editor_EditorClosed; $0)
	
	C_VARIANT(Fnd_Loc_FixLabelWidths; ${1})
	
	C_TEXT(Fnd_Loc_GetString; $0; $1; $2; ${3})
	
	C_TEXT(Fnd_Loc_ListToArray; $1)
	C_POINTER(Fnd_Loc_ListToArray; $2)
	
	C_TEXT(Fnd_Loc_Info; $0; $1)
	
	C_TEXT(Fnd_Loc_LanguageCode; $0; $1)
	
	C_TEXT(Fnd_Loc_LoadStringList; $1)
	
	C_TEXT(Fnd_Loc_SetLocalizationStrings; $1)
	C_POINTER(Fnd_Loc_SetLocalizationStrings; $2; $3)
	
	C_POINTER(Fnd_Loc_ArrayToList; $1)
	C_TEXT(Fnd_Loc_ArrayToList; $2)
	
	C_TEXT(Fnd_Loc_LoadTranslation; $1; $2)
	
	C_TEXT(Fnd_Loc_StoreStrings; $1)
	C_POINTER(Fnd_Loc_StoreStrings; $2; $3)
	
	C_TEXT(Fnd_Loc_DefaultLanguage; $0)
	
	//MARK: Fnd_Log
	C_TEXT(Fnd_Log_Extension; $1; $0)
	C_TEXT(Fnd_Log_ResolveFileName; $1; $0)
	
	C_TEXT(Fnd_Log_Info; $1; $0)
	C_LONGINT(Fnd_Log_FormEventAsText; $1)
	C_TEXT(Fnd_Log_FormEventAsText; $0)
	
	C_TEXT(Fnd_Log_This; $1; $2; $3)
	C_BOOLEAN(Fnd_Log_Enable; $0; $1)
	C_VARIANT(Fnd_Log_AddEntry; ${1})
	C_LONGINT(Fnd_Log_MaximumSize; $1; $0)
	
	//MARK: Fnd_Menu
	C_TEXT(Fnd_Menu_BuildMenuBar; $0)
	
	C_TEXT(Fnd_Menu_DisableAllMenuItems; $1)
	
	C_TEXT(Fnd_Menu_EnableAllMenuItems; $1)
	
	C_TEXT(Fnd_Menu_Info; $0; $1)
	
	C_TEXT(Fnd_Menu_MenuBar; $1)
	
	C_TEXT(Fnd_Menu_MenuBarName; $0; $1)
	C_LONGINT(Fnd_Menu_MenuBarName; $2)
	
	C_BOOLEAN(Fnd_Menu_QueryEditor; $1)
	
	C_LONGINT(Fnd_Menu_SetMenuItem; $1; $2)
	C_TEXT(Fnd_Menu_SetMenuItem; $3)
	
	C_TEXT(Fnd_Menu_Window_Add; $1)
	C_BOOLEAN(Fnd_Menu_Window_Add; $2)
	
	C_LONGINT(Fnd_Menu_Window_Remove; $1)
	
	//MARK: Fnd_Msg
	
	C_TEXT(Fnd_Msg_Broadcast; $1; $2)
	
	C_TEXT(Fnd_Msg_Get; $0)
	C_POINTER(Fnd_Msg_Get; $1)
	
	C_TEXT(Fnd_Msg_GetParameter; $0; $1)
	C_LONGINT(Fnd_Msg_GetParameter; $2)
	
	C_TEXT(Fnd_Msg_Info; $0; $1)
	
	C_TEXT(Fnd_Msg_PackParameters; $0; $1; ${2})
	
	
	C_LONGINT(Fnd_Msg_Send; $1)
	C_TEXT(Fnd_Msg_Send; $2)
	C_POINTER(Fnd_Msg_Send; $3)
	
	//MARK: Fnd_Nav
	C_LONGINT(Fnd_Nav_Add; $0)
	C_TEXT(Fnd_Nav_Add; $1)
	C_OBJECT(Fnd_Nav_Add; $2)
	
	C_TEXT(Fnd_Nav_AddButtonMethod; $1; $2)
	C_LONGINT(Fnd_Nav_AddButtonMethod; $3; $4)
	
	C_POINTER(Fnd_Nav_AddButtonTable; $1)
	C_TEXT(Fnd_Nav_AddButtonTable; $2)
	C_LONGINT(Fnd_Nav_AddButtonTable; $3; $4)
	
	C_LONGINT(Fnd_Nav_ButtonMethod; $1)
	
	C_TEXT(Fnd_Nav_Delete; $1)
	
	C_TEXT(Fnd_Nav_Info; $0; $1)
	
	C_LONGINT(Fnd_Nav_WindowHeight; $0)
	
	C_LONGINT(Fnd_Nav_WindowWidth; $0)
	
	//MARK: Fnd_Obj
	C_OBJECT(Fnd_Obj_SaveToFile; $1)
	C_TEXT(Fnd_Obj_SaveToFile; $2)
	C_BOOLEAN(Fnd_Obj_SaveToFile; $3)
	
	C_OBJECT(Fnd_Obj_LoadFromFile; $0)
	C_TEXT(Fnd_Obj_LoadFromFile; $1)
	
	//MARK: Fnd_Out
	C_BOOLEAN(Fnd_Out_Active; $0; $1)
	
	C_VARIANT(Fnd_Out_AddField; $1)
	C_LONGINT(Fnd_Out_AddField; $2; $4)
	C_TEXT(Fnd_Out_AddField; $3; $5)
	C_BOOLEAN(Fnd_Out_AddField; $6)
	
	C_VARIANT(Fnd_Out_Table; $1)
	C_POINTER(Fnd_Out_Table; $0)
	
	C_LONGINT(Fnd_Out_AddToSelection; $1)
	
	// The right-click menu
	C_TEXT(Fnd_Out_ContextMenuAdd; $1; $2)
	C_BOOLEAN(Fnd_Out_ContextMenuAdd; $3)
	C_BOOLEAN(Fnd_Out_ContextMenuEnable; $1)
	C_LONGINT(Fnd_Out_ContextMenuPrepare; $1)
	
	// FND-81 search box
	C_VARIANT(Fnd_Out_AddSearchField; $1)
	C_TEXT(Fnd_Out_AddSearchField; $2; $3)
	C_TEXT(Fnd_Out_SearchHint; $1; $2)
	C_TEXT(Fnd_Out_SearchRun; $1)
	C_OBJECT(Fnd_Out_SearchQuery; $0; $1)
	C_TEXT(Fnd_Out_SearchQuery; $2)
	C_DATE(Fnd_Out_SearchDate; $0)
	C_TEXT(Fnd_Out_SearchDate; $1)
	C_LONGINT(Fnd_Out_SearchFieldType; $0)
	C_OBJECT(Fnd_Out_SearchFieldType; $1)
	C_TEXT(Fnd_Out_SearchFieldType; $2)
	C_TEXT(Fnd_Out_SearchHelp; $0)
	C_LONGINT(Fnd_Out_SearchHelp; $1)
	C_BOOLEAN(Fnd_Out_SearchClear; $1)
	
	C_BOOLEAN(Fnd_Out_AllowCustomColumns; $0; $1)
	
	C_LONGINT(Fnd_Out_ApplyDefaults; $1)
	
	C_OBJECT(Fnd_Out_AppearanceMerge; $0; $1; $2; $3; $4; $5)
	
	C_COLLECTION(Fnd_Out_ApplyViewOptions; $0; $1)
	
	C_LONGINT(Fnd_Out_CandidateColumns; $1)
	C_COLLECTION(Fnd_Out_CandidateColumns; $0)
	
	C_TEXT(Fnd_Out_ColumnFont; $0)
	C_OBJECT(Fnd_Out_ColumnFont; $1)
	
	
	
	C_LONGINT(Fnd_Out_ColumnVAlign; $0)
	C_OBJECT(Fnd_Out_ColumnVAlign; $1)
	
	
	C_LONGINT(Fnd_Out_EditRecord; $1)
	
	C_OBJECT(Fnd_Out_EditSelection; $1)
	
	C_LONGINT(Fnd_Out_EditSelectionProc; $1)
	C_COLLECTION(Fnd_Out_EditSelectionProc; $2)
	C_LONGINT(Fnd_Out_EditSelectionProc; $3)
	
	C_BOOLEAN(Fnd_Out_CustomAllowed; $0)
	
	C_TEXT(Fnd_Out_CustomGate; $1)
	C_OBJECT(Fnd_Out_CustomGate; $0)
	
	C_TEXT(Fnd_Out_Default; $1)
	C_VARIANT(Fnd_Out_Default; $0; $2)
	
	C_TEXT(Fnd_Out_Info; $0; $1)
	
	C_LONGINT(Fnd_Out_getPrimaryKey; $1; $0)
	
	
	C_COLLECTION(Fnd_Out_RestoreVisibleColumns; $1)
	
	C_LONGINT(Fnd_Out_ViewOptionsPrefName; $1)
	C_TEXT(Fnd_Out_ViewOptionsPrefName; $0)
	
	C_OBJECT(Fnd_Out_ViewOptionsState; $0)
	
	C_COLLECTION(Fnd_Out_ViewOptionsRetarget; $1)
	C_OBJECT(Fnd_Out_ViewOptionsRetarget; $2)
	
	C_OBJECT(Fnd_Out_ViewOptionsApply; $0; $1)
	C_TEXT(Fnd_Out_ViewOptionsApply; $2)  // FND-72 Phase B1: optional action
	
	// FND-72 Phase B2
	
	C_TEXT(Fnd_Out_ViewOptionsSend; $1)
	C_OBJECT(Fnd_Out_ViewOptionsSend; $2)
	
	C_VARIANT(Fnd_Out_fieldType; $1)
	C_LONGINT(Fnd_Out_fieldType; $0)
	C_LONGINT(Fnd_Out_fieldType; $2)
	
	
	C_OBJECT(Fnd_Out_FontChoice; $0)
	C_TEXT(Fnd_Out_FontChoice; $1)
	
	C_LONGINT(Fnd_Out_FormMethod; $1)
	
	C_TEXT(Fnd_Out_fieldName; $1; $0)
	C_LONGINT(Fnd_Out_fieldName; $2)
	
	// FND-72 Phase B1
	C_OBJECT(Fnd_Out_ViewOptionsWithDefaults; $0; $1)
	
	C_OBJECT(Fnd_Out_ViewOptionsSave; $1)
	
	C_OBJECT(Fnd_Out_ViewOptionsLoad; $0)
	
	C_LONGINT(Fnd_Out_DevConfigLoad; $1)
	C_OBJECT(Fnd_Out_DevConfigLoad; $0; $2)
	
	C_LONGINT(Fnd_Out_DevConfigSave; $1)
	C_OBJECT(Fnd_Out_DevConfigSave; $2; $3)
	
	C_LONGINT(Fnd_Out_DevConfigForTable; $1)
	C_OBJECT(Fnd_Out_DevConfigForTable; $0)
	
	C_TEXT(Fnd_Out_HideField; $1)
	
	C_LONGINT(Fnd_Out_MaxRelationDepth; $1)
	
	C_BOOLEAN(Fnd_Out_PaletteIsOpen; $0)
	
	C_COLLECTION(Fnd_Out_ColumnReplayPlan; $0; $1; $2)
	C_COLLECTION(Fnd_Out_ColumnReplayFit; $0; $1)
	C_LONGINT(Fnd_Out_FitColumns; $1)
	C_OBJECT(Fnd_Out_FitColumnsStep; $1)
	C_OBJECT(Fnd_Out_ColumnReplayFit; $2)
	C_LONGINT(Fnd_Out_ColumnReplayFit; $3)
	
	C_TEXT(Fnd_Out_SpareWidthTarget; $0; $1)
	C_COLLECTION(Fnd_Out_SpareWidthTarget; $2)
	
	C_LONGINT(Fnd_Out_ListWindowRegister; $0; $1)
	C_BOOLEAN(Fnd_Out_ListWindowRegister; $2)
	
	C_BOOLEAN(Fnd_Out_PaletteShouldHide; $0)
	C_LONGINT(Fnd_Out_PaletteShouldHide; $1; $2)
	
	C_LONGINT(Fnd_Out_PrefFile; $1)
	C_OBJECT(Fnd_Out_PrefFile; $0)
	C_LONGINT(Fnd_Out_PrefRead; $1)
	C_OBJECT(Fnd_Out_PrefRead; $0)
	C_LONGINT(Fnd_Out_PrefWrite; $1)
	C_OBJECT(Fnd_Out_PrefWrite; $2)
	
	C_OBJECT(Fnd_Out_ApplyColumnOverrides; $1)
	C_OBJECT(Fnd_Out_StyleColumn; $1)
	C_TEXT(Fnd_Out_StyleColumn; $2)
	C_TEXT(Fnd_Out_ViewOptionsColumnPanel; $1)
	C_TEXT(Fnd_Out_ViewOptionsSections; $1; $2)
	C_BOOLEAN(Fnd_Out_ViewOptionsShow; $0; $2)
	C_TEXT(Fnd_Out_ViewOptionsShow; $1)
	
	// FND-79
	C_TEXT(Fnd_Out_RowRuleAdd; $1)
	C_LONGINT(Fnd_Out_RowRuleAdd; $2)
	C_OBJECT(Fnd_Out_RowRuleAdd; $0)
	C_TEXT(Fnd_Out_RowRulePanel; $1)
	
	C_BOOLEAN(Fnd_Out_FormulaAction; $1)
	C_TEXT(Fnd_Out_FormulaAction; $2; $3)
	C_TEXT(Fnd_Out_FormulaAction; $0)
	C_TEXT(Fnd_Out_FormulaToOrda; $1)
	C_LONGINT(Fnd_Out_FormulaToOrda; $2)
	C_OBJECT(Fnd_Out_FormulaToOrda; $0)
	
	C_TEXT(Fnd_Out_OfferField; $1)
	
	C_TEXT(Fnd_Out_OfferFormula; $1; $2)
	C_LONGINT(Fnd_Out_OfferFormula; $3)
	
	C_TEXT(Fnd_Out_AddLayout; $1)
	C_COLLECTION(Fnd_Out_AddLayout; $2)
	C_LONGINT(Fnd_Out_AddLayout; $3; $4)
	
	C_COLLECTION(Fnd_Out_ApplyOfferRules; $0; $1; $3)
	C_OBJECT(Fnd_Out_ApplyOfferRules; $2)
	
	C_COLLECTION(Fnd_Out_LayoutList; $0)
	
	C_TEXT(Fnd_Out_LayoutApply; $1)
	C_BOOLEAN(Fnd_Out_LayoutApply; $0)
	
	C_BOOLEAN(Fnd_Out_LayoutReset; $0)
	
	C_TEXT(Fnd_Out_LayoutSaveAs; $1)
	C_OBJECT(Fnd_Out_LayoutSaveAs; $0)
	
	C_TEXT(Fnd_Out_LayoutRename; $1; $2)
	C_OBJECT(Fnd_Out_LayoutRename; $0)
	
	C_TEXT(Fnd_Out_LayoutDelete; $1)
	C_OBJECT(Fnd_Out_LayoutDelete; $0)
	
	C_TEXT(Fnd_Out_LayoutSaveBuiltIn; $1)
	C_OBJECT(Fnd_Out_LayoutSaveBuiltIn; $0)
	
	C_TEXT(Fnd_Out_LayoutDeleteBuiltIn; $1)
	C_OBJECT(Fnd_Out_LayoutDeleteBuiltIn; $0)
	
	C_TEXT(Fnd_Out_OpenLayoutChoice; $0)
	C_OBJECT(Fnd_Out_OpenLayoutChoice; $1; $2; $3)
	
	C_TEXT(Fnd_Out_PopupParens; $0; $1)
	
	C_COLLECTION(Fnd_Out_LayoutPopupValues; $0; $1)
	C_TEXT(Fnd_Out_LayoutPopupValues; $2)
	C_BOOLEAN(Fnd_Out_LayoutPopupValues; $3; $4; $5)  // FND-74: $5 publishAllowed
	
	C_LONGINT(Fnd_Out_LayoutMenuShow; $0; $2; $3)  // FND-74
	C_COLLECTION(Fnd_Out_LayoutMenuShow; $1)
	
	C_TEXT(Fnd_Out_SharedPrefName; $0)
	C_LONGINT(Fnd_Out_SharedPrefName; $1)  // FND-80
	C_BOOLEAN(Fnd_Out_PublishAllowed; $0)
	C_OBJECT(Fnd_Out_SharedLayoutsRead; $0)
	C_LONGINT(Fnd_Out_SharedLayoutsRead; $1)  // FND-80
	C_TEXT(Fnd_Out_LayoutPublish; $1)
	C_OBJECT(Fnd_Out_LayoutPublish; $0)
	C_TEXT(Fnd_Out_LayoutSharedDefault; $1)
	C_OBJECT(Fnd_Out_LayoutSharedDefault; $0)
	
	C_OBJECT(Fnd_Out_ManageLayouts; $0)  // FND-80
	C_COLLECTION(Fnd_Out_ManageGather; $0)
	C_BOOLEAN(Fnd_Out_PalettePrompt; $1)
	C_BOOLEAN(Fnd_Out_ManageDelete; $0)
	C_COLLECTION(Fnd_Out_ManageDelete; $1)
	C_OBJECT(Fnd_Out_ManageDelete; $2)
	
	//MARK: Fnd_Pref
	C_LONGINT(Fnd_Pref_EditorRows; $1)
	C_COLLECTION(Fnd_Pref_EditorRows; $0)
	
	
	C_TEXT(Fnd_Pref_TypeName; $0)
	C_LONGINT(Fnd_Pref_TypeName; $1)
	
	C_TEXT(Fnd_Pref_EditorIsNumber; $1)
	C_BOOLEAN(Fnd_Pref_EditorIsNumber; $0)
	
	C_TEXT(Fnd_Pref_EditorWindow; $1)
	
	C_TEXT(Fnd_Pref_Alert; $1)
	
	C_TEXT(Fnd_Pref_Display; $1)
	
	C_TEXT(Fnd_Pref_GetBoolean; $1)
	C_BOOLEAN(Fnd_Pref_GetBoolean; $0; $2)
	C_VARIANT(Fnd_Pref_GetBoolean; $3)
	
	C_TEXT(Fnd_Pref_GetLongInt; $1)
	C_LONGINT(Fnd_Pref_GetLongInt; $0; $2)
	C_VARIANT(Fnd_Pref_GetLongInt; $3)
	
	C_LONGINT(Fnd_Pref_GetProcessWindowRef; $0; $1)
	
	C_REAL(Fnd_Pref_GetReal; $0; $2)
	C_TEXT(Fnd_Pref_GetReal; $1)
	C_VARIANT(Fnd_Pref_GetReal; $3)
	
	C_BOOLEAN(Fnd_Pref_GetSharedValue; $0)
	C_TEXT(Fnd_Pref_GetSharedValue; $1)
	C_POINTER(Fnd_Pref_GetSharedValue; $2)
	C_TEXT(Fnd_Pref_GetSharedValue; $3)
	
	C_TEXT(Fnd_Pref_GetText; $0; $1; $2)
	C_VARIANT(Fnd_Pref_GetText; $3)
	
	C_TEXT(Fnd_Pref_GetWindow; $1)
	C_POINTER(Fnd_Pref_GetWindow; $2; $3; $4; $5)
	
	C_TEXT(Fnd_Pref_Info; $0; $1)
	
	C_TEXT(Fnd_Pref_Iso2Utf8; $0; $1)
	
	C_TEXT(Fnd_Pref_LegacyPath; $0)
	
	C_TEXT(Fnd_Pref_Path; $0)
	
	C_BOOLEAN(Fnd_Pref_Remove; $0)
	C_TEXT(Fnd_Pref_Remove; $1)
	C_VARIANT(Fnd_Pref_Remove; $2)
	
	C_TEXT(Fnd_Pref_SaveServerPreference; $1; $2; $4)
	C_LONGINT(Fnd_Pref_SaveServerPreference; $3; $5)
	
	C_TEXT(Fnd_Pref_SetBoolean; $1)
	C_BOOLEAN(Fnd_Pref_SetBoolean; $2)
	C_VARIANT(Fnd_Pref_SetBoolean; $3)
	
	C_TEXT(Fnd_Pref_SetLongInt; $1)
	C_LONGINT(Fnd_Pref_SetLongInt; $2)
	C_VARIANT(Fnd_Pref_SetLongInt; $3)
	
	C_TEXT(Fnd_Pref_SetReal; $1)
	C_REAL(Fnd_Pref_SetReal; $2)
	C_VARIANT(Fnd_Pref_SetReal; $3)
	
	C_TEXT(Fnd_Pref_SetText; $1; $2)
	C_VARIANT(Fnd_Pref_SetText; $3)
	
	C_TEXT(Fnd_Pref_SetValue; $1; $3)
	C_LONGINT(Fnd_Pref_SetValue; $2)
	C_VARIANT(Fnd_Pref_SetValue; $4)
	
	C_TEXT(Fnd_Pref_SetWindow; $1)
	C_LONGINT(Fnd_Pref_SetWindow; $2; $3; $4; $5)
	
	C_TEXT(Fnd_Pref_UserName; $0; $1)
	
	C_TEXT(Fnd_Pref_Utf8ToText; $0; $1)
	
	C_TEXT(Fnd_Pref_XmlDecode; $0; $1)
	
	C_TEXT(Fnd_Pref_XmlEncode; $0; $1)
	
	C_TEXT(Fnd_Pref_XmlParse; $1)
	C_OBJECT(Fnd_Pref_XmlParse; $2)
	
	C_TEXT(Fnd_Pref_GetObject; $1)
	C_OBJECT(Fnd_Pref_GetObject; $0; $2)
	C_VARIANT(Fnd_Pref_GetObject; $3)
	
	C_TEXT(Fnd_Pref_SetObject; $1)
	C_OBJECT(Fnd_Pref_SetObject; $2)
	C_VARIANT(Fnd_Pref_SetObject; $3)
	
	//MARK: Fnd_Prnt
	C_TEXT(Fnd_Prnt_Alert; $1)
	
	C_TEXT(Fnd_Prnt_Info; $0; $1)
	
	//MARK: Fnd_Pswd
	C_POINTER(Fnd_Pswd_BulletEntry; $1; $2)
	
	C_COLLECTION(Fnd_Pswd_ClassCharacters; $0)
	C_OBJECT(Fnd_Pswd_ClassCharacters; $1)
	
	C_TEXT(Fnd_Pswd_CustomCharacters; $0; $1)
	
	C_TEXT(Fnd_Pswd_ExcludeCharacters; $0; $1)
	
	C_TEXT(Fnd_Pswd_GetValidCharacters; $0)
	C_VARIANT(Fnd_Pswd_GetValidCharacters; $1)
	
	C_TEXT(Fnd_Pswd_GeneratePassword; $0)
	C_VARIANT(Fnd_Pswd_GeneratePassword; $1)
	
	C_TEXT(Fnd_Pswd_GeneratorDialog; $0)
	
	C_TEXT(Fnd_Pswd_Pronounceable; $0)
	C_OBJECT(Fnd_Pswd_Pronounceable; $1)
	
	C_LONGINT(Fnd_Pswd_RandomBelow; $0; $1)
	
	C_OBJECT(Fnd_Pswd_Settings; $0)
	C_VARIANT(Fnd_Pswd_Settings; $1)
	
	C_OBJECT(Fnd_Pswd_Strength; $0)
	C_TEXT(Fnd_Pswd_Strength; $1)
	C_VARIANT(Fnd_Pswd_Strength; $2)
	
	C_TEXT(Fnd_Pswd_Info; $0; $1)
	
	C_LONGINT(Fnd_Pswd_MaxLength; $0; $1; $2)
	
	C_LONGINT(Fnd_Pswd_MinLength; $0; $1; $2)
	
	C_BOOLEAN(Fnd_Pswd_UseLowercase; $0; $1)
	
	C_BOOLEAN(Fnd_Pswd_UseNumbers; $0; $1)
	
	C_BOOLEAN(Fnd_Pswd_UseSymbols; $0; $1)
	
	C_BOOLEAN(Fnd_Pswd_UseUppercase; $0; $1)
	
	//MARK: Fnd_Rec
	C_LONGINT(Fnd_Rec_AddItem; $1; $5)
	C_TEXT(Fnd_Rec_AddItem; $2; $3)
	C_POINTER(Fnd_Rec_AddItem; $4)
	
	C_POINTER(Fnd_Rec_AddTable; $1)
	C_LONGINT(Fnd_Rec_AddTable; $2)
	
	C_OBJECT(Fnd_Rec_AddToEntitySelection; $1)
	
	C_LONGINT(Fnd_Rec_AddToSelection; $1)
	
	C_LONGINT(Fnd_Rec_BestPopupSize; $0)
	C_POINTER(Fnd_Rec_BestPopupSize; $1)
	C_TEXT(Fnd_Rec_BestPopupSize; $2)
	
	C_LONGINT(Fnd_Rec_GetExtraWidth; $0)
	
	C_TEXT(Fnd_Rec_Info; $0; $1)
	
	C_POINTER(Fnd_Rec_NewRecord; $1)
	
	C_POINTER(Fnd_Rec_ShowAll; $1)
	
	C_POINTER(Fnd_Rec_SizeArrayObject; $1)
	C_LONGINT(Fnd_Rec_SizeArrayObject; $0; $2)
	C_TEXT(Fnd_Rec_SizeArrayObject; $3)
	
	//MARK: Fnd_Reg
	C_TEXT(Fnd_Reg_Alert; $1)
	
	C_TEXT(Fnd_Reg_BuyNowURL; $0; $1; $2)
	
	C_OBJECT(Fnd_Reg_CreateTable; $0)
	
	C_LONGINT(Fnd_Reg_DemoDays; $0; $2)
	C_TEXT(Fnd_Reg_DemoDays; $1)
	
	C_TEXT(Fnd_Reg_DemoDialog; $1)
	
	C_TEXT(Fnd_Reg_DemoMessage; $0; $1; $2)
	
	C_OBJECT(Fnd_Reg_FeatureEntry; $0)
	C_TEXT(Fnd_Reg_FeatureEntry; $1)
	
	C_TEXT(Fnd_Reg_FeatureName; $0; $1; $2)
	
	C_TEXT(Fnd_Reg_Format; $0; $1; $2)
	
	C_TEXT(Fnd_Reg_GetUnlockCode; $0; $1)
	
	C_LONGINT(Fnd_Reg_GetDemoDaysRemaining; $0)
	C_TEXT(Fnd_Reg_GetDemoDaysRemaining; $1)
	
	C_DATE(Fnd_Reg_GetExpirationDate; $0)
	C_TEXT(Fnd_Reg_GetExpirationDate; $1)
	
	C_TEXT(Fnd_Reg_GetLicenseInfo; $0; $1)
	
	C_TEXT(Fnd_Reg_GetUserName; $0; $1)
	
	C_TEXT(Fnd_Reg_Info; $0; $1)
	
	C_BOOLEAN(Fnd_Reg_IsActive; $0)
	
	C_TEXT(Fnd_Reg_LoadRegistrationRecord; $1)
	
	C_TEXT(Fnd_Reg_Register; $1; $2; $3)
	
	C_TEXT(Fnd_Reg_RegistrationDialog; $1)
	
	C_LONGINT(Fnd_Reg_RegistrationState; $0)
	C_TEXT(Fnd_Reg_RegistrationState; $1)
	
	C_TEXT(Fnd_Reg_Reset; $1)
	
	C_TEXT(Fnd_Reg_ResolveDuplicates; $1)
	
	C_TEXT(Fnd_Reg_SaveRecord; $1)
	
	C_TEXT(Fnd_Reg_SaveRegistrationInfo; $1; $2; $3; $4)
	
	C_POINTER(Fnd_Reg_SetHostVars; $1; $2; $3; $4; $5; $6; $7)
	
	C_TEXT(Fnd_Reg_SetSecretKey; $1)
	
	C_TEXT(Fnd_Reg_StartDemoPeriod; $1)
	
	C_BOOLEAN(Fnd_Reg_TableExists; $0)
	
	C_BOOLEAN(Fnd_Reg_ValidateUnlockCode; $0)
	C_TEXT(Fnd_Reg_ValidateUnlockCode; $1; $2; $3; $4; $5; $6)
	
	//MARK: Fnd_RegG
	C_TEXT(Fnd_RegG_GenerateUnlockCode; $0; $1; $2; $3; $4; $5)
	
	C_TEXT(Fnd_RegG_Format; $0; $1; $2)
	
	C_TEXT(Fnd_RegG_Info; $0; $1)
	
	//MARK: Fnd_Reltd
	C_TEXT(Fnd_Reltd_Info; $0; $1)
	
	C_TEXT(Fnd_Reltd_SetName; $0)
	C_POINTER(Fnd_Reltd_SetName; $1)
	
	C_POINTER(Fnd_Reltd_ShowSet; $1)
	C_TEXT(Fnd_Reltd_ShowSet; $2)
	
	C_POINTER(Fnd_Reltd_GetOneKeys; $1)
	C_POINTER(Fnd_Reltd_GetOneKeys; $2)
	
	C_TEXT(Fnd_Reltd_Pointers; $1)
	C_LONGINT(Fnd_Reltd_Pointers; $0; $2)
	C_POINTER(Fnd_Reltd_Pointers; $3)
	
	C_POINTER(Fnd_Reltd_GetManyKeys; $1)
	C_POINTER(Fnd_Reltd_GetManyKeys; $2)
	
	C_LONGINT(Fnd_Reltd_GetOneKeys; $0)
	
	C_LONGINT(Fnd_Reltd_GetManyKeys; $0)
	
	//MARK: Fnd_Shell
	C_LONGINT(Fnd_Shell_ProcessName; $1)
	C_TEXT(Fnd_Shell_ProcessName; $0)
	
	C_BOOLEAN(Fnd_Shell_IsPreemptive; $0)
	
	C_TEXT(Fnd_Shell_CommandWrapper; $1)
	C_VARIANT(Fnd_Shell_CommandWrapper; $2)
	C_VARIANT(Fnd_Shell_CommandWrapper; $3)
	C_VARIANT(Fnd_Shell_CommandWrapper; $4)
	C_VARIANT(Fnd_Shell_CommandWrapper; $0)
	
	C_TEXT(Fnd_Shell_ExcludeFromQuit; $1)
	
	C_TEXT(Fnd_Shell_Info; $0; $1)
	
	C_BOOLEAN(Fnd_Shell_IsRunning; $0)
	
	C_LONGINT(Fnd_Shell_MenuBar; $1)
	
	C_POINTER(Fnd_Shell_OpenTableAdd; ${1})
	
	C_BOOLEAN(Fnd_Shell_QuitAllProcesses; $0)
	
	C_POINTER(Fnd_Shell_SelectTable; $0)
	
	C_TEXT(Fnd_Shell_ShutdownLog; $1)
	C_BOOLEAN(Fnd_Shell_ShutdownLog; $2)
	
	C_BOOLEAN(Fnd_Shell_ShutdownLogEnable; $0; $1)
	
	C_TEXT(Fnd_Shell_Storage; $0)
	
	C_TEXT(Fnd_Shell_WriteComments; $1)
	C_LONGINT(Fnd_Shell_WriteComments; $2)
	
	C_LONGINT(Fnd_Shell_DoesMethodExist; $0)
	C_TEXT(Fnd_Shell_DoesMethodExist; $1)
	C_TEXT(Fnd_Shell_FindMethod; $1)
	
	C_OBJECT(Fnd_Shell_GetFndObject; $0)
	
	C_TEXT(Fnd_FCS_DeveloperTools; $1)
	
	//MARK: Fnd_Slct
	C_TEXT(Fnd_Slct_Info; $0; $1)
	
	C_TEXT(Fnd_Slct_Icon; $0; $1)
	
	C_TEXT(Fnd_Slct_SetFormText; $1; $2)
	
	C_TEXT(Fnd_Slct_FormText; $0; $1; $2)
	
	C_VARIANT(Fnd_Slct_Table; $1)
	C_POINTER(Fnd_Slct_Table; $0)
	
	C_VARIANT(Fnd_Slct_AddField; $1)
	C_LONGINT(Fnd_Slct_AddField; $2; $4)
	C_TEXT(Fnd_Slct_AddField; $3; $5)
	
	C_LONGINT(Fnd_Slct_Sort; ${1})
	
	C_VARIANT(Fnd_Slct_AddSearchField; $1)
	C_TEXT(Fnd_Slct_AddSearchField; $2; $3)
	
	C_TEXT(Fnd_Slct_SearchHint; $1; $2)
	
	C_VARIANT(Fnd_Slct_ResolveField; $1)
	C_TEXT(Fnd_Slct_ResolveField; $2)
	C_OBJECT(Fnd_Slct_ResolveField; $0)
	
	C_BOOLEAN(Fnd_Slct_Reset; $1)
	
	C_COLLECTION(Fnd_Slct_SortBy; $1)
	C_TEXT(Fnd_Slct_SortBy; $0)
	
	C_BOOLEAN(Fnd_Slct_HideControls; $0; $1)
	
	C_OBJECT(Fnd_Slct_WindowGeometry; $0; $1)
	
	C_LONGINT(Fnd_Slct_WindowSize; $1; $2; $3; $4; $5)
	C_OBJECT(Fnd_Slct_WindowSize; $0)
	
	C_OBJECT(Fnd_Slct_WidthToKeep; $0; $1)
	C_LONGINT(Fnd_Slct_WidthToKeep; $2; $3; $4)
	C_BOOLEAN(Fnd_Slct_WidthToKeep; $5; $6)
	
	C_POINTER(Fnd_Slct_SetFields; $1)
	C_VARIANT(Fnd_Slct_SetFields; ${2})
	
	C_POINTER(Fnd_Slct_Fields; $1)
	C_COLLECTION(Fnd_Slct_Fields; $0)
	
	C_POINTER(Fnd_Slct_Source; $1)
	C_TEXT(Fnd_Slct_Source; $2)
	C_BOOLEAN(Fnd_Slct_Source; $3)
	C_OBJECT(Fnd_Slct_Source; $0)
	
	C_POINTER(Fnd_Slct_RecordNumber; $1)
	C_OBJECT(Fnd_Slct_RecordNumber; $2)
	C_LONGINT(Fnd_Slct_RecordNumber; $0)
	
	C_POINTER(Fnd_Slct_Record; $1)
	C_TEXT(Fnd_Slct_Record; $2)
	C_BOOLEAN(Fnd_Slct_Record; $3; $4)
	C_LONGINT(Fnd_Slct_Record; $0)
	
	C_OBJECT(Fnd_Slct_Dialog; $1)
	
	C_TEXT(Fnd_Slct_LoadIcon; $1)
	C_PICTURE(Fnd_Slct_LoadIcon; $0)
	
	C_TEXT(Fnd_Slct_TypeAhead; $1)
	C_TEXT(Fnd_Slct_SearchRun; $1)
	C_LONGINT(Fnd_Slct_FitColumns; $1)
	C_OBJECT(Fnd_Slct_FitColumnsStep; $1)
	
	C_TEXT(Fnd_Slct_ReadLayout; $1)
	
	//MARK: Fnd_Sort
	C_POINTER(Fnd_Sort_AddField; $1)
	C_LONGINT(Fnd_Sort_AddField; $2)
	
	C_LONGINT(Fnd_Sort_AddItem; $1; $5)
	C_TEXT(Fnd_Sort_AddItem; $2; $3)
	C_POINTER(Fnd_Sort_AddItem; $4)
	
	C_LONGINT(Fnd_Sort_AddSeparator; $1)
	
	C_POINTER(Fnd_Sort_AddTable; $1)
	C_LONGINT(Fnd_Sort_AddTable; $2)
	
	C_LONGINT(Fnd_Sort_Direction; $0; $1)
	
	C_POINTER(Fnd_Sort_Display; $1)
	
	C_TEXT(Fnd_Sort_Info; $0; $1)
	
	C_TEXT(Fnd_Sort_PrefsGet; $0; $1)
	
	C_TEXT(Fnd_Sort_PrefsPut; $1; $2)
	
	C_POINTER(Fnd_Sort_SelectedField; $0; $1)
	
	//MARK: Fnd_SqNo
	C_LONGINT(Fnd_SqNo_EditGroup; $1)
	
	C_TEXT(Fnd_SqNo_Enable; $1)
	C_LONGINT(Fnd_SqNo_Enable; $2)
	
	C_POINTER(Fnd_SqNo_Fix; $1)
	
	C_LONGINT(Fnd_SqNo_Get; $0)
	C_TEXT(Fnd_SqNo_Get; $1)
	
	C_LONGINT(Fnd_SqNo_Get2; $0)
	C_TEXT(Fnd_SqNo_Get2; $1)
	
	C_TEXT(Fnd_SqNo_GetMany; $1)
	C_LONGINT(Fnd_SqNo_GetMany; $2)
	C_POINTER(Fnd_SqNo_GetMany; $3)
	
	C_TEXT(Fnd_SqNo_GetMany2; $1)
	C_POINTER(Fnd_SqNo_GetMany2; $2)
	
	C_TEXT(Fnd_SqNo_Info; $0; $1)
	
	C_POINTER(Fnd_SqNo_IDFieldPtr; $0; $1)
	
	C_BOOLEAN(Fnd_SqNo_IsInDesignGroup; $0)
	
	C_TEXT(Fnd_SqNo_LoadGroupRecord; $1)
	C_TEXT(Fnd_SqNo_LoadIDField; $1)
	
	C_TEXT(Fnd_SqNo_Put; $1)
	C_LONGINT(Fnd_SqNo_Put; $2)
	
	C_TEXT(Fnd_SqNo_Put2; $1)
	C_LONGINT(Fnd_SqNo_Put2; $2)
	
	C_TEXT(Fnd_SqNo_Set; $1)
	C_LONGINT(Fnd_SqNo_Set; $2)
	
	C_POINTER(Fnd_SqNo_SetRecordID; $1)
	
	C_TEXT(Fnd_SqNo_TableName; $0)
	C_POINTER(Fnd_SqNo_TableName; $1)
	
	C_TEXT(Fnd_SqNo_TableSeqNoName; $0)
	C_POINTER(Fnd_SqNo_TableSeqNoName; $1)
	
	//MARK: Fnd_Tbl
	C_TEXT(Fnd_Tbl_Info; $1; $0)
	
	C_POINTER(Fnd_Tbl_UserCanAccess; $1)
	C_BOOLEAN(Fnd_Tbl_UserCanAccess; $0)
	
	//MARK: Fnd_Text
	C_TEXT(Fnd_Text_Base64ToText; $0; $1)
	
	C_POINTER(Fnd_Text_CapitalizeExclude; $1)
	
	C_TEXT(Fnd_Text_Capitalize; $0; $1)
	C_LONGINT(Fnd_Text_Capitalize; $2)
	
	C_POINTER(Fnd_Text_DecodeBase64Blob; $1)
	
	C_POINTER(Fnd_Text_EncodeBase64Blob; $1)
	C_BOOLEAN(Fnd_Text_EncodeBase64Blob; $2)
	C_TEXT(Fnd_Text_EncodeBase64Blob; $3)
	
	C_TEXT(Fnd_Text_FormatNumber; $0; $1; $2)
	
	C_TEXT(Fnd_Text_Info; $0; $1)
	
	C_TEXT(Fnd_Text_MD5Encoding; $0; $1)
	
	C_TEXT(Fnd_Text_TextToBase64; $0; $1)
	
	C_TEXT(Fnd_Text_TextToMD5; $0; $1; $2)
	
	C_TEXT(Fnd_Text_PadSpaces; $0; $1)
	C_LONGINT(Fnd_Text_PadSpaces; $2)
	
	C_TEXT(Fnd_Text_StripSpaces; $0; $1; $3)
	C_LONGINT(Fnd_Text_StripSpaces; $2)
	C_TEXT(Fnd_Text_Trim; $0; $1)
	
	C_TEXT(Fnd_Text_Wrap; $0; $1)
	C_LONGINT(Fnd_Text_Wrap; $2)
	
	C_TEXT(Fnd_Text_EqualStrings; $1; $2)
	C_BOOLEAN(Fnd_Text_EqualStrings; $0)
	
	//MARK: Fnd_Tlbr2
	C_TEXT(Fnd_Tlbr_Button_Add; $1; $2; $3; $4; $5; $6)
	
	C_LONGINT(Fnd_Tlbr_Button_Count; $0)
	
	C_TEXT(Fnd_Tlbr_Button_Enabled; $1)
	C_BOOLEAN(Fnd_Tlbr_Button_Enabled; $2)
	
	C_TEXT(Fnd_Tlbr_Button_Icon; $0; $1; $2; $3)
	
	C_TEXT(Fnd_Tlbr_Button_Insert; $1; $2; $3; $4; $5; $6; $7)
	
	C_TEXT(Fnd_Tlbr_Button_Label; $0; $1; $2)
	
	C_TEXT(Fnd_Tlbr_Button_Menu; $1)
	C_POINTER(Fnd_Tlbr_Button_Menu; $2)
	
	C_TEXT(Fnd_Tlbr_Button_Method; $0; $1; $2)
	
	C_TEXT(Fnd_Tlbr_Button_Name; $0)
	C_LONGINT(Fnd_Tlbr_Button_Name; $1)
	
	C_POINTER(Fnd_Tlbr_Button_OnClicked; $1)
	C_TEXT(Fnd_Tlbr_Button_OnClicked; $2)  // Modified by: Walt Nelson (3/1/10)
	
	C_TEXT(Fnd_Tlbr_Button_OnShortcut; $1)
	
	C_TEXT(Fnd_Tlbr_Button_Position; $1)
	C_POINTER(Fnd_Tlbr_Button_Position; $2; $3; $4; $5)
	
	C_TEXT(Fnd_Tlbr_Button_Remove; $1)
	
	C_TEXT(Fnd_Tlbr_Button_Shortcut; $1; $2)
	
	C_TEXT(Fnd_Tlbr_CurrentButton; $0; $1)
	
	C_PICTURE(Fnd_Tlbr_Divider_GetPicture; $0)
	C_TEXT(Fnd_Tlbr_Divider_GetPicture; $1)
	
	C_TEXT(Fnd_Tlbr_Info; $0; $1)
	
	C_TEXT(Fnd_Tlbr_StatusMessage; $0; $1)
	
	C_TEXT(Fnd_Tlbr_Appearance; $0; $1; $2)
	C_TEXT(Fnd_Tlbr_UserAppearance; $0; $1; $2)
	
	C_TEXT(Fnd_Tlbr_ModernIcon; $0)
	C_LONGINT(Fnd_Tlbr_ModernIcon; $1)
	
	C_TEXT(Fnd_Tlbr_IconStem; $0; $1)
	
	C_LONGINT(Fnd_Tlbr_IconConvert; $0)
	C_OBJECT(Fnd_Tlbr_IconConvert; $1; $3; $4)
	C_TEXT(Fnd_Tlbr_IconConvert; $2)
	
	C_OBJECT(Fnd_Tlbr_IconSource; $0; $1)
	C_LONGINT(Fnd_Tlbr_IconSource; $2)
	C_BOOLEAN(Fnd_Tlbr_IconSource; $3)
	C_TEXT(Fnd_Tlbr_IconBase64; $0; $1)
	C_PICTURE(Fnd_Tlbr_IconStrip; $0)
	C_TEXT(Fnd_Tlbr_IconStrip; $1; $4; $5)
	C_LONGINT(Fnd_Tlbr_IconStrip; $2)
	C_BOOLEAN(Fnd_Tlbr_IconStrip; $3)
	
	C_LONGINT(Fnd_Tlbr_Object_Draw; $1; $3; $4; $5; $6)
	C_TEXT(Fnd_Tlbr_Object_Draw; $2)
	
	C_TEXT(Fnd_Tlbr_Object_GetNumber; $1)
	C_LONGINT(Fnd_Tlbr_Object_GetNumber; $0)
	
	C_TEXT(Fnd_Tlbr_Platform; $0; $1)
	
	C_POINTER(Fnd_Tlbr_SetHostVars; $1; $2; $3)
	
	C_TEXT(Fnd_Tlbr_ShortcutKeyName_Get; $1)
	C_TEXT(Fnd_Tlbr_ShortcutKeyName_Get; $0)
	
	C_TEXT(Fnd_Tlbr_Style; $0; $1)
	
	//MARK: Fnd_VS
	C_LONGINT(Fnd_VS_NbrValidFields; $0)
	C_LONGINT(Fnd_VS_NbrValidFields; $1)
	
	C_POINTER(Fnd_VS_AddTable; $1)
	
	C_TEXT(Fnd_VS_FieldName; $0)
	C_POINTER(Fnd_VS_FieldName; $1)
	
	C_POINTER(Fnd_VS_GetFields; $1; $2; $3)
	
	C_POINTER(Fnd_VS_GetTables; $1; $2)
	
	C_TEXT(Fnd_VS_Info; $0; $1)
	
	C_TEXT(Fnd_VS_ReplaceString; $1; $2)
	
	C_POINTER(Fnd_VS_SetFieldTitle; $1)
	C_TEXT(Fnd_VS_SetFieldTitle; $2)
	
	C_POINTER(Fnd_VS_SetFieldTitles; $1; $2; $3)
	
	C_POINTER(Fnd_VS_SetTableTitle; $1)
	C_TEXT(Fnd_VS_SetTableTitle; $2)
	C_POINTER(Fnd_VS_SetTableTitles; $1; $2)
	
	C_POINTER(Fnd_VS_ShowTable; $1)
	
	C_TEXT(Fnd_VS_TableName; $0)
	C_POINTER(Fnd_VS_TableName; $1)
	
	C_BOOLEAN(Fnd_VS_WasSubtable; $0)
	C_POINTER(Fnd_VS_WasSubtable; $1)
	
	C_TEXT(Fnd_VS_zProbeHostLists; $1)
	C_OBJECT(Fnd_VS_zProbeHostLists; $0)
	
	C_LONGINT(Fnd_VS_TableEntry; $1)
	C_OBJECT(Fnd_VS_TableEntry; $0)
	
	C_LONGINT(Fnd_VS_ApplyFieldTitles; $1)
	
	C_TEXT(Fnd_VS_ReplaceInName; $0; $1; $2; $3)
	C_BOOLEAN(Fnd_VS_ReplaceInName; $4)
	
	//MARK: Fnd_Wnd
	
	C_LONGINT(Fnd_Wnd_BringToFront; $1)
	
	C_TEXT(Fnd_Wnd_CloseRequest; $1)
	
	C_LONGINT(Fnd_Wnd_CloseWindow; $1)
	
	C_BOOLEAN(Fnd_Wnd_CloseAllWindows; $0; $1)
	C_LONGINT(Fnd_Wnd_CloseAllWindows2; $1)
	
	C_BOOLEAN(Fnd_Wnd_CloseBox; $0; $1)
	
	C_BOOLEAN(Fnd_Wnd_CloseNow; $0)
	
	C_LONGINT(Fnd_Wnd_GetProcessWindowRef; $0; $1)
	
	C_TEXT(Fnd_Wnd_Info; $0; $1)
	
	C_LONGINT(Fnd_Wnd_OpenFormWindow; $0)
	C_VARIANT(Fnd_Wnd_OpenFormWindow; $1; $2)
	
	C_LONGINT(Fnd_Wnd_OpenWindow; $0; $1; $2; $3; $4)
	
	C_LONGINT(Fnd_Wnd_GetNextStackElement; $0)
	
	C_VARIANT(Fnd_Wnd_MoveOnScreen; $1)
	C_POINTER(Fnd_Wnd_MoveOnScreen; $2; $3; $4)
	C_LONGINT(Fnd_Wnd_MoveOnScreen; $5)
	
	C_LONGINT(Fnd_Wnd_Position; $0; $1; $2; $3; $4)
	
	C_LONGINT(Fnd_Wnd_Register; $1)
	C_OBJECT(Fnd_Wnd_Register; $2)
	
	C_TEXT(Fnd_Wnd_SavePosition; $1)
	C_LONGINT(Fnd_Wnd_SavePosition; $2)
	
	C_LONGINT(Fnd_Wnd_Unregister; $1)
	
	C_COLLECTION(Fnd_Wnd_Windows; $0)
	C_OBJECT(Fnd_Wnd_Windows; $1)
	
	C_LONGINT(Fnd_Wnd_SendCloseRequests; $1)
	
	C_TEXT(Fnd_Wnd_Title; $0; $1)
	
	C_LONGINT(Fnd_Wnd_Type; $0; $1)
	
	C_LONGINT(Fnd_Wnd_ToolbarHeight; $0)
	
	C_TEXT(Fnd_Wnd_UseSavedPosition; $1)
	
	
	
End if 



*/
// ==== END COMPILER TYPING BLOCK ====

