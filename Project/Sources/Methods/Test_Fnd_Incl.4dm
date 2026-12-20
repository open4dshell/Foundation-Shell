//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Incl

// Unit tests for the Fnd_Incl module: what needs no window. Run from the IDE, or
//   headlessly through Fnd_FCS_TestRunner.

// The tests find their tables in the datastore rather than naming them, so they run in
//   Foundation, whose one table has no relations, and in a host with relations such as
//   MockData, where the relation tests run too. Shared so a host's watcher can run it.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE()

var $class_t; $name_t; $textAttribute_t; $toManyClass_t; $toMany_t; $toOne_t; $secondHop_t; $otherClass_t; $result_t : Text
var $tableNum_i; $fieldNum_i; $width_i; $height_i; $start_i; $elapsed_i; $i : Integer
var $defaults_o; $column_o; $attribute_o; $state_o; $filter_o; $query_o; $entity_e; $found_es : Object
var $backdrop_pic : Picture
var $hasForm_b : Boolean
var $names_c; $saved_c; $columns_c : Collection
var $result_o : Object
var $tablePtr : Pointer
var $relCount_i : Integer
var $relatedChecked_b : Boolean
var $relatedName_t; $relFrom_t; $relName_t; $relTo_t : Text

//MARK:- Fnd_Incl_Info

Fnd_Test_Assert(Fnd_Incl_Info("version")="6.0"; "version should be 6.0 but is "+Fnd_Incl_Info("version"))
Fnd_Test_Assert(Fnd_Incl_Info("name")="Foundation Included Lists"; "name is "+Fnd_Incl_Info("name"))
Fnd_Test_Assert(Fnd_Incl_Info("nonsense")="Fnd_LabelNotRecognized"; "an unknown request gives "+Fnd_Incl_Info("nonsense"))

//MARK:- Fnd_Grid_ColumnDefaults

$defaults_o:=Fnd_Grid_ColumnDefaults(Is text; "")
Fnd_Test_Assert($defaults_o.width=100; "text width should be 100 but is "+String($defaults_o.width))
Fnd_Test_Assert($defaults_o.alignment=Null; "text sets no alignment")

$defaults_o:=Fnd_Grid_ColumnDefaults(Is longint; "")
Fnd_Test_Assert(($defaults_o.width=65) && ($defaults_o.alignment=Align right); "a longint is 65 wide, right-aligned")

$defaults_o:=Fnd_Grid_ColumnDefaults(Is real; "")
Fnd_Test_Assert($defaults_o.format="###,###,###,##0.00"; "a real with no format gets its number format, not "+$defaults_o.format)

$defaults_o:=Fnd_Grid_ColumnDefaults(Is real; "#0")
Fnd_Test_Assert($defaults_o.format="#0"; "a real keeps the format given, not "+$defaults_o.format)

$defaults_o:=Fnd_Grid_ColumnDefaults(Is date; "")
Fnd_Test_Assert($defaults_o.format=String(System date short); "a date defaults to System date short, not "+$defaults_o.format)

$defaults_o:=Fnd_Grid_ColumnDefaults(Is date; String(Internal date long))
Fnd_Test_Assert($defaults_o.format=String(Internal date long); "a date keeps the format given, not "+$defaults_o.format)

$defaults_o:=Fnd_Grid_ColumnDefaults(Is date; Char(Internal date long))
Fnd_Test_Assert($defaults_o.format=String(Internal date long); "a date format given as Char(constant) becomes its number text, not "+$defaults_o.format)

$defaults_o:=Fnd_Grid_ColumnDefaults(Is date; "0")
Fnd_Test_Assert($defaults_o.format="0"; "a date format of \"0\" stays 0, not "+$defaults_o.format)

$defaults_o:=Fnd_Grid_ColumnDefaults(Is boolean; "")
Fnd_Test_Assert($defaults_o.width=19; "a Boolean is 19 wide, not "+String($defaults_o.width))

//MARK:- find tables to test with

For each ($class_t; ds)
	For each ($name_t; ds[$class_t])
		$attribute_o:=ds[$class_t][$name_t]

		Case of
			: ($attribute_o.kind="relatedEntities")
				If ($toMany_t="")
					$toManyClass_t:=$class_t
					$toMany_t:=$name_t
				End if

			: ($attribute_o.kind="storage")
				If (($textAttribute_t="") && (($attribute_o.fieldType=Is text) | ($attribute_o.fieldType=Is alpha field)))
					$textAttribute_t:=$class_t+"."+$name_t
				End if
		End case
	End for each
End for each

//MARK:- Fnd_Grid_ColumnDef

If ($textAttribute_t="")
	Fnd_Test_Assert(False; "no dataclass with a text attribute to test columns with")

Else
	$class_t:=Substring($textAttribute_t; 1; Position("."; $textAttribute_t)-1)
	$name_t:=Substring($textAttribute_t; Position("."; $textAttribute_t)+1)
	$tableNum_i:=ds[$class_t].getInfo().tableNumber
	$fieldNum_i:=ds[$class_t][$name_t].fieldNumber

	// By attribute path
	$column_o:=Fnd_Grid_ColumnDef($tableNum_i; $name_t; New object)
	Fnd_Test_Assert($column_o#Null; "a text attribute path gives a column")
	If ($column_o#Null)
		Fnd_Test_Assert($column_o.fo_field=$name_t; "fo_field should be "+$name_t+" but is "+String($column_o.fo_field))
		Fnd_Test_Assert($column_o.fo_title=$name_t; "the header defaults to the attribute name, not "+String($column_o.fo_title))
		Fnd_Test_Assert($column_o.fo_width=100; "a text column defaults to 100 wide, not "+String($column_o.fo_width))
		Fnd_Test_Assert($column_o.fo_hAlign=Align left; "a text column is left-aligned")
		Fnd_Test_Assert($column_o.fo_enterable=False; "a column is read-only unless asked")
	End if

	// By field pointer
	$column_o:=Fnd_Grid_ColumnDef($tableNum_i; Field($tableNum_i; $fieldNum_i); New object)
	Fnd_Test_Assert($column_o#Null; "a field pointer gives a column")
	If ($column_o#Null)
		Fnd_Test_Assert($column_o.fo_field=Field name($tableNum_i; $fieldNum_i); "a pointer column's fo_field is the field name, not "+String($column_o.fo_field))
	End if

	// What the caller gave
	$column_o:=Fnd_Grid_ColumnDef($tableNum_i; $name_t; New object("width"; 170; "header"; "Shown"; "alignment"; Align center; "enterable"; True))
	Fnd_Test_Assert($column_o.fo_width=170; "a given width is kept, not "+String($column_o.fo_width))
	Fnd_Test_Assert($column_o.fo_title="Shown"; "a given header is kept, not "+String($column_o.fo_title))
	Fnd_Test_Assert($column_o.fo_hAlign=Align center; "a given alignment is kept")
	Fnd_Test_Assert($column_o.fo_enterable=True; "a given enterable is kept")

	// An fo_* object
	$column_o:=Fnd_Grid_ColumnDef($tableNum_i; New object("fo_field"; $name_t; "fo_title"; "From object"; "fo_width"; 220); New object)
	Fnd_Test_Assert($column_o.fo_title="From object"; "an object's fo_title wins, not "+String($column_o.fo_title))
	Fnd_Test_Assert($column_o.fo_width=220; "an object's fo_width wins, not "+String($column_o.fo_width))

	// Not a column
	Fnd_Test_Assert(Fnd_Grid_ColumnDef($tableNum_i; 42; New object)=Null; "a number is not a column")

	For each ($otherClass_t; ds)
		If ($otherClass_t#$class_t)
			$result_t:=$otherClass_t
		End if
	End for each
	If ($result_t#"")  // A pointer to a field of another table
		Fnd_Test_Assert(Fnd_Grid_ColumnDef($tableNum_i; Field(ds[$result_t].getInfo().tableNumber; 1); New object)=Null; "a field of another table is not a column")
	End if

	// Fnd_Grid_FieldType from a given table
	Fnd_Test_Assert(Fnd_Grid_FieldType($name_t; $tableNum_i)=ds[$class_t][$name_t].fieldType; "fieldType from a given table reads that table")
End if

//MARK:- Fnd_Grid_RelatedPath

// Foundation's catalog has no relations, so the path itself is found only in a host that
//   has them: there, the first to-one relation leading to a table that no other relation
//   from the same dataclass leads to is followed.
$result_o:=Fnd_Grid_RelatedPath("NoSuchDataClass"; Field(1; 1))
Fnd_Test_Assert(($result_o.path="") && ($result_o.reason="@no to-one relation@"); "a dataclass that is not there has no relation, saying "+String($result_o.reason))

For each ($relFrom_t; ds)
	$relName_t:=""
	$relTo_t:=""
	For each ($name_t; ds[$relFrom_t])
		$attribute_o:=ds[$relFrom_t][$name_t]
		If (($attribute_o.kind="relatedEntity") && ($relName_t="") && ($attribute_o.relatedDataClass#$relFrom_t))
			$relName_t:=$name_t
			$relTo_t:=$attribute_o.relatedDataClass
		End if
	End for each

	If (($relName_t#"") && Not($relatedChecked_b))
		$relCount_i:=0
		For each ($name_t; ds[$relFrom_t])
			If ((ds[$relFrom_t][$name_t].kind="relatedEntity") && (ds[$relFrom_t][$name_t].relatedDataClass=$relTo_t))
				$relCount_i:=$relCount_i+1
			End if
		End for each

		If ($relCount_i=1)
			$relatedChecked_b:=True
			$relatedName_t:=""
			For each ($name_t; ds[$relTo_t])
				If ((ds[$relTo_t][$name_t].kind="storage") && ($relatedName_t=""))
					$relatedName_t:=$name_t
				End if
			End for each
			$result_o:=Fnd_Grid_RelatedPath($relFrom_t; Field(ds[$relTo_t].getInfo().tableNumber; Num(ds[$relTo_t][$relatedName_t].fieldNumber)))
			Fnd_Test_Assert($result_o.path=($relName_t+"."+$relatedName_t); "the path from "+$relFrom_t+" should be "+$relName_t+"."+$relatedName_t+" but is "+String($result_o.path)+" ("+String($result_o.reason)+")")
		End if
	End if
End for each

//MARK:- Fnd_Incl_Table and Fnd_Incl_AddField outside a form

Fnd_Test_Assert(Is nil pointer(Fnd_Incl_Table); "no list is chosen to begin with")
$tablePtr:=Fnd_Incl_Table(Table(1))  // No form, so no list is attached
Fnd_Test_Assert(Is nil pointer($tablePtr); "no table with no list attached")
$tablePtr:=Fnd_Incl_Table(Table(1); "Anything")
Fnd_Test_Assert(Is nil pointer($tablePtr); "a list that is not attached cannot be chosen")
Fnd_Test_Assert(String(Fnd.Incl.currentList)=""; "a call that fails chooses no list")
Fnd_Incl_AddField("Anything"; 80)  // Nothing chosen: a bug alert, no error
Fnd_Test_Assert(Is nil pointer(Fnd_Incl_Table); "the getter gives nothing with no list chosen")

//MARK:- Fnd_Incl_RelationTarget and Fnd_Incl_ToManyNames

Fnd_Test_Assert(Fnd_Incl_RelationTarget($class_t; "")=""; "an empty path is not a relation")
Fnd_Test_Assert(Fnd_Incl_RelationTarget($class_t; "noSuchRelation")=""; "an unknown name is not a relation")
Fnd_Test_Assert(Fnd_Incl_RelationTarget($class_t; $name_t)=""; "a storage attribute is not a relation")
Fnd_Test_Assert(Fnd_Incl_RelationTarget("NoSuchDataClass"; "anything")=""; "an unknown dataclass has no relations")
Fnd_Test_Assert(Fnd_Incl_ToManyNames("NoSuchDataClass").length=0; "an unknown dataclass has no relation names")

If ($toMany_t="")
	// Foundation's own catalog has no relations: these run in a host that has some

Else
	$result_t:=Fnd_Incl_RelationTarget($toManyClass_t; $toMany_t)
	Fnd_Test_Assert($result_t=ds[$toManyClass_t][$toMany_t].relatedDataClass; $toManyClass_t+"."+$toMany_t+" should lead to "+ds[$toManyClass_t][$toMany_t].relatedDataClass+" but gives \""+$result_t+"\"")
	Fnd_Test_Assert(Fnd_Incl_RelationTarget($toManyClass_t; " "+$toMany_t+" ")=$result_t; "spaces around a path are ignored")

	$names_c:=Fnd_Incl_ToManyNames($toManyClass_t)
	Fnd_Test_Assert($names_c.indexOf($toMany_t)>=0; $toMany_t+" should be among "+$toManyClass_t+"'s one-to-many names: "+$names_c.join(", "))

	// A path to one record is not a list
	$class_t:=ds[$toManyClass_t][$toMany_t].relatedDataClass
	For each ($name_t; ds[$class_t])
		Case of
			: (ds[$class_t][$name_t].kind="relatedEntity")
				$toOne_t:=$name_t
			: (ds[$class_t][$name_t].kind="relatedEntities")
				$secondHop_t:=$name_t
		End case
	End for each

	If ($toOne_t#"")
		Fnd_Test_Assert(Fnd_Incl_RelationTarget($class_t; $toOne_t)=""; $class_t+"."+$toOne_t+" leads to one record, not a list")
		Fnd_Test_Assert(Fnd_Incl_RelationTarget($toManyClass_t; $toMany_t+"."+$toOne_t)=ds[$class_t][$toOne_t].relatedDataClass; "a path that crosses to many and then to one is a list")
	End if

	If ($secondHop_t#"")
		Fnd_Test_Assert(Fnd_Incl_RelationTarget($toManyClass_t; $toMany_t+"."+$secondHop_t)=ds[$class_t][$secondHop_t].relatedDataClass; "a path across two one-to-many relations leads to the second's dataclass")
	End if
End if

//MARK:- Fnd_Incl_OpenMode

If ($textAttribute_t#"")
	ARRAY TEXT($formNames_at; 0)
	$tablePtr:=Table($tableNum_i)  // A local pointer: compiled, FORM GET NAMES finds nothing through Table(...)->
	FORM GET NAMES($tablePtr->; $formNames_at; Fnd_IO_InputFormName; *)
	$hasForm_b:=(Size of array($formNames_at)>0)
	
	$state_o:=New object("tableNum"; $tableNum_i; "selfJoin"; False; "options"; New object)
	$result_t:=Fnd_Incl_OpenMode($state_o)
	Fnd_Test_Assert($result_t=Choose($hasForm_b; "process"; "none"); "unset, outside a transaction, rows open in a process when the table has an input form, but gave "+$result_t)
	
	START TRANSACTION
	$result_t:=Fnd_Incl_OpenMode($state_o)
	CANCEL TRANSACTION
	Fnd_Test_Assert($result_t=Choose($hasForm_b; "modal"; "none"); "unset, inside a transaction, rows open modally, but gave "+$result_t)
	
	$state_o.options.open:="modal"
	$result_t:=Fnd_Incl_OpenMode($state_o)
	Fnd_Test_Assert($result_t=Choose($hasForm_b; "modal"; "none"); "open \"modal\" gives modal, but gave "+$result_t)
	
	$state_o.options.open:="none"
	Fnd_Test_Assert(Fnd_Incl_OpenMode($state_o)="none"; "open \"none\" makes a list inert")
	
	$state_o.options.open:="process"
	$state_o.selfJoin:=True
	Fnd_Test_Assert(Fnd_Incl_OpenMode($state_o)="none"; "a self-join is inert whatever its open option")
End if 

//MARK:- Fnd_Incl_List outside a form

Fnd_Test_Assert(Fnd_Incl_List("Anything")=Null; "no list is attached outside a form")

//MARK:- Fnd_Incl_FilterOperators and Fnd_Incl_FilterLabel

Fnd_Test_Assert(Fnd_Incl_FilterOperators(Is text).join(",")="contains,startsWith,is,isNot"; "text operators are "+Fnd_Incl_FilterOperators(Is text).join(","))
Fnd_Test_Assert(Fnd_Incl_FilterOperators(Is alpha field)[0]="contains"; "alpha defaults to contains")
Fnd_Test_Assert(Fnd_Incl_FilterOperators(Is longint).join(",")="=,#,>,>=,<,<="; "number operators are "+Fnd_Incl_FilterOperators(Is longint).join(","))
Fnd_Test_Assert(Fnd_Incl_FilterOperators(Is real).length=6; "a real has the number operators")
Fnd_Test_Assert(Fnd_Incl_FilterOperators(Is date).join(",")="on,before,after,notOn"; "date operators are "+Fnd_Incl_FilterOperators(Is date).join(","))
Fnd_Test_Assert(Fnd_Incl_FilterOperators(Is boolean).join(",")="true,false"; "boolean operators are "+Fnd_Incl_FilterOperators(Is boolean).join(","))
Fnd_Test_Assert(Fnd_Incl_FilterOperators(Is time).length=0; "a time column has no filter")
Fnd_Test_Assert(Fnd_Incl_FilterOperators(Is picture).length=0; "a picture column has no filter")

Fnd_Test_Assert(Fnd_Incl_FilterLabel("#")="≠"; "# shows as ≠, not "+Fnd_Incl_FilterLabel("#"))
Fnd_Test_Assert(Fnd_Incl_FilterLabel(">=")="≥"; ">= shows as ≥")
Fnd_Test_Assert(Fnd_Incl_FilterLabel("=")="="; "= shows as itself")
For each ($name_t; New collection("contains"; "startsWith"; "is"; "isNot"; "on"; "before"; "after"; "notOn"; "true"; "false"))
	Fnd_Test_Assert(Fnd_Incl_FilterLabel($name_t)#""; "the "+$name_t+" operator has a label from Fnd_Find's strings")
End for each

//MARK:- Fnd_Incl_FilterQuery

Fnd_Test_Assert(Fnd_Incl_FilterQuery(Null)=Null; "no filter, no query")

$filter_o:=New object("field"; "name"; "type"; Is text; "operator"; "contains"; "value"; "")
Fnd_Test_Assert(Fnd_Incl_FilterQuery($filter_o)=Null; "empty text applies nothing")
$filter_o.value:="ab"
$query_o:=Fnd_Incl_FilterQuery($filter_o)
Fnd_Test_Assert(($query_o.query="name = :1") && ($query_o.value="@ab@"); "contains is = with @ both sides: "+JSON Stringify($query_o))
$filter_o.operator:="startsWith"
Fnd_Test_Assert(Fnd_Incl_FilterQuery($filter_o).value="ab@"; "starts with puts @ after")
$filter_o.operator:="is"
Fnd_Test_Assert(Fnd_Incl_FilterQuery($filter_o).value="ab"; "is has no wildcard")
$filter_o.operator:="isNot"
Fnd_Test_Assert(Fnd_Incl_FilterQuery($filter_o).query="name # :1"; "is not uses #")

$filter_o:=New object("field"; "count"; "type"; Is longint; "operator"; ">="; "value"; Null)
Fnd_Test_Assert(Fnd_Incl_FilterQuery($filter_o)=Null; "a number not yet entered applies nothing")
$filter_o.value:=5
$query_o:=Fnd_Incl_FilterQuery($filter_o)
Fnd_Test_Assert(($query_o.query="count >= :1") && ($query_o.value=5); "number >= : "+JSON Stringify($query_o))
$filter_o.value:=0
Fnd_Test_Assert(Fnd_Incl_FilterQuery($filter_o).value=0; "zero, once entered, is a value")
$filter_o.operator:="contains"
Fnd_Test_Assert(Fnd_Incl_FilterQuery($filter_o)=Null; "a text operator on a number applies nothing")

$filter_o:=New object("field"; "due"; "type"; Is date; "operator"; "before"; "value"; !00-00-00!)
Fnd_Test_Assert(Fnd_Incl_FilterQuery($filter_o)=Null; "an empty date applies nothing")
$filter_o.value:=!2026-11-30!
Fnd_Test_Assert(Fnd_Incl_FilterQuery($filter_o).query="due < :1"; "before is <")
$filter_o.operator:="after"
Fnd_Test_Assert(Fnd_Incl_FilterQuery($filter_o).query="due > :1"; "after is >")
$filter_o.operator:="notOn"
Fnd_Test_Assert(Fnd_Incl_FilterQuery($filter_o).query="due # :1"; "not on is #")
$filter_o.operator:="on"
Fnd_Test_Assert(Fnd_Incl_FilterQuery($filter_o).query="due = :1"; "on is =")

$filter_o:=New object("field"; "active"; "type"; Is boolean; "operator"; "false")
$query_o:=Fnd_Incl_FilterQuery($filter_o)
Fnd_Test_Assert(($query_o.query="active = :1") && ($query_o.value=False); "boolean false: "+JSON Stringify($query_o))
$filter_o.operator:="true"
Fnd_Test_Assert(Fnd_Incl_FilterQuery($filter_o).value=True; "boolean true")

// The queries run: on a real text attribute, "is" a value finds it, and "contains" finds at least as many
If ($textAttribute_t#"")
	$class_t:=Substring($textAttribute_t; 1; Position("."; $textAttribute_t)-1)
	$name_t:=Substring($textAttribute_t; Position("."; $textAttribute_t)+1)
	$entity_e:=ds[$class_t].query($name_t+" # :1"; "").first()

	If ($entity_e#Null)
		$filter_o:=New object("field"; $name_t; "type"; Is text; "operator"; "is"; "value"; $entity_e[$name_t])
		$query_o:=Fnd_Incl_FilterQuery($filter_o)
		$found_es:=ds[$class_t].all().query($query_o.query; $query_o.value)
		Fnd_Test_Assert($found_es.length>=1; "is \""+$entity_e[$name_t]+"\" finds the row it came from")
		$filter_o.operator:="contains"
		$filter_o.value:=Substring($entity_e[$name_t]; 2; 2)
		$query_o:=Fnd_Incl_FilterQuery($filter_o)
		Fnd_Test_Assert(ds[$class_t].all().query($query_o.query; $query_o.value).length>=$found_es.length; "contains finds at least what is finds")
	End if
End if

//MARK:- Fnd_Incl_FilterBackdrop

$backdrop_pic:=Fnd_Incl_FilterBackdrop(240; 26; False)
PICTURE PROPERTIES($backdrop_pic; $width_i; $height_i)
Fnd_Test_Assert(($width_i=240) && ($height_i=26); "the light backdrop is 240x26, not "+String($width_i)+"x"+String($height_i))
$backdrop_pic:=Fnd_Incl_FilterBackdrop(612; 26; True)
PICTURE PROPERTIES($backdrop_pic; $width_i; $height_i)
Fnd_Test_Assert(($width_i=612) && ($height_i=26); "the dark backdrop is 612x26, not "+String($width_i)+"x"+String($height_i))

$start_i:=Milliseconds
For ($i; 1; 100)
	$backdrop_pic:=Fnd_Incl_FilterBackdrop(200+$i; 26; False)
End for
$elapsed_i:=Milliseconds-$start_i
Fnd_Test_Assert($elapsed_i<500; "100 backdrops take under 500 ms, not "+String($elapsed_i))

//MARK:- Fnd_Incl_LayoutPosition

$saved_c:=New collection(New object("field"; "c"); New object("field"; "b"); New object("field"; "a"))
$columns_c:=New collection(New object("fo_field"; "c"); New object("fo_field"; "a"))
Fnd_Test_Assert(Fnd_Incl_LayoutPosition($columns_c; $saved_c; "b")=2; "b goes between c and a, as saved: "+String(Fnd_Incl_LayoutPosition($columns_c; $saved_c; "b")))
Fnd_Test_Assert(Fnd_Incl_LayoutPosition($columns_c; $saved_c; "z")=3; "a column the layout does not know goes last")
Fnd_Test_Assert(Fnd_Incl_LayoutPosition($columns_c; Null; "b")=3; "with no saved layout a column goes last")
Fnd_Test_Assert(Fnd_Incl_LayoutPosition(New collection; $saved_c; "a")=1; "the first column goes first")
$columns_c:=New collection(New object("fo_field"; "c"); New object("fo_field"; "z"))
Fnd_Test_Assert(Fnd_Incl_LayoutPosition($columns_c; $saved_c; "a")=2; "a saved column goes before ones the layout does not know")
$columns_c:=New collection(New object("fo_field"; "b"))
Fnd_Test_Assert(Fnd_Incl_LayoutPosition($columns_c; $saved_c; "c")=1; "c goes before b, as saved")

//MARK:- the layout preference's round trip

$name_t:="Fnd_Incl Test_Fnd_Incl round trip"
Fnd_Pref_SetObject($name_t; New object("columns"; New collection(New object("field"; "last_name"; "width"; 123)); "sortBy"; "last_name desc"); Fnd_Pref_Local)
$state_o:=Fnd_Pref_GetObject($name_t; Null)
Fnd_Test_Assert($state_o#Null; "the saved layout reads back")
If ($state_o#Null)
	Fnd_Test_Assert(($state_o.columns[0].field="last_name") && ($state_o.columns[0].width=123); "its column reads back: "+JSON Stringify($state_o.columns))
	Fnd_Test_Assert($state_o.sortBy="last_name desc"; "its sort reads back: "+String($state_o.sortBy))
End if
Fnd_Pref_Remove($name_t; Fnd_Pref_Local)
Fnd_Test_Assert(Fnd_Pref_GetObject($name_t; Null)=Null; "a layout never saved reads as Null, so Attach keeps orderBy")

//MARK:- Fnd_Incl_Callback

Fnd_Test_Assert(Fnd_Incl_Callback(""; New object)=True; "no callback named lets the action go")

//MARK:- Fnd_Incl_SaveEntity

// A new row with an existing row's key: the database refuses it, which must come back as
//   a failed status, not a 4D error dialog. Nothing is saved.
If ($textAttribute_t#"")
	$class_t:=Substring($textAttribute_t; 1; Position("."; $textAttribute_t)-1)
	$entity_e:=ds[$class_t].all().first()
	If ($entity_e#Null)
		$found_es:=ds[$class_t].new()  // An entity, despite the suffix
		$found_es[ds[$class_t].getInfo().primaryKey]:=$entity_e.getKey()
		$query_o:=Fnd_Incl_SaveEntity($found_es)
		Fnd_Test_Assert($query_o#Null; "a refused save returns a status")
		If ($query_o#Null)
			Fnd_Test_Assert(Not(Bool($query_o.success)); "a duplicate key does not save: "+JSON Stringify($query_o))
			Fnd_Test_Assert(String($query_o.statusText)#""; "the status says why")
		End if
	End if
End if

//MARK:- done

Fnd_Test_End
