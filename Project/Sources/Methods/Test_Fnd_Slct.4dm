//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Slct

// Unit tests for the Fnd_Slct module: what needs no window. Run from the IDE, or
//   headlessly through Fnd_FCS_TestRunner.

// The tests take the first table in the datastore that has a primary key and two
//   showable fields, rather than naming one, so they run in Foundation and in a host.
//   Shared so a host's watcher can run it.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE()

var $class_t; $name_t; $saved_t; $primaryKey_t; $icon_t : Text
var $i; $lastTable_i; $tableNum_i; $count_i; $recordNumber_i; $type_i; $fieldNum_i : Integer
var $table_ptr; $field_ptr; $other_ptr : Pointer
var $geometry_o; $copy_o; $entity_e; $records_es : Object
var $fields_c : Collection
var $hidden_b; $showable_b : Boolean

//MARK:- Fnd_Slct_Info

Fnd_Test_Assert(Fnd_Slct_Info("version")="6.0"; "version should be 6.0 but is "+Fnd_Slct_Info("version"))
Fnd_Test_Assert(Fnd_Slct_Info("name")="Foundation Select"; "name is "+Fnd_Slct_Info("name"))
Fnd_Test_Assert(Fnd_Slct_Info("nonsense")="Fnd_LabelNotRecognized"; "an unknown request gives "+Fnd_Slct_Info("nonsense"))

//MARK:- Fnd_Slct_Icon

Fnd_Slct_Init
$icon_t:=Fnd_Slct_Icon
Fnd_Test_Assert($icon_t="Fnd_Dlg_OSX_NoteIcon"; "the default icon should be the note icon but is "+$icon_t)
Fnd_Test_Assert(Fnd_Slct_Icon("Fnd_Dlg_OSX_WarnIcon")="Fnd_Dlg_OSX_WarnIcon"; "the icon should be settable")
Fnd_Test_Assert(Fnd_Slct_Icon="Fnd_Dlg_OSX_WarnIcon"; "the icon should be kept for the process")
Fnd_Test_Assert(Fnd_Slct_Icon("")="Fnd_Dlg_OSX_NoteIcon"; "an empty name should restore the note icon")
Fnd_Test_Assert(Picture size(Fnd_Slct_LoadIcon("Fnd_Dlg_OSX_NoteIcon"))>0; "the note icon should load")
Fnd_Test_Assert(Picture size(Fnd_Slct_LoadIcon("Fnd_Slct_NoSuchPicture"))=0; "an unknown icon should load as an empty picture")

//MARK:- Fnd_Slct_HideControls

$hidden_b:=Fnd_Slct_HideControls
Fnd_Test_Assert($hidden_b; "controls should be hidden by default")
Fnd_Test_Assert(Not(Fnd_Slct_HideControls(False)); "the setting should be settable to False")
Fnd_Test_Assert(Not(Fnd_Slct_HideControls); "the setting should be kept")
Fnd_Slct_HideControls($hidden_b)

//MARK:- Fnd_Slct_SetFormText

Fnd_Slct_SetFormText("Heading"; "Explanation")
Fnd_Test_Assert((Fnd.Slct.text1="Heading") && (Fnd.Slct.text2="Explanation"); "both lines should be kept but are "+Fnd.Slct.text1+" and "+Fnd.Slct.text2)
Fnd_Slct_SetFormText("Only heading")
Fnd_Test_Assert((Fnd.Slct.text1="Only heading") && (Fnd.Slct.text2=""); "a single line should clear the other")
Fnd_Slct_SetFormText
Fnd_Test_Assert((Fnd.Slct.text1="") && (Fnd.Slct.text2=""); "no parameters should clear both lines")

//MARK:- Fnd_Slct_WindowGeometry

Fnd_Slct_WindowGeometry(Null)
Fnd_Test_Assert(Fnd_Slct_WindowGeometry=Null; "nothing is set to begin with")
$geometry_o:=New object("windowLeft"; 10; "windowTop"; 20; "windowRight"; 810; "windowBottom"; 520)
$copy_o:=Fnd_Slct_WindowGeometry($geometry_o)
Fnd_Test_Assert(($copy_o#Null) && ($copy_o.windowRight=810) && ($copy_o.windowBottom=520); "the rectangle should come back")
$copy_o.windowRight:=1
Fnd_Test_Assert(Fnd_Slct_WindowGeometry.windowRight=810; "changing the returned copy should not change the setting")
$geometry_o.windowRight:=2
Fnd_Test_Assert(Fnd_Slct_WindowGeometry.windowRight=810; "changing the object passed in should not change the setting")
Fnd_Slct_WindowGeometry(Null)
Fnd_Test_Assert(Fnd_Slct_WindowGeometry=Null; "Null should forget the rectangle")

//MARK:- A table to work with

$lastTable_i:=Fnd_Shell_CommandWrapper("Get last table number")

For each ($class_t; ds)
	If ($tableNum_i=0)
		$primaryKey_t:=String(ds[$class_t].getInfo().primaryKey)
		For ($i; 1; $lastTable_i)
			If (Is table number valid($i) && (Table name($i)=$class_t) && ($primaryKey_t#""))
				Fnd_Slct_Init
				$fields_c:=Fnd_Slct_Fields(Table($i))
				If ($fields_c.length=2)
					$tableNum_i:=$i
				End if
			End if
		End for
	End if
End for each

Fnd_Test_Assert($tableNum_i>0; "the datastore should have a table with a primary key and two showable fields")

If ($tableNum_i>0)
	$table_ptr:=Table($tableNum_i)
	$class_t:=Table name($tableNum_i)
	$primaryKey_t:=String(ds[$class_t].getInfo().primaryKey)

	//MARK:- Fnd_Slct_Fields (the default)

	$fields_c:=Fnd_Slct_Fields($table_ptr)
	Fnd_Test_Assert($fields_c.length=2; "the default should be two fields but is "+String($fields_c.length))
	For each ($field_ptr; $fields_c)
		Fnd_Test_Assert(Table($field_ptr)=$tableNum_i; "a default field should be in the table: "+Field name($field_ptr))
		Fnd_Test_Assert(Field name($field_ptr)#$primaryKey_t; "a default field should not be the primary key: "+Field name($field_ptr))
		$type_i:=Type($field_ptr->)
		$showable_b:=(($type_i=Is alpha field) | ($type_i=Is text) | ($type_i=Is integer) | ($type_i=Is longint) | ($type_i=Is real) | ($type_i=Is boolean) | ($type_i=Is date) | ($type_i=Is time))
		Fnd_Test_Assert($showable_b; "a default field should be of a showable type: "+Field name($field_ptr))
	End for each

	//MARK:- Fnd_Slct_SetFields

	$fieldNum_i:=Num(ds[$class_t][$primaryKey_t].fieldNumber)
	Fnd_Slct_SetFields($table_ptr; Field($tableNum_i; $fieldNum_i))
	$fields_c:=Fnd_Slct_Fields($table_ptr)
	Fnd_Test_Assert($fields_c.length=1; "one chosen field should give one column but gave "+String($fields_c.length))
	If ($fields_c.length=1)
		$field_ptr:=$fields_c[0]
		Fnd_Test_Assert(Field($field_ptr)=$fieldNum_i; "the chosen field should be the one shown")
	End if
	$fields_c.clear()
	Fnd_Test_Assert(Fnd_Slct_Fields($table_ptr).length=1; "changing the returned collection should not change the setting")
	Fnd_Slct_SetFields($table_ptr)
	Fnd_Test_Assert(Fnd_Slct_Fields($table_ptr).length=2; "the table alone should restore the default")

	//MARK:- Fnd_Slct_Source

	$saved_t:="Test_Fnd_Slct"
	COPY NAMED SELECTION($table_ptr->; $saved_t)
	ALL RECORDS($table_ptr->)
	$count_i:=Records in selection($table_ptr->)
	CREATE SET($table_ptr->; "Test_Fnd_Slct_Set")
	REDUCE SELECTION($table_ptr->; 0)

	$records_es:=Fnd_Slct_Source($table_ptr; "Empty"; True)
	Fnd_Test_Assert($records_es.length=0; "Empty should give no records but gave "+String($records_es.length))
	$records_es:=Fnd_Slct_Source($table_ptr; ""; True)
	Fnd_Test_Assert($records_es.length=0; "empty text should give no records but gave "+String($records_es.length))
	$records_es:=Fnd_Slct_Source($table_ptr; "Current"; True)
	Fnd_Test_Assert($records_es.length=0; "Current should give the empty selection but gave "+String($records_es.length))
	$records_es:=Fnd_Slct_Source($table_ptr; "All"; True)
	Fnd_Test_Assert($records_es.length=$count_i; "All should give "+String($count_i)+" records but gave "+String($records_es.length))
	$records_es:=Fnd_Slct_Source($table_ptr; "Test_Fnd_Slct_Set"; True)
	Fnd_Test_Assert($records_es.length=$count_i; "the set should give "+String($count_i)+" records but gave "+String($records_es.length))
	Fnd_Test_Assert(Records in selection($table_ptr->)=0; "the table's selection should be left as it was but has "+String(Records in selection($table_ptr->))+" records")

	ALL RECORDS($table_ptr->)
	$records_es:=Fnd_Slct_Source($table_ptr; "Anything"; False)  // No selection given means Current
	Fnd_Test_Assert($records_es.length=$count_i; "no selection should mean Current, "+String($count_i)+" records, but gave "+String($records_es.length))
	CLEAR SET("Test_Fnd_Slct_Set")

	//MARK:- Fnd_Slct_RecordNumber

	$entity_e:=ds[$class_t].all().first()
	If ($entity_e#Null)
		REDUCE SELECTION($table_ptr->; 0)
		$recordNumber_i:=Fnd_Slct_RecordNumber($table_ptr; $entity_e)
		Fnd_Test_Assert($recordNumber_i>=0; "the record number should be a real one but is "+String($recordNumber_i))
		Fnd_Test_Assert(Record number($table_ptr->)=$recordNumber_i; "the record should be the current record")
		Fnd_Test_Assert(Records in selection($table_ptr->)=1; "the record should be alone in the selection but "+String(Records in selection($table_ptr->))+" are")
		GOTO RECORD($table_ptr->; $recordNumber_i)
		Fnd_Test_Assert(Record number($table_ptr->)=$recordNumber_i; "GOTO RECORD should agree on the record number")
	End if

	// What cannot be converted gives No current record and leaves the selection alone
	ALL RECORDS($table_ptr->)
	$count_i:=Records in selection($table_ptr->)
	Fnd_Test_Assert(Fnd_Slct_RecordNumber($table_ptr; Null)=No current record; "a Null entity should give No current record")
	Fnd_Test_Assert(Records in selection($table_ptr->)=$count_i; "a Null entity should leave the selection alone")

	For ($i; 1; $lastTable_i)
		If (Is nil pointer($other_ptr) && Is table number valid($i) && ($i#$tableNum_i))
			If (ds[Table name($i)]#Null)
				$other_ptr:=Table($i)
			End if
		End if
	End for
	If (Not(Is nil pointer($other_ptr)))
		$entity_e:=ds[Table name($other_ptr)].all().first()
		If ($entity_e#Null)
			Fnd_Test_Assert(Fnd_Slct_RecordNumber($table_ptr; $entity_e)=No current record; "an entity of another table should give No current record")
			Fnd_Test_Assert(Records in selection($table_ptr->)=$count_i; "an entity of another table should leave the selection alone")
		End if
	End if

	USE NAMED SELECTION($saved_t)
	CLEAR NAMED SELECTION($saved_t)
End if

//MARK:- done

Fnd_Test_End
