//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ManageDelete ($inRows_c : Collection; $ioChanges_o : Object) --> $done_b : Boolean

// Deletes the ticked rows of the Manage Layouts dialog after one confirmation
//   that says what goes: this machine's own layouts, shared layouts (for every
//   machine) and the saved settings of whole tables. A "Reset" row removes
//   the table's definition file and its older Fnd_Pref_Local entry, and so also
//   covers any of that table's own layouts ticked with it; shared layouts are
//   deleted either way. A table left with no shared layouts keeps its shared
//   preference as an empty list. Run it in the process that shows the dialog.

// Access: Private

// Parameters:
//   $inRows_c : Collection : The dialog's rows (Fnd_Out_ManageGather), tick included
//   $ioChanges_o : Object : changed:Collection and reset:Collection of table numbers, added to
//               (see Fnd_Out_ManageLayouts)

// Returns:
//   $done_b : Boolean : True when something was ticked, the user confirmed and it was deleted

// Created by Wayne Stewart (Claude) on 2026-10-16
// ----------------------------------------------------

#DECLARE($inRows_c : Collection; $ioChanges_o : Object)->$done_b : Boolean

var $ticked_c; $resetTables_c; $effective_c; $parts_c; $tableRows_c; $mine_c; $shared_c; $kept_c; $deleted_c : Collection
var $row_o; $state_o; $shared_o; $layout_o : Object
var $message_t : Text
var $tableNumber_i; $count_i; $mineCount_i; $sharedCount_i; $resetCount_i : Integer
var $isReset_b; $dirty_b : Boolean
var $file_file : 4D.File

$done_b:=False

$ticked_c:=$inRows_c.query("tick = :1"; True)
$resetTables_c:=$ticked_c.query("kind = :1"; "Reset").extract("tableNumber")

// A reset takes the table's own layouts with it, so they add nothing to the count
$effective_c:=New collection
For each ($row_o; $ticked_c)
	If ($row_o.kind#"Mine") || ($resetTables_c.indexOf($row_o.tableNumber)<0)
		$effective_c.push($row_o)
	End if
End for each

$count_i:=$effective_c.length

If ($count_i>0)

	$mineCount_i:=$effective_c.query("kind = :1"; "Mine").length
	$sharedCount_i:=$effective_c.query("kind = :1"; "Shared").length
	$resetCount_i:=$effective_c.query("kind = :1"; "Reset").length

	$parts_c:=New collection

	If ($mineCount_i>0)
		$parts_c.push(String($mineCount_i)+" "+Choose($mineCount_i=1; "layout"; "layouts")+" of yours")
	End if

	If ($sharedCount_i>0)
		$parts_c.push(String($sharedCount_i)+" shared "+Choose($sharedCount_i=1; "layout"; "layouts")+", for every machine")
	End if

	If ($resetCount_i>0)
		$parts_c.push("saved settings for "+String($resetCount_i)+" "+Choose($resetCount_i=1; "table"; "tables"))
	End if

	$message_t:="Delete "+Choose($count_i=1; "1 item"; String($count_i)+" items")+" ("+$parts_c.join("; ")+")?"

	CONFIRM($message_t; "Delete"; "Cancel")

	If (OK=1)

		For each ($tableNumber_i; $effective_c.distinct("tableNumber"))

			$tableRows_c:=$effective_c.query("tableNumber = :1"; $tableNumber_i)
			$isReset_b:=($tableRows_c.query("kind = :1"; "Reset").length>0)
			$mine_c:=$tableRows_c.query("kind = :1"; "Mine").extract("layout")
			$shared_c:=$tableRows_c.query("kind = :1"; "Shared").extract("layout")
			$deleted_c:=$mine_c.concat($shared_c)

			If ($shared_c.length>0)
				$shared_o:=Fnd_Out_SharedLayoutsRead($tableNumber_i)
				$kept_c:=New collection
				For each ($layout_o; $shared_o.layouts)
					If ($shared_c.indexOf(String($layout_o.name))<0)
						$kept_c.push($layout_o)
					End if
				End for each
				$shared_o.layouts:=$kept_c
				Fnd_Pref_SetObject(Fnd_Out_SharedPrefName($tableNumber_i); $shared_o; Fnd_Pref_Shared)
			End if

			If ($isReset_b)

				$file_file:=Fnd_Out_PrefFile($tableNumber_i)
				If ($file_file.exists)
					$file_file.delete()
				End if
				Fnd_Pref_Remove(Fnd_Out_ViewOptionsPrefName($tableNumber_i); Fnd_Pref_Local)
				$ioChanges_o.reset.push($tableNumber_i)

			Else

				$state_o:=Fnd_Out_PrefRead($tableNumber_i)
				$dirty_b:=False

				If ($mine_c.length>0) && ($state_o.layouts#Null)
					$kept_c:=New collection
					For each ($layout_o; $state_o.layouts)
						If ($mine_c.indexOf(String($layout_o.name))<0)
							$kept_c.push($layout_o)
						End if
					End for each
					$state_o.layouts:=$kept_c
					$dirty_b:=True
				End if

				// The layout in force is gone: this table falls back to Standard
				If ($deleted_c.indexOf(String($state_o.layout))>=0)
					$state_o.layout:="Standard"
					$state_o.edited:=False
					$dirty_b:=True
					$ioChanges_o.reset.push($tableNumber_i)
				End if

				If ($dirty_b)
					Fnd_Out_PrefWrite($tableNumber_i; $state_o)
				End if

			End if

			$ioChanges_o.changed.push($tableNumber_i)

		End for each

		$done_b:=True

	End if

End if
