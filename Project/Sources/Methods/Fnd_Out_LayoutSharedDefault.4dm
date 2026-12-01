//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_LayoutSharedDefault ($inName_t : Text) --> $status_o : Object

// Toggles whether a shared layout is the one a list opens with on a machine
//   that has no saved state of its own. At most one shared layout is the
//   default: setting one clears the others; toggling the default off leaves
//   none. Refused when the user may not publish (Fnd_Out_PublishAllowed) or
//   no shared layout has that name.

// Access: Private

// Parameters:
//   $inName_t : Text : The shared layout to toggle

// Returns:
//   $status_o : Object : success:Boolean, error:Text

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE($inName_t : Text)->$status_o : Object

var $shared_o; $target_o; $layout_o : Object
var $makeDefault_b : Boolean

$status_o:=New object("success"; False; "error"; "")

If (Not(Fnd_Out_PublishAllowed()))

	$status_o.error:="You are not permitted to change shared layouts."

Else

	// Read afresh, just before the write: other machines share it
	$shared_o:=Fnd_Out_SharedLayoutsRead()
	$target_o:=$shared_o.layouts.query("name = :1"; $inName_t).first()

	If ($target_o=Null)

		$status_o.error:="No shared layout named \"" + $inName_t + "\"."

	Else

		$makeDefault_b:=Not(Bool($target_o.default))

		For each ($layout_o; $shared_o.layouts)
			$layout_o.default:=False
		End for each

		$target_o.default:=$makeDefault_b

		Fnd_Pref_SetObject(Fnd_Out_SharedPrefName(); $shared_o; Fnd_Pref_Shared)

		$status_o.success:=True

	End if

End if
