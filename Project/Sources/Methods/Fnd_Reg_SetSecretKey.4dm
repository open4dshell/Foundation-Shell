//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_SetSecretKey (key)

// Allows the developer to set the secret key.
// For security reasons, there is no routine to get the secret key.

// Fnd_Reg licenses the host developer's application, not Foundation: it shows the
//   host's demo and registration dialogs and checks the unlock codes the host issues.
// Security: Fnd_RegG_GenerateUnlockCode ships in Foundation's source, so a host must
//   set its own key with Fnd_Reg_SetSecretKey at startup. The MD5-based codes deter
//   casual copying only; they are not copy protection.

// Access: Shared

// Parameters: 
//   $key_t : Text : The secret key

// Returns: Nothing

// Created by Dave Batton on Apr 23, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($key_t : Text)

Fnd_Reg_Init

If ($key_t#"")
	Use (Storage.Fnd.Reg)
		Storage.Fnd.Reg.secretKey:=$key_t
	End use 
	
Else 
	Fnd_Gen_BugAlert(Current method name; "The secret key may not be blank.")
End if 
