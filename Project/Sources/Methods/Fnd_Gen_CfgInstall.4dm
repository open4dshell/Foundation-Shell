//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgInstall ($items_c : Collection) --> Collection

// Carries out the items of Fnd_Gen_CfgItems that are ticked for Install, in the list's order, behind
//   a progress bar, and says how each went. A tool is never run, and nor is an item that is not
//   available. Choosing Install is the developer's consent, so Storage.Fnd.Gen.hostChangesAllowed is
//   set. An item's choices are read from its options object: toolbarMode.mode, the icon sets
//   classic, modern and light, and the preference groups window, layout and toolbar. Call it only in
//   an interpreted project host, after Fnd_Gen_Init.

// Access: Private

// Parameters:
//   $items_c : Collection : The items of Fnd_Gen_CfgItems, with their ticks and options

// Returns:
//   $results_c : Collection : One object for each item carried out: id, name, ok (Boolean), message (Text) and needsRestart (Boolean)

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($items_c : Collection)->$results_c : Collection

var $progress_i; $done_i; $count_i; $copied_i : Integer
var $message_t; $setName_t : Text
var $todo_c; $parts_c : Collection
var $item_o; $result_o; $step_o; $set_o : Object

$results_c:=New collection

If ($items_c#Null)
	$todo_c:=$items_c.query("kind = :1 AND state = :2 AND available = :3"; "install"; True; True)

	If ($todo_c.length>0)
		// The generators ask Fnd_Gen_ConfirmHostChanges, which must already say yes
		Use (Storage.Fnd.Gen)
			Storage.Fnd.Gen.hostChangesAllowed:=True
		End use

		$progress_i:=Fnd_Gen_CfgProgressNew("Installing"; 0)

		For each ($item_o; $todo_c)
			Progress SET TITLE($progress_i; "Installing"; $done_i/$todo_c.length; $item_o.name; True)
			$result_o:=New object("id"; $item_o.id; "name"; $item_o.name; "ok"; True; "message"; "Done."; "needsRestart"; False)

			Case of
				: ($item_o.id="forms")
					$step_o:=Fnd_Gen_CfgFormsReinstall
					$result_o.ok:=$step_o.ok

					If ($step_o.ok)
						$message_t:=String($step_o.replaced.length)+" forms written."

						If ($step_o.backup#"")
							$message_t:=$message_t+" Your earlier copies are in "+$step_o.backup+"."
						End if

						$result_o.message:=$message_t
					Else
						$result_o.message:=$step_o.message
					End if

				: ($item_o.id="startup")
					$step_o:=Fnd_Gen_CfgStartup
					$result_o.ok:=($step_o.failed.length=0)
					$result_o.needsRestart:=($step_o.created.length>0)

					If ($result_o.ok)
						If ($step_o.created.length>0)
							$result_o.message:="Created "+$step_o.created.join(" and ")+"."
						Else
							$result_o.message:="Nothing to create."
						End if
					Else
						$result_o.message:="Could not create "+$step_o.failed.join(" and ")+"."
					End if

				: ($item_o.id="toolbarMode")
					Fnd_Dev_ToolbarMode($item_o.options.mode)  // May ask whether to keep changes in Fnd_Tlbr_Toolbar
					$result_o.ok:=(Fnd_Gen_CfgToolbarMode=$item_o.options.mode)

					If ($result_o.ok)
						$result_o.message:="The "+$item_o.options.mode+" toolbar is installed. Windows already open keep the old one until they are reopened."
					Else
						$result_o.message:="The toolbar was not changed."
					End if

				: ($item_o.id="iconSets")
					$parts_c:=New collection
					$copied_i:=0

					For each ($set_o; New collection(New object("key"; "classic"; "set"; "Classic"; "label"; "Classic"); New object("key"; "modern"; "set"; "Lucide"; "label"; "Modern"); New object("key"; "light"; "set"; "Phosphor"; "label"; "Modern Light")))
						If (Bool($item_o.options[$set_o.key]))
							$count_i:=Fnd_Dev_ToolbarIcons($set_o.set)

							If ($count_i>0)
								$parts_c.push($set_o.label)
								$copied_i:=$copied_i+$count_i
							Else
								$result_o.ok:=False
								$setName_t:=$set_o.label
								$result_o.message:="Nothing was copied for "+$setName_t+"."
							End if
						End if
					End for each

					If ($result_o.ok)
						If ($parts_c.length>0)
							$result_o.message:=String($copied_i)+" pictures copied for "+$parts_c.join(", ")+"."
						Else
							$result_o.message:="No set was ticked, so nothing was copied."
						End if
					End if

				: ($item_o.id="prefsReset")
					$step_o:=Fnd_Gen_CfgPrefsReset($item_o.options)
					$result_o.needsRestart:=$step_o.needsRestart
					$result_o.message:=String($step_o.count)+" preferences removed."
			End case

			$results_c.push($result_o)
			$done_i:=$done_i+1
		End for each

		Progress QUIT($progress_i)
	End if
End if
