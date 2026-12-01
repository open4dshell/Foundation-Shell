//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ManageGather () --> $rows_c : Collection

// Lists everything the Manage Layouts dialog can delete, across every table:
//   this machine's own layouts (kind "Mine"), the shared layouts (kind "Shared",
//   only for a user who may publish - Fnd_Out_PublishAllowed), and one "All
//   settings" row (kind "Reset") for each table this machine stores anything
//   for - its definition file, or the older Fnd_Pref_Local entry.
//   Sorted by table name, then Mine, Shared, Reset, then layout name.

// Access: Private

// Parameters: None

// Returns:
//   $rows_c : Collection : Objects {tick:Boolean; tableNumber:Integer; table:Text;
//               layout:Text; kind:Text; rank:Integer}

// Created by Wayne Stewart (Claude) on 2026-10-16
// ----------------------------------------------------

#DECLARE()->$rows_c : Collection

var $tableNumber_i; $lastTable_i : Integer
var $tableName_t : Text
var $state_o; $layout_o : Object
var $publishAllowed_b : Boolean

Fnd_Pref_Init

$rows_c:=New collection
$publishAllowed_b:=Fnd_Out_PublishAllowed()
$lastTable_i:=Fnd_Shell_CommandWrapper("Get last table number")

For ($tableNumber_i; 1; $lastTable_i)

	If (Is table number valid($tableNumber_i))

		$tableName_t:=Fnd_VS_TableName(Table($tableNumber_i))

		If (Fnd_Out_PrefFile($tableNumber_i).exists) || (Storage.Fnd.Pref.preferences[Lowercase(Fnd_Out_ViewOptionsPrefName($tableNumber_i))]#Null)

			$state_o:=Fnd_Out_PrefRead($tableNumber_i)

			If ($state_o.layouts#Null)
				For each ($layout_o; $state_o.layouts)
					$rows_c.push(New object("tick"; False; "tableNumber"; $tableNumber_i; "table"; $tableName_t; "layout"; String($layout_o.name); "kind"; "Mine"; "rank"; 1))
				End for each
			End if

			$rows_c.push(New object("tick"; False; "tableNumber"; $tableNumber_i; "table"; $tableName_t; "layout"; "All settings"; "kind"; "Reset"; "rank"; 3))

		End if

		If ($publishAllowed_b)
			For each ($layout_o; Fnd_Out_SharedLayoutsRead($tableNumber_i).layouts)
				$rows_c.push(New object("tick"; False; "tableNumber"; $tableNumber_i; "table"; $tableName_t; "layout"; String($layout_o.name); "kind"; "Shared"; "rank"; 2))
			End for each
		End if

	End if

End for

$rows_c:=$rows_c.orderBy("table asc, rank asc, layout asc")
