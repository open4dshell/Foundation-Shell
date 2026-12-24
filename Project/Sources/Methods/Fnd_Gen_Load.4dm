//%attributes = {"invisible":true}
// ----------------------------------------------------
// Project Method: Fnd_Gen_Load

// Does Foundation's once per session setup: the component list, the host's hook and
//   host methods, the localised strings and the preferences folder. Not
//   thread-safe: Fnd_Gen_Init runs it through Fnd_Gen_RunLoader.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-07
//   The code is from Fnd_Gen_Init, by Dave Batton
// Wayne Stewart, 2026-12-24 - notes whether the host is new to Foundation
// ----------------------------------------------------

var $Path_t : Text
var $installed_c : Collection
var $firstTime_b; $newHost_b : Boolean
var $item_o : Object

Fnd_Init  // May be running in its own process

Use (Storage.Fnd.Gen)
	// The first process to arrive does the work. Set before the Fnd_Gen routines below are
	//   called, as the old flag was (DB060207): they call Fnd_Gen_Init, which comes back here.
	$firstTime_b:=Not(Bool(Storage.Fnd.Gen.initializing))
	Storage.Fnd.Gen.initializing:=True
	
	If ($firstTime_b)
		// Foundation opened as a project in its own right is its own host: nothing may be generated into it
		Storage.Fnd.Gen.runningInHost:=(Compare strings(Structure file(*); Structure file; sk char codes)#0)
	End if 
End use 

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
	
	// Asked before anything is created: a host with no Fnd_ method of its own has never held Foundation
	If (Fnd_Gen_RunningInHost && Not(Is compiled mode(*)))
		$newHost_b:=(Fnd_Shell_DoesMethodExist("Fnd_@")=0)
		Use (Storage.Fnd.Gen)
			Storage.Fnd.Gen.newHost:=$newHost_b
		End use 
	End if 
	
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
	
	$Path_t:=Storage.Fnd.Gen.PrefsFolder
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
		Storage.Fnd.Gen.Initialized:=True  // Last, so a waiting process sees a finished setup.
	End use 
	
End if 
