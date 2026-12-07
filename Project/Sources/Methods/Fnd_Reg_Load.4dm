//%attributes = {"invisible":true}
// ----------------------------------------------------
// Project Method: Fnd_Reg_Load

// Makes Storage.Fnd.Reg: the strings, whether the host has a [Fnd_Reg] table (offering to
//   create it in an interpreted host), and the feature table. Not thread-safe, so this
//   runs through Fnd_Gen_RunLoader, once per session.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-08
// ----------------------------------------------------

var $exists_b; $firstTime_b : Boolean
var $report_t; $dbName_t; $key_t : Text
var $result_o : Object
var $giveUpTime_i : Integer

Fnd_Init  // May be running in its own process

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
