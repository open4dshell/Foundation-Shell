//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_LayoutRename ($inOldName_t : Text; $inNewName_t : Text) --> $status_o : Object

// Renames one of the current table's own user layouts. Refuses when the old
//   name isn't a user layout, or the new name collides with Standard, a
//   built-in layout, a shared layout, or a different user layout.

// Access: Private

// Parameters:
//   $inOldName_t : Text : The user layout's current name
//   $inNewName_t : Text : The name to rename it to

// Returns:
//   $status_o : Object : success:Boolean, error:Text

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inOldName_t : Text; $inNewName_t : Text)->$status_o : Object

var $layouts_c : Collection
var $state_o; $existing_o; $target_o : Object

$status_o:=New object("success"; False; "error"; "")

$state_o:=Fnd_Out_ViewOptionsLoad()
$target_o:=$state_o.layouts.query("name = :1"; $inOldName_t).first()

If ($target_o=Null)

	$status_o.error:="No user layout named \""+$inOldName_t+"\"."

Else

	If ($inNewName_t="") | ($inNewName_t="Standard")

		$status_o.error:="\""+$inNewName_t+"\" is a reserved layout name."

	Else

		$layouts_c:=Fnd_Out_LayoutList()
		$existing_o:=$layouts_c.query("name = :1 and kind # :2"; $inNewName_t; "user").first()

		If ($existing_o#Null)

			$status_o.error:="A "+$existing_o.kind+" layout named \""+$inNewName_t+"\" already exists."

		Else

			If ($inNewName_t#$inOldName_t) && ($state_o.layouts.query("name = :1"; $inNewName_t).length>0)

				$status_o.error:="A user layout named \""+$inNewName_t+"\" already exists."

			Else

				$target_o.name:=$inNewName_t

				If ($state_o.layout=$inOldName_t)
					$state_o.layout:=$inNewName_t
				End if

				Fnd_Out_ViewOptionsSave($state_o)

				$status_o.success:=True

			End if

		End if

	End if

End if
