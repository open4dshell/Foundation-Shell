//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_VS

// Unit tests for the virtual structure Fnd_VS keeps on Storage.Fnd.VS.tables:
//   the entry for [Fnd_Pref], its fields, the table and field name lookups, and
//   setting a table title and a field title. The titles are put back afterwards.
// The titles are identifiers without spaces or brackets: the module passes * to
//   SET TABLE TITLES and SET FIELD TITLES, which then rejects forbidden characters
//   with error 36.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-10
// ----------------------------------------------------

var $entry_o; $field_o : Object
var $result_t : Text
var $tableNumber_i : Integer

ARRAY POINTER($tables_aptr; 0)

// Start from a rebuilt structure, so a Storage.Fnd.VS left by an earlier run in
//   this session (or by an older Fnd_VS_Init) does not decide the outcome.
If (Storage.Fnd.VS#Null)
	Use (Storage.Fnd.VS)
		Storage.Fnd.VS.Initialized:=False
		Storage.Fnd.VS.initializing:=False
		If (Storage.Fnd.VS.tables#Null)
			Storage.Fnd.VS.tables.clear()
		End if 
	End use 
End if 

Fnd_VS_Init

$tableNumber_i:=Table(->[Fnd_Pref])

//MARK:- Storage.Fnd.VS holds the structure
Fnd_Test_Assert(Storage.Fnd.VS#Null; "Storage.Fnd.VS should exist after Fnd_VS_Init")
Fnd_Test_Assert(Bool(Storage.Fnd.VS.Initialized); "Storage.Fnd.VS.Initialized should be True")
Fnd_Test_Assert(Storage.Fnd.VS.tables.length>0; "the structure should list at least one table")
$entry_o:=Fnd_VS_TableEntry($tableNumber_i)
Fnd_Test_Assert($entry_o#Null; "[Fnd_Pref] should have an entry")
Fnd_Test_Assert(Fnd_VS_TableEntry(0)=Null; "table 0 should have no entry")

If ($entry_o#Null)
	Fnd_Test_Assert(String($entry_o.name)="Fnd_Pref"; "the entry's name should be Fnd_Pref but is \""+String($entry_o.name)+"\"")
	Fnd_Test_Assert($entry_o.fields.length=5; "[Fnd_Pref] should list 5 fields but lists "+String($entry_o.fields.length))
	$field_o:=$entry_o.fields.query("number = :1"; Field(->[Fnd_Pref]Name)).first()
	Fnd_Test_Assert($field_o#Null; "the Name field should have an entry")
	Fnd_Test_Assert(String($field_o.name)="Name"; "the Name field's title should be Name but is \""+String($field_o.name)+"\"")
End if

//MARK:- the lookups
Fnd_Test_Assert(Fnd_VS_TableName(->[Fnd_Pref])="Fnd_Pref"; "Fnd_VS_TableName should answer Fnd_Pref but answers \""+Fnd_VS_TableName(->[Fnd_Pref])+"\"")
Fnd_Test_Assert(Fnd_VS_FieldName(->[Fnd_Pref]Value)="Value"; "Fnd_VS_FieldName should answer Value but answers \""+Fnd_VS_FieldName(->[Fnd_Pref]Value)+"\"")

//MARK:- set a table title and a field title, then put them back
Fnd_VS_SetTableTitle(->[Fnd_Pref]; "PreferencesTest")
$result_t:=Fnd_VS_TableName(->[Fnd_Pref])
Fnd_Test_Assert($result_t="PreferencesTest"; "after Fnd_VS_SetTableTitle the name should be PreferencesTest but is \""+$result_t+"\"")
Fnd_VS_SetTableTitle(->[Fnd_Pref]; "Fnd_Pref")
Fnd_Test_Assert(Fnd_VS_TableName(->[Fnd_Pref])="Fnd_Pref"; "the table title should be back to Fnd_Pref")

Fnd_VS_SetFieldTitle(->[Fnd_Pref]Value; "SettingTest")
$result_t:=Fnd_VS_FieldName(->[Fnd_Pref]Value)
Fnd_Test_Assert($result_t="SettingTest"; "after Fnd_VS_SetFieldTitle the name should be SettingTest but is \""+$result_t+"\"")
Fnd_VS_SetFieldTitle(->[Fnd_Pref]Value; "Value")
Fnd_Test_Assert(Fnd_VS_FieldName(->[Fnd_Pref]Value)="Value"; "the field title should be back to Value")

//MARK:- Fnd_VS_ReplaceInName
Fnd_Test_Assert(Fnd_VS_ReplaceInName("Fnd_Pref_Name"; "_"; " "; True)="Fnd Pref Name"; "underscores should become spaces")
Fnd_Test_Assert(Fnd_VS_ReplaceInName("_Hidden_Table"; "_"; " "; True)="_Hidden Table"; "a leading underscore should be kept when replacing with a space")
Fnd_Test_Assert(Fnd_VS_ReplaceInName("_Hidden_Table"; "_"; "-"; False)="-Hidden-Table"; "without the keep-first rule every underscore is replaced")

//MARK:- Fnd_VS_GetTables leaves Foundation's own tables out
Fnd_VS_GetTables(->$tables_aptr)
Fnd_Test_Assert(Size of array($tables_aptr)=0; "Fnd_VS_GetTables should skip Fnd_ tables, so none here, but lists "+String(Size of array($tables_aptr)))

//MARK:- done
Fnd_Test_End
