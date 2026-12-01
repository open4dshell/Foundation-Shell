//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_PublishAllowed () --> $allowed_b : Boolean

// May this user publish, set as default and delete shared layouts? The
//   host's own answer when it has called Fnd_Out_Default(Fnd_Out_AllowPublish;
//   <Boolean>); otherwise the Designer, the Administrator and members of the
//   Administration group.

// Access: Private

// Parameters: None

// Returns:
//   $allowed_b : Boolean : True when shared layouts may be changed

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE()->$allowed_b : Boolean

If (Value type(Storage.Fnd.Out.defaults.allowPublish)=Is boolean)
	$allowed_b:=Storage.Fnd.Out.defaults.allowPublish

Else
	// The same rule as Fnd_Shell_Administration, repeated so Fnd_Out never calls into Fnd_Shell
	$allowed_b:=(Current user="Designer") || (Current user="Administrator") || User in group(Current user; "Administration")
End if
