//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_Init

// Builds Storage.Fnd.Gen (the session state) and the per-process variables used by the Fnd_Gen routines.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 21, 2003
// Modified by Dave Batton on Jan 20, 2004
//   Updated to version 4.0.1.
// Modified by Dave Batton on Jan 24, 2004
//   Updated to version 4.0.2.
//   Doesn't change the timeout value if it already has a value.
// Modified by Dave Batton on May 23, 2004
//   Updated the version number to 4.0.3.
//   Added the <>Fnd_Gen_GetStrSemaphore_t semaphore initialization.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Gen_Info method.
// Modified by Dave Batton on Feb 7, 2006
//   Now mentions the version number of the Foundation Extras component that's required.
//   Changed the line where <>Fnd_Gen_Initialized_b gets set to True.
// Mod by Wayne Stewart, (2021-04-05) - Removed Registration requirement
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $system_i : Integer
var $name_t; $Path_t : Text
var $installed_c : Collection
var $firstTime_b : Boolean
var $item_o : Object

Fnd_Init  // All Init methods need to start with this

// Built first, so every Fnd_Gen routine called below (and any caller of this one) finds it.
If (Fnd.Gen=Null)  // So we only do this once per process.
	Fnd.Gen:=New object
	Fnd.Gen.CurrentFormType_i:=0  // 0 = Fnd_Gen_UnknownForm (don't use constant here)
	Fnd.Gen.ProcessLaunched_b:=False
	Fnd.Gen.CurrentTable_ptr:=Null  // A nil pointer is held as Null on an object.
	Fnd.Gen.Field_ptr:=Null
	Fnd.Gen.Result_i:=0
	Fnd.Gen.Result_t:=""
	Fnd.Gen.Left_i:=0
	Fnd.Gen.Top_i:=0
	Fnd.Gen.Right_i:=0
	Fnd.Gen.Bottom_i:=0
End if 

If (Storage.Fnd.Gen=Null)  // Make certain we only do this once
	Use (Storage.Fnd)
		If (Storage.Fnd.Gen=Null)  // Re-tested inside the lock, in case two processes arrive together.
			Storage.Fnd.Gen:=New shared object(\
				"Initialized"; False; \
				"runningInHost"; False; \
				"quitting"; False; \
				"menuName"; ""; \
				"waitToContinue"; False)
		End if 
	End use 
End if 

// The two lists are added separately, so an object made by an older Fnd_Gen_Init in
//   the same session (a reload in development) is completed rather than trusted.
If ((Storage.Fnd.Gen.installedComponents=Null) || (Storage.Fnd.Gen.unavailableComponents=Null))
	Use (Storage.Fnd.Gen)
		If (Storage.Fnd.Gen.installedComponents=Null)
			Storage.Fnd.Gen.installedComponents:=New shared collection
		End if 
		If (Storage.Fnd.Gen.unavailableComponents=Null)
			Storage.Fnd.Gen.unavailableComponents:=New shared collection
		End if 
	End use 
End if 



If (Not(Bool(Storage.Fnd.Gen.Initialized)))  // So we only do this once per session.
	Use (Storage.Fnd.Gen)
		$firstTime_b:=Not(Bool(Storage.Fnd.Gen.Initialized))  // Re-tested inside the lock, in case two processes arrive together.
		// Set now, before the Fnd_Gen routines below are called, as the old flag was (DB060207).
		Storage.Fnd.Gen.Initialized:=True
		// Foundation opened as a project in its own right is its own host: nothing may be generated into it
		Storage.Fnd.Gen.runningInHost:=(Compare strings(Structure file(*); Structure file; sk char codes)#0)
	End use 
End if 

If ($firstTime_b)
	ARRAY TEXT($components_at; 0)
	COMPONENT LIST($components_at)
	$installed_c:=New collection
	ARRAY TO COLLECTION($installed_c; $components_at)
	
	// Let's just add these upfront
	$installed_c.push("Fnd_Art")
	$installed_c.push("Fnd_Bttn")
	$installed_c.push("Fnd_Cmpt")
	$installed_c.push("Fnd_Data")
	$installed_c.push("Fnd_Date")
	$installed_c.push("Fnd_Dict")
	$installed_c.push("Fnd_Dlg")
	$installed_c.push("Fnd_Ext")
	$installed_c.push("Fnd_FCS")
	$installed_c.push("Fnd_File")
	$installed_c.push("Fnd_Find")
	$installed_c.push("Fnd_Gen")
	$installed_c.push("Fnd_IO")
	$installed_c.push("Fnd_IO2")
	
	$installed_c.push("Fnd_List")
	$installed_c.push("Fnd_Loc")
	$installed_c.push("Fnd_Log")
	$installed_c.push("Fnd_Menu")
	$installed_c.push("Fnd_Msg")
	$installed_c.push("Fnd_Nav")
	$installed_c.push("Fnd_Obj")
	$installed_c.push("Fnd_Pref")
	$installed_c.push("Fnd_Prnt")
	$installed_c.push("Fnd_Pswd")
	$installed_c.push("Fnd_Rec")
	$installed_c.push("Fnd_Reg")
	$installed_c.push("Fnd_RegG")
	$installed_c.push("Fnd_Shell")
	$installed_c.push("Fnd_Sort")
	$installed_c.push("Fnd_SqNo")
	$installed_c.push("Fnd_Text")
	$installed_c.push("Fnd_Tlbr")
	$installed_c.push("Fnd_Tlbr2")
	$installed_c.push("Fnd_VS")
	$installed_c.push("Fnd_Wnd")
	
	Use (Storage.Fnd.Gen)
		Storage.Fnd.Gen.installedComponents:=$installed_c.copy(ck shared; Storage.Fnd.Gen)  // groupWith, or the copy is refused as belonging to another group (-10724)
	End use 
	
	// The hook and host methods a host needs, from the one list the installer also shows. Missing ones are made
	//   only with the developer's agreement (Fnd_Gen_ConfirmHostChanges); existing ones are never overwritten here.
	For each ($item_o; Fnd_Gen_InstallerItems)
		Case of 
			: ($item_o.kind="hook")
				Fnd_Gen_RequiredHookMethod($item_o.name)
			: ($item_o.kind="host")
				Fnd_Gen_RequiredHostMethod($item_o.name)
		End case 
	End for each 
	
	// A missing host form opens the installer too. Asked once a session, as for the methods above.
	If (Not(Is compiled mode(*)) && (Fnd_Gen_InstallerItems(True).query("kind = :1"; "form").length>0))
		Fnd_Gen_ConfirmHostChanges
	End if 
	
	Fnd_Gen_RequiredCompilerMethod  // Every launch, not only when a hook is created, so new typing entries reach an existing host
	
	Fnd_Gen_Localize
	
	$name_t:=Fnd_Gen_FileName(Structure file(*))
	
	If (Position("."; $name_t)>0)
		$name_t:=Substring($name_t; 1; Position("."; $name_t)-1)
	End if 
	
	Fnd_Gen_SetDatabaseInfo("DatabaseName"; $name_t)
	
	$Path_t:=Get 4D folder(Active 4D Folder)
	$Path_t:=$Path_t+$name_t+Folder separator
	
	Fnd_Gen_SetDatabaseInfo("PrefsFolder"; $Path_t)
	If (Test path name($Path_t)#Is a folder)
		CREATE FOLDER($Path_t)
	End if 
	
	
	
	// Cache the UI worker once per Storage lifetime, so Fnd_Gen_UIWorker need
	//   not re-probe for the host's hook on every alert.
	var $worker_v : Variant
	
	// Existence is not enough: EXECUTE METHOD only reaches a host method that
	//   carries "Shared by components and host database", and an unshared one
	//   raises -10508. That is what 4Vet's UI Process did.
	If (Fnd_Gen_CanCallHostMethod("UI Process"))
		EXECUTE METHOD("UI Process"; $worker_v)
		
	End if 
	
	// A hook that returns nothing usable leaves the default in place.
	If ((Value type($worker_v)#Is text) && (Value type($worker_v)#Is longint))
		$worker_v:="$Fnd_UI"
		
	End if 
	
	Use (Storage.Fnd.Gen)
		Storage.Fnd.Gen.bugAlertWorker:=$worker_v
	End use 
	
End if 
