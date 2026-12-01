//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_LayoutDelete ($inName_t : Text) --> $status_o : Object

// Deletes one of the current table's own user layouts, or - when the user may
//   publish (Fnd_Out_PublishAllowed) - a shared layout, for every machine. If it
//   was the selected layout, the table falls back to Standard (Fnd_Out_LayoutReset)
//   after the delete is saved. Refuses any other name: a built-in layout is
//   never deleted from here, nor a shared one by a user who may not publish.

// Access: Private

// Parameters:
//   $inName_t : Text : The user or shared layout to delete

// Returns:
//   $status_o : Object : success:Boolean, error:Text

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inName_t : Text)->$status_o : Object

var $state_o; $shared_o : Object
var $wasCurrent_b; $isUser_b; $isShared_b : Boolean

$status_o:=New object("success"; False; "error"; "")

$state_o:=Fnd_Out_ViewOptionsLoad()
$isUser_b:=($state_o.layouts.query("name = :1"; $inName_t).length>0)

If (Not($isUser_b)) && (Fnd_Out_PublishAllowed())
	$shared_o:=Fnd_Out_SharedLayoutsRead()
	$isShared_b:=($shared_o.layouts.extract("name").indexOf($inName_t)>=0)
End if

If (Not($isUser_b)) && (Not($isShared_b))

	$status_o.error:="No layout named \""+$inName_t+"\" can be deleted."

Else

	$wasCurrent_b:=($state_o.layout=$inName_t)

	If ($isUser_b)
		$state_o.layouts:=$state_o.layouts.filter(Formula($1.value.name#$inName_t))

	Else
		$shared_o.layouts:=$shared_o.layouts.filter(Formula($1.value.name#$inName_t))
		Fnd_Pref_SetObject(Fnd_Out_SharedPrefName(); $shared_o; Fnd_Pref_Shared)
	End if

	If ($wasCurrent_b)
		$state_o.layout:="Standard"
	End if

	Fnd_Out_ViewOptionsSave($state_o)

	If ($wasCurrent_b)
		Fnd_Out_LayoutReset()
	End if

	$status_o.success:=True

End if
