//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_Editor_SaveList

// Saves changes back to the 4D Lists.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jun 11, 2004
// Modified by : Vincent Tournier (06/17/2011)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $i; $j; $xxLength_i : Integer
var $groupName_t; $code_t; $stringEN_t; $stringXX_t : Text
ARRAY TEXT($tempCodes_at; 0)
ARRAY TEXT($tempStringsEN_at; 0)
ARRAY TEXT($tempStringsXX_at; 0)
ARRAY TEXT($modules_at; 0)

If (Form.ModuleName_t#"")
	If (Form.ModuleModified_b)
		$xxLength_i:=0
		For ($i; 0; Form.Groups_c.length-1)  // The groups are a collection, so this is 0-based.
			$groupName_t:="  ` "+Form.Groups_c[$i]

			APPEND TO ARRAY($tempCodes_at; $groupName_t)
			APPEND TO ARRAY($tempStringsEN_at; $groupName_t)
			APPEND TO ARRAY($tempStringsXX_at; $groupName_t)

			For ($j; 0; Form.GroupCodes_c[$i].length-1)
				$code_t:=Form.GroupCodes_c[$i][$j]
				$stringEN_t:=Form.StringsEN_c[$i][$j]
				APPEND TO ARRAY($tempCodes_at; $code_t)
				APPEND TO ARRAY($tempStringsEN_at; $stringEN_t)
				$stringXX_t:=Form.StringsXX_c[$i][$j]
				APPEND TO ARRAY($tempStringsXX_at; $stringXX_t)
				$xxLength_i:=$xxLength_i+Length($stringXX_t)
			End for
		End for

		Fnd_Loc_Editor_ArrayToList(->$tempCodes_at; Form.ModuleName_t)
		Fnd_Loc_Editor_ArrayToList(->$tempStringsEN_at; Form.ModuleName_t+"_EN")
		If ($xxLength_i>0)  // We only save this list if it contains something.
			Fnd_Loc_Editor_ArrayToList(->$tempStringsXX_at; Form.ModuleName_t+"_"+Form.Language2Code_t)
		End if

		// If the list name was changed, mark the old list for deletion.
		If (Error=0)
			If (Form.ModuleName_t#Form.OriginalModName_t)
				ARRAY TEXT($tempCodes_at; 1)
				$tempCodes_at{1}:="  ` Please delete this list."

				// BEGIN Modified by : Vincent Tournier (17/06/2011)
				//LIST TO ARRAY(Fnd_Loc_EditorTempCodes_at;Fnd_Loc_EditorOriginalModName_t)
				//SORT ARRAY(Fnd_Loc_EditorModules_at;>)
				//LIST TO ARRAY(Fnd_Loc_EditorModules_at;"Fnd_Loc_EditorModules*")
				Fnd_Loc_ArrayToList(->$tempCodes_at; Form.OriginalModName_t)
				Form.Modules_c.sort()
				Form.Modules_c:=Form.Modules_c  // Refreshes the list box.
				COLLECTION TO ARRAY(Form.Modules_c; $modules_at)
				Fnd_Loc_ArrayToList(->$modules_at; "Fnd_Loc_EditorModules*")
				// END Modified by : Vincent Tournier (17/06/2011)

			End if
		End if
	End if
	Form.ModuleModified_b:=False
End if
