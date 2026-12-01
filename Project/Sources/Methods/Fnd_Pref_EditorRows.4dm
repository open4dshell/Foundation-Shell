//%attributes = {"invisible":true,"folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_EditorRows (mode) --> Collection

// The preferences of one storage location as rows for the editor's list box,
//   sorted by name. The editor's tab picks the location; the three are separate
//   stores, not a filter over one.

//   1  Local   Storage.Fnd.Pref.preferences, the entries scoped Local
//   2  Server  the [Fnd_Pref] rows owned by the current user
//   3  Shared  the [Fnd_Pref] rows owned by Fnd_Pref_SharedName

// Each row's "scope" is what Fnd_Pref_SetValue and Fnd_Pref_Remove take as
//   their own scope parameter, so an edited row saves back where it came from.

// Access: Private

// Parameters:
//   $mode_i : Integer : Which store to read: 1 Local, 2 Server, 3 Shared

// Returns:
//   $rows_c : Collection : One object per preference, ordered by name

// Created by Wayne Stewart (Claude) on 2026-08-15
// ----------------------------------------------------

#DECLARE($mode_i : Integer)->$rows_c : Collection

var $name_t; $key_t; $owner_t; $scopeName_t : Text
var $entry_o : Object
var $unsorted_c : Collection
var $selection_es : cs.Fnd_PrefSelection
var $entity_e : cs.Fnd_PrefEntity
var $scope_i : Integer

Fnd_Pref_Init

$unsorted_c:=New collection

If ($mode_i=1)  // Local

	// Only the entries scoped Local. This user's server preferences are held
	//   in the store as well, and they belong to the Server tab, which reads
	//   them from the table they are actually stored in.
	For each ($key_t; Storage.Fnd.Pref.preferences)

		$entry_o:=Storage.Fnd.Pref.preferences[$key_t]

		// The key is lower-cased; the row shows the spelling last written.
		$name_t:=(Length(String($entry_o.name))>0) ? String($entry_o.name) : $key_t

		If (Num($entry_o.scope)=Fnd_Pref_Local)

			$unsorted_c.push(New object(\
				"name"; $name_t; \
				"type"; Num($entry_o.type); \
				"typeName"; Fnd_Pref_TypeName(Num($entry_o.type)); \
				"value"; String($entry_o.value); \
				"scope"; Fnd_Pref_Local; \
				"scopeName"; "Local"; \
				"modified"; Bool($entry_o.modified); \
				"edited"; False))

		End if

	End for each

Else

	// Server and Shared are both rows of [Fnd_Pref], told apart by the owner.
	If ($mode_i=2)  // Server
		$owner_t:=String(Storage.Fnd.Pref.userName)
		$scope_i:=Fnd_Pref_Server
		$scopeName_t:="Server"

	Else
		$owner_t:=Fnd_Pref_SharedName
		$scope_i:=Fnd_Pref_Shared
		$scopeName_t:="Shared"

	End if

	If (ds["Fnd_Pref"]#Null)  // No table: nothing stored

		$selection_es:=ds.Fnd_Pref.query("Owner = :1"; $owner_t)

		For each ($entity_e; $selection_es)

			// A row with no name was never a preference. Fnd_Pref_LoadServerPrefs
			//   skips these too.
			If ($entity_e.Name#"")

				$unsorted_c.push(New object(\
					"name"; $entity_e.Name; \
					"type"; Num($entity_e.Type); \
					"typeName"; Fnd_Pref_TypeName(Num($entity_e.Type)); \
					"value"; String($entity_e.Value); \
					"scope"; $scope_i; \
					"scopeName"; $scopeName_t; \
					"modified"; False; \
					"edited"; False))

			End if

		End for each

	End if

End if

$rows_c:=$unsorted_c.orderBy("name asc")
