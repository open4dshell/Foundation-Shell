//%attributes = {"invisible":true,"folder":"Fnd_Reg","lang":"en"}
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
// ----------------------------------------------------

var $exists_b; $firstTime_b : Boolean
var $report_t; $dbName_t; $key_t : Text
var $result_o : Object
var $giveUpTime_i : Integer

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.Reg=Null) || (Not(Bool(Storage.Fnd.Reg.Initialized))))  // So we only do this once per session.
	Use (Storage.Fnd)
		If (Storage.Fnd.Reg=Null)
			Storage.Fnd.Reg:=New shared object(\
				"active"; False; \
				"Initialized"; False; \
				"initializing"; False; \
				"defaultFeatureCode"; "APPL"; \
				"unlockCodeFormat"; "####-####-####"; \
				"defaultDemoDays"; 30; \
				"secretKey"; "")  // active: True once [Fnd_Reg] is known to exist. The code and format must match Fnd_RegG_Init.
		End if 
		Use (Storage.Fnd.Reg)
			$firstTime_b:=Not(Bool(Storage.Fnd.Reg.initializing))  // The first process to arrive does the work; the others wait below (FND-89).
			Storage.Fnd.Reg.initializing:=True
		End use 
	End use 
	
	If (Not($firstTime_b))
		$giveUpTime_i:=Tickcount+(30*60)  // 30 seconds
		While ((Not(Bool(Storage.Fnd.Reg.Initialized))) & (Tickcount<$giveUpTime_i))
			DELAY PROCESS(Current process; 5)
		End while 
		If (Not(Bool(Storage.Fnd.Reg.Initialized)))  // It never finished (it may have aborted): do the setup here.
			Fnd_Gen_BugAlert(Current method name; "Another process did not finish initialising Fnd_Reg within 30 seconds; this one is doing it.")
			$firstTime_b:=True
		End if 
	End if 
	
	If ($firstTime_b)
		Fnd_Reg_Localize
		
		// The table is not installed with the component. Decide once per session whether it is there.
		$exists_b:=Fnd_Reg_TableExists
		$report_t:="This database has no [Fnd_Reg] table, so Fnd_Reg is inactive for this session. Call Fnd_Reg_CreateTable in an interpreted host to create it."
		If ((Not($exists_b)) && (Not(Is compiled mode(*))) && (Not(Fnd_Test_IsRunning)))  // Never a dialog under the test runner
			CONFIRM("This database has no [Fnd_Reg] table, which the Registration component needs. Create it now?")
			If (OK=1)
				$result_o:=Fnd_Reg_CreateTable
				If ($result_o.restartRequired)
					ALERT($result_o.message)
					$report_t:=""  // The user has just been told.
				Else 
					$report_t:=$report_t+" "+$result_o.message
				End if 
			End if 
		End if 
		If ((Not($exists_b)) && ($report_t#""))
			Fnd_Gen_BugAlert2(Current method name; $report_t; New object("seconds"; 0))
		End if 
		
		// The feature table: one entry per feature code, keyed by the code in upper case
		//   (Find in array compared codes without regard to case). Fnd_Reg_FeatureEntry adds the others.
		$dbName_t:=Fnd_Gen_GetDatabaseInfo("DatabaseName")
		$key_t:=Uppercase(String(Storage.Fnd.Reg.defaultFeatureCode))
		Use (Storage.Fnd.Reg)
			Storage.Fnd.Reg.active:=$exists_b
			Storage.Fnd.Reg.features:=New shared object
			Storage.Fnd.Reg.features[$key_t]:=New shared object("code"; String(Storage.Fnd.Reg.defaultFeatureCode); "name"; $dbName_t; "buyNowURL"; ""; "demoMessage"; "")
			Storage.Fnd.Reg.Initialized:=True  // Last, so a waiting process sees a finished setup.
		End use 
		
		Fnd_Wnd_Type(-1)  // We'll check this value in Fnd_Reg_DemoDialog.
	End if 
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
