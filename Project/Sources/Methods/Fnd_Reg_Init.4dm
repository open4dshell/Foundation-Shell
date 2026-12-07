//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_Init

// Builds Storage.Fnd.Reg (the session state and the feature table), Fnd.Reg (the process state, including the pointers to the host's [Fnd_Reg] table and fields).
//   Call Fnd_Reg_IsActive afterwards to learn whether Fnd_Reg is active for this session.

// Fnd_Reg licenses the host developer's application, not Foundation: it shows the
//   host's demo and registration dialogs and checks the unlock codes the host issues.

// Fnd_Reg needs a [Fnd_Reg] table in the host:
//   ID               Longint, indexed
//   Feature_Code     Alpha 80, indexed
//   Demo_Days        Integer
//   Demo_Start_Date  Date
//   Unlock_Code      Alpha 40
//   User_Name        Alpha 80
//   License_Info     Alpha 80
//   Checksum         Alpha 40

// The first call in a session checks for the table. If it is missing, an
//   interpreted host is asked whether to create it with Fnd_Reg_CreateTable; a
//   compiled host is not asked. Without the table Fnd_Reg is inactive for the
//   session: one bug report says so, and the other Fnd_Reg methods return
//   without doing anything. A table created this way is used after a restart.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 25, 2003
// Modified by Wayne Stewart, 2018-04-16 - Remove Fnd_Gen_ComponentCheck
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

If (Not(Bool(Storage.Fnd.Reg.Initialized)))  // So we only do this once per session.
	Fnd_Gen_RunLoader("Reg")
End if 

// Completed separately, so an object made by an older Fnd_Reg_Init in the same session (a reload in development) is not trusted.
If (Storage.Fnd.Reg.features=Null)
	Use (Storage.Fnd.Reg)
		If (Storage.Fnd.Reg.defaultFeatureCode=Null)
			Storage.Fnd.Reg.defaultFeatureCode:="APPL"
			Storage.Fnd.Reg.unlockCodeFormat:="####-####-####"
			Storage.Fnd.Reg.defaultDemoDays:=30
			Storage.Fnd.Reg.secretKey:=""
		End if 
		Storage.Fnd.Reg.features:=New shared object
	End use 
End if 

If (Fnd.Reg=Null)  // So we only do this once per process.
	Compiler_Fnd_Reg
	Fnd.Reg:=New object(\
		"dialogFeatureCode"; String(Storage.Fnd.Reg.defaultFeatureCode); \
		"doneWithDemoDialog"; False; \
		"buyNowURL"; ""; \
		"finishTime"; 0)
	If (Fnd_Reg_IsActive)  // Fnd_Gen_VerifyStructureItem aborts without the table, so only when it is known to exist
		Fnd.Reg.Table_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_Reg"; "[Fnd_Reg]")
		Fnd.Reg.IDFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_Reg"; "[Fnd_Reg]ID"; Is longint)
		Fnd.Reg.FeatureCodeFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_Reg"; "[Fnd_Reg]Feature_Code"; Is alpha field; True)
		Fnd.Reg.DemoDaysFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_Reg"; "[Fnd_Reg]Demo_Days"; Is integer)
		Fnd.Reg.DemoStartDateFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_Reg"; "[Fnd_Reg]Demo_Start_Date"; Is date)
		Fnd.Reg.UnlockCodeFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_Reg"; "[Fnd_Reg]Unlock_Code"; Is alpha field)
		Fnd.Reg.UserNameFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_Reg"; "[Fnd_Reg]User_Name"; Is alpha field)
		Fnd.Reg.LicenseInfoFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_Reg"; "[Fnd_Reg]License_Info"; Is alpha field)
		Fnd.Reg.ChecksumFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_Reg"; "[Fnd_Reg]Checksum"; Is alpha field)
	End if 
End if 
