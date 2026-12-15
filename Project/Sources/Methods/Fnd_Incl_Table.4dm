//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_Table ({$table_v : Variant {; $list_t : Text}}) --> $table_ptr : Pointer

// Chooses the included list that the Fnd_Incl_AddField calls after it add columns to, and
//   says which table they are for: the table the list shows, the children of the relation
//   given to Fnd_Incl_Attach. Call it after Fnd_Incl_Attach, at On Load, before the
//   Fnd_Incl_AddField calls. It chooses for the rest of the process, until another list is
//   chosen or a call fails.

// The table is a pointer, a table name or a table number, as Fnd_Gen_TablePointer takes
//   them. The list is the subform container's object name. Left out, it is the one list
//   attached on the form; with none or several, a bug alert asks for the name. A list not
//   attached yet, or a table that is not the list's, raises a bug alert and chooses no list.

// Without a parameter it changes nothing and returns the table of the list now chosen.

// ```
//   Fnd_Incl_Attach("Employee-Assignments"; "assignment")
//   Fnd_Incl_Table(->[Assignment])
//   Fnd_Incl_AddField(->[Assignment]role; 120)
//   Fnd_Incl_AddField("project.name"; 170; "Project")
// ```

// Access: Shared

// Parameters:
//   $table_v : Variant : A table pointer, name or number (optional)
//   $list_t : Text : The list's name: its subform container's object name (optional)

// Returns:
//   $table_ptr : Pointer : The table of the list now chosen; nil if none is

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($table_v : Variant; $list_t : Text)->$table_ptr : Pointer

var $numberOfParameters_i : Integer
var $name_t; $listName_t : Text
var $lists_c : Collection
var $declared_ptr : Pointer
var $state_o : Object

Fnd_Incl_Init

$numberOfParameters_i:=Count parameters

If ($numberOfParameters_i>=1)
	Fnd.Incl.currentList:=""  // A call that fails leaves no list chosen, so a later AddField cannot reach a stale one

	If (($numberOfParameters_i>=2) && (Length($list_t)>0))
		$listName_t:=$list_t
	Else
		$lists_c:=New collection
		If ((Form#Null) && (Form.Fnd_Incl#Null))
			For each ($name_t; Form.Fnd_Incl)
				$lists_c.push($name_t)
			End for each
		End if

		Case of
			: ($lists_c.length=1)
				$listName_t:=$lists_c[0]
			: ($lists_c.length=0)
				Fnd_Gen_BugAlert("Fnd_Incl_Table"; "No included list is attached on this form. Call Fnd_Incl_Attach first.")
			Else
				Fnd_Gen_BugAlert("Fnd_Incl_Table"; "More than one list is attached on this form: "+$lists_c.join(", ")+". Pass the list's name as the second parameter.")
		End case
	End if

	If (Length($listName_t)>0)
		$state_o:=Fnd_Incl_List($listName_t)

		If ($state_o=Null)
			Fnd_Gen_BugAlert("Fnd_Incl_Table"; "Call Fnd_Incl_Attach for "+$listName_t+" before choosing it.")
		Else
			$declared_ptr:=Fnd_Gen_TablePointer($table_v)
			If (Not(Is nil pointer($declared_ptr)))
				If (Table($declared_ptr)=Num($state_o.tableNum))
					Fnd.Incl.currentList:=$listName_t
				Else
					Fnd_Gen_BugAlert("Fnd_Incl_Table"; "The list "+$listName_t+" shows ["+String($state_o.dataClass)+"], not ["+Table name(Table($declared_ptr))+"].")
				End if
			End if
		End if
	End if
End if

If (Length(String(Fnd.Incl.currentList))>0)
	$state_o:=Fnd_Incl_List(Fnd.Incl.currentList)
	If ($state_o#Null)
		$table_ptr:=Table(Num($state_o.tableNum))
	End if
End if
