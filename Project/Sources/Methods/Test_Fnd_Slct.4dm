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
// Wayne Stewart (Claude), 2026-12-15 - WindowSize and the closing rectangle; Table, AddField, Sort, FormText, AddSearchField, SearchHint, Reset and Fnd_Gen_TablePointer
// ----------------------------------------------------

#DECLARE()

var $class_t; $name_t; $saved_t; $primaryKey_t; $icon_t; $dateClass_t; $dateName_t; $textName_t; $relFrom_t; $relTo_t; $relName_t; $targetKey_t : Text
var $i; $lastTable_i; $tableNum_i; $count_i; $recordNumber_i; $type_i; $fieldNum_i; $otherNum_i; $relations_i; $otherField_i : Integer
var $table_ptr; $field_ptr; $other_ptr; $result_ptr; $textField_ptr : Pointer
var $geometry_o; $copy_o; $size_o; $entity_e; $records_es; $attribute_o; $column_o; $resolved_o : Object
var $fields_c; $columns_c : Collection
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

//MARK:- Fnd_Slct_FormText and Fnd_Slct_SetFormText

Fnd_Slct_Reset
Fnd_Test_Assert(Fnd_Slct_FormText="" ; "the heading should be empty to begin with")
Fnd_Test_Assert(Fnd_Slct_FormText("Heading"; "Explanation")="Heading"; "setting should return the heading")
Fnd_Test_Assert((Fnd.Slct.text1="Heading") && (Fnd.Slct.text2="Explanation"); "both lines should be kept but are "+Fnd.Slct.text1+" and "+Fnd.Slct.text2)
Fnd_Test_Assert(Fnd_Slct_FormText="Heading"; "no parameter should read the heading")
Fnd_Test_Assert(Fnd.Slct.text2="Explanation"; "reading should not clear the explanation")
Fnd_Test_Assert(Fnd_Slct_FormText("Only heading")="Only heading"; "a single line should be set")
Fnd_Test_Assert(Fnd.Slct.text2=""; "a single line should clear the other")
Fnd_Slct_SetFormText("Heading"; "Explanation")
Fnd_Test_Assert((Fnd.Slct.text1="Heading") && (Fnd.Slct.text2="Explanation"); "SetFormText should set both lines")
Fnd_Slct_SetFormText("Only heading")
Fnd_Test_Assert((Fnd.Slct.text1="Only heading") && (Fnd.Slct.text2=""); "SetFormText with a single line should clear the other")
Fnd_Slct_SetFormText
Fnd_Test_Assert((Fnd.Slct.text1="") && (Fnd.Slct.text2=""); "SetFormText with no parameters should clear both lines")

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
Fnd_Test_Assert(Fnd.Slct.geometry.windowRight=810; "the rectangle set should be the host's request")
Fnd.Slct.lastGeometry:=New object("windowLeft"; 0; "windowTop"; 0; "windowRight"; 640; "windowBottom"; 400)  // As Fnd_Slct_Dialog saves it on closing
Fnd_Test_Assert(Fnd_Slct_WindowGeometry.windowRight=640; "with no parameter the closing rectangle should come back")
Fnd_Test_Assert(Fnd.Slct.geometry.windowRight=810; "the closing rectangle should not change the host's request")
$copy_o:=Fnd_Slct_WindowGeometry($geometry_o)
Fnd_Test_Assert((Fnd.Slct.lastGeometry=Null) && (Fnd_Slct_WindowGeometry.windowRight=2); "setting a rectangle should replace the closing one")
Fnd_Slct_WindowGeometry(Null)
Fnd_Test_Assert((Fnd_Slct_WindowGeometry=Null) && (Fnd.Slct.geometry=Null); "Null should forget the rectangle")

//MARK:- Fnd_Slct_WindowSize

// On a screen 1600 wide and 1000 tall: at most 1440 wide and 666 tall
$size_o:=Fnd_Slct_WindowSize(700; 12; 1600; 1000)
Fnd_Test_Assert(($size_o.width=760) && ($size_o.height=414); "700 wide and 12 rows should be 760 by 414 but is "+String($size_o.width)+" by "+String($size_o.height))
$size_o:=Fnd_Slct_WindowSize(700; 3; 1600; 1000)
Fnd_Test_Assert($size_o.height=414; "a few records should still have twelve rows, 414 high, but is "+String($size_o.height))
$size_o:=Fnd_Slct_WindowSize(700; 0; 1600; 1000)
Fnd_Test_Assert($size_o.height=414; "no records should have twelve rows, 414 high, but is "+String($size_o.height))
$size_o:=Fnd_Slct_WindowSize(700; 11; 1600; 1000)
Fnd_Test_Assert($size_o.height=414; "eleven records should be 414 high but is "+String($size_o.height))
$size_o:=Fnd_Slct_WindowSize(700; 13; 1600; 1000)
Fnd_Test_Assert($size_o.height=434; "thirteen records should be 434 high but is "+String($size_o.height))
$size_o:=Fnd_Slct_WindowSize(700; 5000; 1600; 1000)
Fnd_Test_Assert($size_o.height=666; "many records should stop at two-thirds of the screen, 666, but is "+String($size_o.height))
$size_o:=Fnd_Slct_WindowSize(200; 12; 1600; 1000)
Fnd_Test_Assert($size_o.width=440; "narrow columns should be 440 wide but is "+String($size_o.width))
$size_o:=Fnd_Slct_WindowSize(380; 12; 1600; 1000)
Fnd_Test_Assert($size_o.width=440; "columns of 380 plus the margins should be exactly 440 but is "+String($size_o.width))
$size_o:=Fnd_Slct_WindowSize(3000; 12; 1600; 1000)
Fnd_Test_Assert($size_o.width=1440; "very wide columns should stop at nine-tenths of the screen, 1440, but is "+String($size_o.width))
$size_o:=Fnd_Slct_WindowSize(700; 12; 500; 400)
Fnd_Test_Assert(($size_o.width=450) && ($size_o.height=266); "a tiny screen's limits should win: 450 by 266 but is "+String($size_o.width)+" by "+String($size_o.height))
$size_o:=Fnd_Slct_WindowSize(700; 6; 1600; 1000; 64)
Fnd_Test_Assert($size_o.height=558; "six rows 64 high should be 558 high but is "+String($size_o.height))
$size_o:=Fnd_Slct_WindowSize(700; 2; 1600; 1000; 64)
Fnd_Test_Assert($size_o.height=414; "two rows 64 high should still be 414 high but is "+String($size_o.height))

//MARK:- Fnd_Slct_WidthToKeep

$copy_o:=Fnd_Slct_WidthToKeep(Null; 700; 700; 690; False)
Fnd_Test_Assert($copy_o=Null; "a window that fits should leave nothing to remember")
$copy_o:=Fnd_Slct_WidthToKeep(Null; 700; 700; 820; False)
Fnd_Test_Assert((Num($copy_o.width)=820) && Not(Bool($copy_o.byUser)); "columns that do not fit should widen the window to 820")
$copy_o:=Fnd_Slct_WidthToKeep(Null; 700; 700; 595; False)
Fnd_Test_Assert($copy_o=Null; "exactly 15% spare should not shrink the window")
$copy_o:=Fnd_Slct_WidthToKeep(Null; 700; 700; 594; False)
Fnd_Test_Assert(Num($copy_o.width)=594; "more than 15% spare should shrink the window to 594")
$copy_o:=Fnd_Slct_WidthToKeep(New object("width"; 900; "byUser"; False); 800; 800; 850; False)
Fnd_Test_Assert($copy_o=Null; "a width limited by the screen should not replace the one remembered")
$copy_o:=Fnd_Slct_WidthToKeep(New object("width"; 900; "byUser"; False); 900; 640; 900; True)
Fnd_Test_Assert((Num($copy_o.width)=640) && Bool($copy_o.byUser); "the width the user chose should be kept")
$copy_o:=Fnd_Slct_WidthToKeep(New object("width"; 640; "byUser"; True); 640; 640; 900; False)
Fnd_Test_Assert($copy_o=Null; "the user's width should stay although the columns do not fit")
$copy_o:=Fnd_Slct_WidthToKeep(Null; 700; 700; 690; True)
Fnd_Test_Assert($copy_o=Null; "changing only the height should not remember a width")
$copy_o:=Fnd_Slct_WidthToKeep(New object("width"; 930; "byUser"; True); 930; 930; 440; False; True)
Fnd_Test_Assert((Num($copy_o.width)=440) && Not(Bool($copy_o.byUser)); "fitting the columns should hand the user's width back to the automatic 440")
$copy_o:=Fnd_Slct_WidthToKeep(New object("width"; 930; "byUser"; True); 930; 700; 440; True; True)
Fnd_Test_Assert((Num($copy_o.width)=700) && Bool($copy_o.byUser); "resizing the window after fitting the columns should keep the user's 700")
$copy_o:=Null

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

	//MARK:- Fnd_Gen_TablePointer

	$result_ptr:=Fnd_Gen_TablePointer($table_ptr)
	Fnd_Test_Assert((Not(Is nil pointer($result_ptr))) && (Table($result_ptr)=$tableNum_i); "a table pointer should give its own table")
	$result_ptr:=Fnd_Gen_TablePointer($class_t)
	Fnd_Test_Assert((Not(Is nil pointer($result_ptr))) && (Table($result_ptr)=$tableNum_i); "the table's name should give the table: "+$class_t)
	$result_ptr:=Fnd_Gen_TablePointer(Uppercase($class_t))
	Fnd_Test_Assert((Not(Is nil pointer($result_ptr))) && (Table($result_ptr)=$tableNum_i); "an upper case name should give the table")
	$result_ptr:=Fnd_Gen_TablePointer(Lowercase($class_t))
	Fnd_Test_Assert((Not(Is nil pointer($result_ptr))) && (Table($result_ptr)=$tableNum_i); "a lower case name should give the table")
	$result_ptr:=Fnd_Gen_TablePointer($tableNum_i)
	Fnd_Test_Assert((Not(Is nil pointer($result_ptr))) && (Table($result_ptr)=$tableNum_i); "the table's number should give the table")
	$result_ptr:=Fnd_Gen_TablePointer(Field($tableNum_i; Num(ds[$class_t][$primaryKey_t].fieldNumber)))
	Fnd_Test_Assert((Not(Is nil pointer($result_ptr))) && (Table($result_ptr)=$tableNum_i); "a field pointer should give its table")
	$result_ptr:=Fnd_Gen_TablePointer("NoSuchTable_Fnd_Slct")
	Fnd_Test_Assert(Is nil pointer($result_ptr); "an unknown name should give a nil pointer")
	$result_ptr:=Fnd_Gen_TablePointer("@")
	Fnd_Test_Assert(Is nil pointer($result_ptr); "a wildcard is not a table name")
	$result_ptr:=Fnd_Gen_TablePointer(99999)
	Fnd_Test_Assert(Is nil pointer($result_ptr); "an unknown number should give a nil pointer")
	$result_ptr:=Fnd_Gen_TablePointer(0)
	Fnd_Test_Assert(Is nil pointer($result_ptr); "table 0 should give a nil pointer")

	//MARK:- Fnd_Slct_Fields (the default)

	Fnd_Slct_Reset
	$fields_c:=Fnd_Slct_Fields($table_ptr)
	Fnd_Test_Assert($fields_c.length=2; "the default should be two fields but is "+String($fields_c.length))
	For each ($column_o; $fields_c)
		$field_ptr:=$column_o.field
		Fnd_Test_Assert(Table($field_ptr)=$tableNum_i; "a default field should be in the table: "+Field name($field_ptr))
		Fnd_Test_Assert(Field name($field_ptr)#$primaryKey_t; "a default field should not be the primary key: "+Field name($field_ptr))
		$type_i:=Type($field_ptr->)
		$showable_b:=(($type_i=Is alpha field) | ($type_i=Is text) | ($type_i=Is integer) | ($type_i=Is longint) | ($type_i=Is real) | ($type_i=Is boolean) | ($type_i=Is date) | ($type_i=Is time))
		Fnd_Test_Assert($showable_b; "a default field should be of a showable type: "+Field name($field_ptr))
	End for each

	//MARK:- Fnd_Slct_Table

	Fnd_Slct_Reset
	Fnd_Test_Assert(Is nil pointer(Fnd_Slct_Table); "nothing should be declared to begin with")
	$result_ptr:=Fnd_Slct_Table($table_ptr)
	Fnd_Test_Assert((Not(Is nil pointer($result_ptr))) && (Table($result_ptr)=$tableNum_i); "the table should be declared from a pointer")
	Fnd_Slct_Reset
	$result_ptr:=Fnd_Slct_Table(Uppercase($class_t))
	Fnd_Test_Assert((Not(Is nil pointer($result_ptr))) && (Table($result_ptr)=$tableNum_i); "the table should be declared from a name")
	$result_ptr:=Fnd_Slct_Table
	Fnd_Test_Assert((Not(Is nil pointer($result_ptr))) && (Table($result_ptr)=$tableNum_i); "no parameter should return the declared table")
	Fnd_Slct_AddField($primaryKey_t)
	Fnd_Slct_Sort(1)
	Fnd_Slct_AddSearchField($primaryKey_t)
	Fnd_Slct_SearchHint("Hint"; "Tip")
	Fnd_Slct_FormText("Heading")
	Fnd_Slct_Table($tableNum_i)
	Fnd_Test_Assert(Fnd.Slct.tableNum=$tableNum_i; "the table should be declared from a number")
	Fnd_Test_Assert((Fnd.Slct.columns.length=0) && (Fnd.Slct.sort.length=0) && (Fnd.Slct.searchFields.length=0) && (Fnd.Slct.searchHint=""); "a new Table should forget the columns, sort, search fields and hint")
	Fnd_Test_Assert(Fnd.Slct.text1="Heading"; "a new Table should keep the form text")
	$result_ptr:=Fnd_Slct_Table("NoSuchTable_Fnd_Slct")
	Fnd_Test_Assert(Is nil pointer($result_ptr) && (Fnd.Slct.tableNum=0); "an unknown table should leave nothing declared")

	//MARK:- Fnd_Slct_AddField

	Fnd_Slct_Reset
	Fnd_Slct_AddField($primaryKey_t)  // No table yet
	Fnd_Test_Assert(Fnd.Slct.columns.length=0; "no column should be added before Fnd_Slct_Table")

	Fnd_Slct_Table($table_ptr)
	$fieldNum_i:=Num(ds[$class_t][$primaryKey_t].fieldNumber)
	Fnd_Slct_AddField(Field($tableNum_i; $fieldNum_i); 77; "Key"; Align center)
	Fnd_Test_Assert(Fnd.Slct.columns.length=1; "a field of the table should add a column but there are "+String(Fnd.Slct.columns.length))
	$fields_c:=Fnd_Slct_Fields($table_ptr)
	Fnd_Test_Assert($fields_c.length=1; "the declared column should be the one shown, not the default")
	If ($fields_c.length=1)
		Fnd_Test_Assert(Value type($fields_c[0].field)=Is pointer; "a field of the table should stay a pointer")
		Fnd_Test_Assert(($fields_c[0].given.width=77) && ($fields_c[0].given.header="Key") && ($fields_c[0].given.alignment=Align center); "the width, header and alignment should be kept")
		$column_o:=Fnd_Grid_ColumnDef($tableNum_i; $fields_c[0].field; $fields_c[0].given)
		Fnd_Test_Assert(($column_o#Null) && ($column_o.fo_width=77) && ($column_o.fo_title="Key") && ($column_o.fo_hAlign=Align center); "the options should reach the column definition")
	End if
	$fields_c.clear()
	Fnd_Test_Assert(Fnd_Slct_Fields($table_ptr).length=1; "changing the returned collection should not change the declaration")

	Fnd_Slct_AddField($primaryKey_t; 0; ""; Align left; "")  // A path; defaults for the rest
	Fnd_Test_Assert(Fnd.Slct.columns.length=2; "an attribute path should add a column")
	If (Fnd.Slct.columns.length=2)
		Fnd_Test_Assert((Value type(Fnd.Slct.columns[1].field)=Is text) && (Fnd.Slct.columns[1].given.width=Null) && (Fnd.Slct.columns[1].given.header=Null) && (Fnd.Slct.columns[1].given.format=Null); "a zero width, empty header and empty format should not be kept")
	End if
	Fnd_Slct_AddField(New object("fo_field"; $primaryKey_t; "fo_title"; "From object"))
	Fnd_Test_Assert(Fnd.Slct.columns.length=3; "an fo_* object should add a column")
	Fnd_Slct_AddField("NoSuchAttribute_Fnd_Slct")
	Fnd_Test_Assert(Fnd.Slct.columns.length=3; "a path that is not a field should add no column")
	Fnd_Slct_AddField(42)
	Fnd_Test_Assert(Fnd.Slct.columns.length=3; "a number should add no column")
	Fnd_Slct_AddField("")
	Fnd_Test_Assert(Fnd.Slct.columns.length=3; "an empty path should add no column")

	// A field of another table
	Fnd_Slct_Reset
	Fnd_Slct_Table($table_ptr)
	For ($i; 1; $lastTable_i)
		If (Is nil pointer($other_ptr) && Is table number valid($i) && ($i#$tableNum_i))
			If (ds[Table name($i)]#Null)
				$other_ptr:=Table($i)
				$otherNum_i:=$i
			End if
		End if
	End for
	If ($otherNum_i>0)
		$otherField_i:=0
		For ($i; 1; Fnd_Shell_CommandWrapper("Get last field number"; $otherNum_i))
			If (($otherField_i=0) && Is field number valid($otherNum_i; $i))
				$otherField_i:=$i
			End if
		End for

		$relations_i:=0
		For each ($name_t; ds[$class_t])
			$attribute_o:=ds[$class_t][$name_t]
			If (($attribute_o.kind="relatedEntity") && ($attribute_o.relatedDataClass=Table name($otherNum_i)))
				$relations_i:=$relations_i+1
			End if
		End for each

		If ($relations_i=1)
			Fnd_Slct_AddField(Field($otherNum_i; $otherField_i))
			Fnd_Test_Assert(Fnd.Slct.columns.length=1; "a field of the related table should add a column")
		Else
			// Foundation's own catalog has no relations, so this is the only case it can test
			Fnd_Slct_AddField(Field($otherNum_i; $otherField_i))
			Fnd_Test_Assert(Fnd.Slct.columns.length=0; "a field of a table with "+String($relations_i)+" relations to it should add no column")
		End if
	End if

	// A relation to follow, if the catalog has one (Foundation's own has none: this runs in a host)
	For each ($relFrom_t; ds)
		For each ($name_t; ds[$relFrom_t])
			If (($relName_t="") && (ds[$relFrom_t][$name_t].kind="relatedEntity"))
				$relName_t:=$name_t
				$relTo_t:=ds[$relFrom_t][$name_t].relatedDataClass
				$dateClass_t:=$relFrom_t
			End if
		End for each
	End for each
	If ($relName_t#"")
		$relFrom_t:=$dateClass_t
		$relations_i:=0
		For each ($name_t; ds[$relFrom_t])
			If ((ds[$relFrom_t][$name_t].kind="relatedEntity") && (ds[$relFrom_t][$name_t].relatedDataClass=$relTo_t))
				$relations_i:=$relations_i+1
			End if
		End for each
		If ($relations_i=1)
			$targetKey_t:=String(ds[$relTo_t].getInfo().primaryKey)
			Fnd_Slct_Reset
			Fnd_Slct_Table($relFrom_t)
			$resolved_o:=Fnd_Slct_ResolveField(Field(ds[$relTo_t].getInfo().tableNumber; Num(ds[$relTo_t][$targetKey_t].fieldNumber)); "Test_Fnd_Slct")
			Fnd_Test_Assert(($resolved_o#Null) && (String($resolved_o.field)=($relName_t+"."+$targetKey_t)); "a field of the related table should resolve to "+$relName_t+"."+$targetKey_t)
		End if
	End if

	// A date column keeps a Char(constant) format
	$dateClass_t:=""
	For each ($class_t; ds)
		For each ($name_t; ds[$class_t])
			If (($dateClass_t="") && (ds[$class_t][$name_t].kind="storage") && (ds[$class_t][$name_t].fieldType=Is date))
				$dateClass_t:=$class_t
				$dateName_t:=$name_t
			End if
		End for each
	End for each
	$class_t:=Table name($tableNum_i)
	If ($dateClass_t#"")
		Fnd_Slct_Reset
		Fnd_Slct_Table($dateClass_t)
		Fnd_Slct_AddField($dateName_t; 0; ""; Align default; Char(Internal date long))
		$fields_c:=Fnd_Slct_Fields(Fnd_Gen_TablePointer($dateClass_t))
		If ($fields_c.length=1)
			$column_o:=Fnd_Grid_ColumnDef(ds[$dateClass_t].getInfo().tableNumber; $fields_c[0].field; $fields_c[0].given)
			Fnd_Test_Assert(($column_o#Null) && ($column_o.fo_format=Internal date long); "a Char(constant) date format should reach the column")
		Else
			Fnd_Test_Assert(False; "the date column should have been added")
		End if
	End if

	//MARK:- Fnd_Slct_SetFields

	Fnd_Slct_Reset
	$fieldNum_i:=Num(ds[$class_t][$primaryKey_t].fieldNumber)
	Fnd_Slct_SetFields($table_ptr; Field($tableNum_i; $fieldNum_i))
	$fields_c:=Fnd_Slct_Fields($table_ptr)
	Fnd_Test_Assert($fields_c.length=1; "one chosen field should give one column but gave "+String($fields_c.length))
	If ($fields_c.length=1)
		$field_ptr:=$fields_c[0].field
		Fnd_Test_Assert(Field($field_ptr)=$fieldNum_i; "the chosen field should be the one shown")
	End if
	Fnd_Slct_SetFields($table_ptr; Field($tableNum_i; $fieldNum_i); $primaryKey_t)
	Fnd_Test_Assert(Fnd_Slct_Fields($table_ptr).length=2; "a pointer and a path should give two columns")
	Fnd_Slct_SetFields($table_ptr)
	Fnd_Test_Assert(Fnd_Slct_Fields($table_ptr).length=2; "the table alone should restore the default")
	Fnd_Test_Assert(Fnd.Slct.columns.length=0; "the table alone should leave no declared columns")

	//MARK:- Fnd_Slct_Sort and Fnd_Slct_SortBy

	Fnd_Slct_Reset
	$columns_c:=New collection(New object("fo_field"; "Alpha"); New object("fo_field"; "Beta"); New object("fo_field"; "Gamma"))
	Fnd_Test_Assert(Fnd_Slct_SortBy($columns_c)=""; "no sort should give empty text")
	Fnd_Slct_Sort(2)
	Fnd_Test_Assert(Fnd_Slct_SortBy($columns_c)="Beta asc"; "column 2 should be Beta asc but is "+Fnd_Slct_SortBy($columns_c))
	Fnd_Slct_Sort(-3; 1)
	Fnd_Test_Assert(Fnd.Slct.sort.length=2; "two columns should be kept")
	Fnd_Test_Assert(Fnd_Slct_SortBy($columns_c)="Gamma desc, Alpha asc"; "a negative number should be descending: "+Fnd_Slct_SortBy($columns_c))
	Fnd_Slct_Sort(0; 2)
	Fnd_Test_Assert(Fnd_Slct_SortBy($columns_c)="Beta asc"; "column 0 should be ignored: "+Fnd_Slct_SortBy($columns_c))
	Fnd_Slct_Sort(1; 9)
	Fnd_Test_Assert(Fnd_Slct_SortBy($columns_c)="Alpha asc"; "a column that is not there should be left out: "+Fnd_Slct_SortBy($columns_c))
	Fnd_Slct_Sort
	Fnd_Test_Assert(Fnd.Slct.sort.length=0; "no parameter should clear the sort")

	//MARK:- Fnd_Slct_AddSearchField and Fnd_Slct_SearchHint

	Fnd_Slct_Reset
	$fieldNum_i:=0
	For ($i; 1; Fnd_Shell_CommandWrapper("Get last field number"; $tableNum_i))
		If (($fieldNum_i=0) && Is field number valid($tableNum_i; $i))
			$type_i:=Type(Field($tableNum_i; $i)->)
			If (($type_i=Is alpha field) | ($type_i=Is text))
				$fieldNum_i:=$i
			End if
		End if
	End for
	Fnd_Slct_AddSearchField($primaryKey_t; "contains")  // Before any table
	Fnd_Test_Assert(Fnd.Slct.searchFields.length=0; "no search field should be added before Fnd_Slct_Table")
	Fnd_Slct_Table($table_ptr)
	Fnd_Slct_AddSearchField($primaryKey_t)
	If ($fieldNum_i>0)
		$textName_t:=Field name($tableNum_i; $fieldNum_i)
		$textField_ptr:=Field($tableNum_i; $fieldNum_i)
		Fnd_Slct_AddSearchField($textField_ptr; "contains"; "Title")
		Fnd_Slct_AddSearchField($textName_t)
		Fnd_Slct_AddSearchField(New object("fo_field"; $textName_t; "fo_operator"; "keyword"))
		Fnd_Test_Assert((Fnd.Slct.searchFields.length>=3) && (Fnd.Slct.searchFields.indexOf($textName_t)>=0); "a text field, path and search object should each be added")
	Else
		Fnd_Test_Assert(True; "no text field in the table to test the search fields with")
	End if
	Fnd_Slct_AddSearchField("NoSuchAttribute_Fnd_Slct")
	Fnd_Slct_AddSearchField(42)
	Fnd_Test_Assert(Fnd.Slct.searchFields.indexOf("NoSuchAttribute_Fnd_Slct")<0; "an unknown path should not be added")
	Fnd_Test_Assert(Fnd.Slct.searchFields.indexOf(42)<0; "a number should not be added")

	Fnd_Slct_SearchHint("Find a thing"; "Searches things")
	Fnd_Test_Assert((Fnd.Slct.searchHint="Find a thing") && (Fnd.Slct.searchTooltip="Searches things"); "the hint and tip should be kept")
	Fnd_Slct_SearchHint("Only a hint")
	Fnd_Test_Assert((Fnd.Slct.searchHint="Only a hint") && (Fnd.Slct.searchTooltip=""); "a hint alone should clear the tip")

	//MARK:- Fnd_Slct_FitColumns

	Fnd_Slct_FitColumns  // Not in the Select form: nothing happens
	Fnd_Slct_FitColumns(5)
	Fnd_Test_Assert(OBJECT Get type(*; "Fnd_Slct_List")=Object type unknown; "outside the Select form there is no list to fit")

	//MARK:- Fnd_Slct_Reset

	Fnd_Slct_Icon("Fnd_Dlg_OSX_WarnIcon")
	Fnd_Slct_WindowGeometry(New object("windowLeft"; 1; "windowTop"; 2; "windowRight"; 3; "windowBottom"; 4))
	Fnd_Slct_Table($table_ptr)
	Fnd_Slct_AddField($primaryKey_t)
	Fnd_Slct_Sort(1)
	Fnd_Slct_AddSearchField($primaryKey_t)
	Fnd_Slct_SearchHint("Hint"; "Tip")
	Fnd_Slct_FormText("Heading"; "Explanation")
	Fnd_Slct_Reset(True)
	Fnd_Test_Assert((Fnd.Slct.tableNum=0) && (Fnd.Slct.columns.length=0) && (Fnd.Slct.sort.length=0) && (Fnd.Slct.searchFields.length=0) && (Fnd.Slct.searchHint="") && (Fnd.Slct.searchTooltip=""); "the definition should be forgotten")
	Fnd_Test_Assert((Fnd.Slct.text1="Heading") && (Fnd.Slct.text2="Explanation"); "the text should be kept when only the definition is reset")
	Fnd_Slct_Reset
	Fnd_Test_Assert((Fnd.Slct.text1="") && (Fnd.Slct.text2=""); "the text should be forgotten")
	Fnd_Test_Assert(Fnd_Slct_Icon="Fnd_Dlg_OSX_WarnIcon"; "the icon should persist")
	Fnd_Test_Assert((Fnd_Slct_WindowGeometry#Null) && (Fnd_Slct_WindowGeometry.windowRight=3); "the window rectangle the host set should persist")
	Fnd_Slct_Icon("")
	Fnd_Slct_WindowGeometry(Null)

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
