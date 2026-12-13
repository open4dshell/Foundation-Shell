//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgPrefsReset ($groups_o : Object) --> Object

// Removes the current user's Foundation preferences in the groups the object ticks: window
//   (window positions), layout (list layouts and columns) and toolbar (toolbar appearance); see
//   Fnd_Gen_CfgPrefCategory for which preference belongs to which. Only this user's preferences
//   go: those held in the store, whichever file or Fnd_Pref row they came from, and any row of
//   this user's still in the Fnd_Pref table. Preferences shared between users, other users' rows
//   and every preference the host keeps are left alone. Each is removed through Fnd_Pref_Remove, so
//   it is gone from memory at once and from the preferences file at the next save, and the toolbar's own
//   copy is cleared and the toolbars redrawn. A window that is open saves its position again when it
//   closes. Call it only after the developer has agreed.

// Access: Private

// Parameters:
//   $groups_o : Object : Booleans window, layout and toolbar, true for each group to reset

// Returns:
//   $result_o : Object : count (Integer, preferences removed), names (Collection of Text) and needsRestart (Boolean, always False)

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($groups_o : Object)->$result_o : Object

var $key_t; $name_t; $category_t; $owner_t : Text
var $entry_o : Object
var $names_c : Collection
var $entity_e : cs.Fnd_PrefEntity
var $selection_es : cs.Fnd_PrefSelection

$names_c:=New collection
$result_o:=New object("count"; 0; "names"; $names_c; "needsRestart"; False)

If ($groups_o#Null)
	Fnd_Pref_Init

	// The toolbar keeps its own copy of the appearance; clear it first, so nothing writes it back
	If (Bool($groups_o.toolbar))
		Fnd_Tlbr_UserAppearance(""; "")
	End if

	// The store: this user's local preferences and the server ones loaded from their rows
	For each ($key_t; OB Keys(Storage.Fnd.Pref.preferences))
		$entry_o:=Storage.Fnd.Pref.preferences[$key_t]

		If ($entry_o#Null)
			$name_t:=(Length(String($entry_o.name))>0) ? String($entry_o.name) : $key_t
			$category_t:=Fnd_Gen_CfgPrefCategory($name_t; $entry_o.value; Num($entry_o.type))

			If (($category_t#"") && Bool($groups_o[$category_t]))
				If (Fnd_Pref_Remove($name_t; Fnd_Pref_Local))
					$names_c.push($name_t)
				End if
			End if
		End if
	End for each

	// A row of this user's that never reached the store
	If (ds["Fnd_Pref"]#Null)
		$owner_t:=Fnd_Pref_UserName
		$selection_es:=ds.Fnd_Pref.query("Owner = :1"; $owner_t)

		For each ($entity_e; $selection_es)
			$name_t:=String($entity_e.Name)
			$category_t:=Fnd_Gen_CfgPrefCategory($name_t; String($entity_e.Value); Num($entity_e.Type))

			If (($category_t#"") && Bool($groups_o[$category_t]))
				If ($entity_e.drop().success)
					$names_c.push($name_t)
				End if
			End if
		End for each
	End if

	If (Bool($groups_o.toolbar))
		Fnd_Tlbr_RedrawAll
	End if

	$result_o.count:=$names_c.length
End if
