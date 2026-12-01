//%attributes = {"invisible":true,"folder":"Fnd_Tbl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tbl_CreateAccessArray

// Builds Storage.Fnd.Tbl.userCanAccess: one Boolean per table number (index 0 unused),
//   whether the user may display that table.
// Create/modify the Fnd_Hook_Tbl_UserCanDisplay method in the host
// database to return whether or not the user can display its $1-> table.
// 
// This should be run on shell initialization or when new user signs in.
// It is used by Fnd_Reltd methods, but it could also be used by
// Fnd_Hook_Shell_OpenTable as a way of consolidating authorization to tables.

// Access: Private

// Created by Doug Hall (20030617)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $tableNumber_i; $numTables_i : Integer
var $hasAuthorizationMethod_b; $userCanAccess_b : Boolean
var $Table_ptr : Pointer
var $access_c : Collection

Fnd_Init

$numTables_i:=Fnd_Shell_CommandWrapper("Get last table number")
$access_c:=New collection(False)  // Index 0: there is no table 0.
$hasAuthorizationMethod_b:=(Fnd_Shell_DoesMethodExist("Fnd_Hook_Tbl_UserCanDisplay")=1)

For ($tableNumber_i; 1; $numTables_i)
	If (Is table number valid($tableNumber_i))
		If ($hasAuthorizationMethod_b)
			$Table_ptr:=Table($tableNumber_i)
			EXECUTE METHOD("Fnd_Hook_Tbl_UserCanDisplay"; $userCanAccess_b; $Table_ptr)
			$access_c.push($userCanAccess_b)
		Else 
			$access_c.push(True)
		End if 
	Else 
		$access_c.push(False)
	End if 
End for 

Use (Storage.Fnd)
	// groupWith: the copy must join Storage's shared group, or 4D refuses to put it there (-10724).
	Storage.Fnd.Tbl:=OB Copy(New object("userCanAccess"; $access_c; "Initialized"; True); ck shared; Storage.Fnd)
End use 
