//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Out

// Characterisation tests for the Fnd_Out module — pin down what the code
// does today, not what it should do. Run from the IDE, or headlessly
// through Fnd_FCS_TestRunner.

// Written for FND-70. FND-69 fixed the Fnd_Out defects this file originally
// pinned as "current behaviour, will change"; those assertions now assert
// the fixed behaviour and the tag is gone.

// This catalog has one table, Fnd_Pref (ID, Owner, Name, Type, Value), and
// no relations, so the relation-chain forms of AddField/fieldType cannot be
// exercised against a real dataclass here. Fnd_Out_fieldName never touches
// ds — it only splits the string it is given — so it is still tested with a
// synthetic dotted path.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

var $result_t; $oldHandler_t; $pkFieldName_t : Text
var $field_ptr : Pointer
var $shown_b : Boolean
var $savedWindow_i; $savedProcess_i : Integer
var $column_o; $lastColumn_o; $candidate_o; $state_o; $savedDefinition_o : Object
var $columns_c; $candidates_c; $items_c : Collection
var $pkVisibleCount_i; $primaryKeyFieldNumber_i; $fieldOccurrences_i : Integer
var $headerIndex_i; $formulaIndex_i; $currentIndex_i : Integer
var $probeResult_v : Variant
var $pkListed_b; $formulaListed_b; $nameVisible_b; $valuePresent_b; $nameStillPresent_b; $valueVisible_b : Boolean
var $headerFound_b; $headerAddedAsColumn_b : Boolean
var $i_i; $vAlign_i : Integer
var $savedListWindows_c : Collection
var $fitWidths_o : Object
var $fitPlan_c; $fitted_c : Collection
var $remaining_i : Integer
var $plan_c; $roundTripColumns_c : Collection
var $spareColumns_c : Collection  // Fnd_Out_SpareWidthTarget
var $spareTarget_t : Text

// FND-72 programmed defaults
var $merged_o; $savedAppearance_o; $appearanceFolderDevConfig_o : Object
var $appearanceFolder_folder : 4D.Folder

// FND-72 Phase B1
var $scratchFolder_folder; $standardFolder_folder : 4D.Folder
var $defaults_o; $devConfig_o; $status_o; $found_o; $standardEntry_o; $builtInEntry_o; $sharedEntry_o : Object
var $layouts_c; $formulaOccurrences_c : Collection
var $nameOffered_b; $valueOffered_b; $ownerOffered_b : Boolean
var $formulaOccurrenceCount_i; $layoutIndex_i : Integer

// FND-72 Phase B2
var $plan_c; $devPlan_c : Collection
var $row_o; $collapsedInput_o : Object
var $headerRowCount_i : Integer
var $disclosureRowCount_i; $checkboxRowCount_i; $offerRowCount_i : Integer

// FND-72 JSON subform variant (comparison)
var $jsonForm_o; $jsonObjects_o; $checkboxObject_o : Object
var $jsonObjectCount_i; $jsonExpectedHeight_i : Integer

// FND-82 list font
var $fontSavedName_t; $fontSavedStandard_t; $fontSystem_t : Text
var $fontChoice_o : Object

// FND-81 search box
var $savedSearchFields_c; $searchTypes_c : Collection
var $searchText_t; $searchOwner_t; $searchDayPosition_t; $searchMonthPosition_t; $searchSavedHint_t; $searchSavedTooltip_t : Text
var $searchYear_i; $searchMonth_i; $searchDay_i; $searchDaysInMonth_i; $searchFirst_i; $searchSecond_i; $searchSavedTable_i : Integer
var $searchPointer_ptr : Pointer
var $searchExpected_d; $searchActual_d : Date
var $searchEntity_e : cs.Fnd_PrefEntity
var $searchResult_es; $searchDataClass_o; $searchStatus_o; $searchRow_o : Object
var $searchSaved_b : Boolean

// ORDA optimization context
var $contextLabel_t : Text
var $contextSelection_es : Object

Fnd_Out_Init

//MARK:- Active, per process

Fnd_Out_Active(False)
Fnd_Test_Assert(Not(Fnd_Out_Active); "deactivated should read back False")

Fnd_Out_Active(True)
Fnd_Test_Assert(Fnd_Out_Active; "activating should read back True")
$result_t:=Fnd_Out_Info("state")
Fnd_Test_Assert($result_t="active"; "Info(\"state\") should say \"active\" but gave \""+$result_t+"\"")

Fnd_Out_Active(False)
Fnd_Test_Assert(Not(Fnd_Out_Active); "deactivating should read back False")
$result_t:=Fnd_Out_Info("state")
Fnd_Test_Assert($result_t="inactive"; "Info(\"state\") should say \"inactive\" but gave \""+$result_t+"\"")

//MARK:- Info, module labels

$result_t:=Fnd_Out_Info("version")
Fnd_Test_Assert($result_t="6.1"; "the version should be \"6.1\" but is \""+$result_t+"\"")

$result_t:=Fnd_Out_Info("name")
Fnd_Test_Assert($result_t="Foundation Output"; "the name should be \"Foundation Output\" but is \""+$result_t+"\"")

$result_t:=Fnd_Out_Info("something else")
Fnd_Test_Assert($result_t="Fnd_LabelNotRecognized"; "an unknown label should say so but gave \""+$result_t+"\"")

//MARK:- Info, activity counters

Fnd_Out_Active(False)
$result_t:=Fnd_Out_Info("highlighted")
Fnd_Test_Assert($result_t="-1"; "highlighted while inactive should be \"-1\" but gave \""+$result_t+"\"")
$result_t:=Fnd_Out_Info("inSelection")
Fnd_Test_Assert($result_t="-1"; "inSelection while inactive should be \"-1\" but gave \""+$result_t+"\"")
$result_t:=Fnd_Out_Info("inTable")
Fnd_Test_Assert($result_t="-1"; "inTable while inactive should be \"-1\" but gave \""+$result_t+"\"")

Fnd_Out_Active(True)

// Headless: no Fnd_Out form is open, so Form is Null and every counter falls
//   into the "-2" branch — never "-3" — whatever the real record counts are.
$result_t:=Fnd_Out_Info("highlighted")
Fnd_Test_Assert($result_t="-2"; "highlighted while active with no form open should be \"-2\" but gave \""+$result_t+"\"")
$result_t:=Fnd_Out_Info("inSelection")
Fnd_Test_Assert($result_t="-2"; "inSelection while active with no form open should be \"-2\" but gave \""+$result_t+"\"")
$result_t:=Fnd_Out_Info("inTable")
Fnd_Test_Assert($result_t="-2"; "inTable while active with no form open should be \"-2\" but gave \""+$result_t+"\"")

Fnd_Out_Active(False)

//MARK:- AddField, form 1: field pointer

// Fnd.out.currentTable defaults to whatever Fnd_Gen_CurrentTable resolves
//   to, which is 0 headless (no form, no trigger). Pin it explicitly to
//   Fnd_Pref so AddField and fieldType have a real dataclass to resolve
//   against, and start with an empty column list.
Fnd.out.currentTable:=Table(->[Fnd_Pref])
Fnd.out.recordIDField:=Fnd_Out_getPrimaryKey(Fnd.out.currentTable)
Fnd.out.lbox:=New object("columns"; New collection)

$field_ptr:=->[Fnd_Pref]Owner
Fnd_Out_AddField($field_ptr; 80; "Owner header"; Align left; ""; False)

$columns_c:=Fnd.out.lbox.columns
// AddField auto-inserts the primary key as column 0 the first time it runs,
//   so the field just added is the last entry, not the only one.
$lastColumn_o:=$columns_c[$columns_c.length-1]

Fnd_Test_Assert($columns_c.length=2; "the first real AddField call should leave two columns (the auto ID plus this one) but gave "+String($columns_c.length))
Fnd_Test_Assert($lastColumn_o.fo_field="Owner"; "fo_field should be the pointer's own field name \"Owner\" but is \""+$lastColumn_o.fo_field+"\"")
Fnd_Test_Assert($lastColumn_o.fo_type=Type($field_ptr->); "fo_type should be the pointer's actual field type")
Fnd_Test_Assert($lastColumn_o.fo_maxWidth=32000; "fo_maxWidth should default to 32000 when not supplied but gave "+String($lastColumn_o.fo_maxWidth))
Fnd_Test_Assert(Not($lastColumn_o.fo_visible); "fo_visible False on a non-PK column, supplied via the trailing parameter, should be honoured but gave "+String($lastColumn_o.fo_visible))

//MARK:- AddField, form 2: text path

Fnd_Out_AddField("Value")
$columns_c:=Fnd.out.lbox.columns
$lastColumn_o:=$columns_c[$columns_c.length-1]

Fnd_Test_Assert($lastColumn_o.fo_field="Value"; "fo_field should be the path stored verbatim, \"Value\", but is \""+$lastColumn_o.fo_field+"\"")
Fnd_Test_Assert($lastColumn_o.fo_type=Fnd_Out_fieldType("Value"); "fo_type should agree with what Fnd_Out_fieldType gives for the same path")

//MARK:- AddField, form 2 with a "Formula: " prefixed path

// AddField never strips the "Formula: " prefix itself — that happens in
//   Fnd_Out_FormMethod's On Load handling, which needs an open form and so
//   is not exercised here (see the host-only section below).
Fnd_Out_AddField("Formula: This.total"; 80)
$columns_c:=Fnd.out.lbox.columns
$lastColumn_o:=$columns_c[$columns_c.length-1]
Fnd_Test_Assert($lastColumn_o.fo_field="Formula: This.total"; "an already-canonical \"Formula: \" fo_field should be stored unchanged but is \""+$lastColumn_o.fo_field+"\"")

// AddField normalises "Formula:" with or without a following space, trimming
//   any surrounding whitespace on the remainder, to exactly "Formula: "+the
//   trimmed remainder.
Fnd_Out_AddField("Formula:x")
$columns_c:=Fnd.out.lbox.columns
$lastColumn_o:=$columns_c[$columns_c.length-1]
Fnd_Test_Assert($lastColumn_o.fo_field="Formula: x"; "\"Formula:x\" (no space) should normalise to \"Formula: x\" but gave \""+$lastColumn_o.fo_field+"\"")

Fnd_Out_AddField("Formula:   x  ")
$columns_c:=Fnd.out.lbox.columns
$lastColumn_o:=$columns_c[$columns_c.length-1]
Fnd_Test_Assert($lastColumn_o.fo_field="Formula: x"; "\"Formula:   x  \" should normalise to \"Formula: x\" but gave \""+$lastColumn_o.fo_field+"\"")

//MARK:- AddField, form 3: object, with fo_type given explicitly

$column_o:=New object("fo_field"; "Formula: This.count"; "fo_type"; Is text; "fo_maxWidth"; 250)
Fnd_Out_AddField($column_o)
$columns_c:=Fnd.out.lbox.columns
$lastColumn_o:=$columns_c[$columns_c.length-1]
Fnd_Test_Assert($lastColumn_o.fo_field="Formula: This.count"; "the object form should also store fo_field verbatim but is \""+$lastColumn_o.fo_field+"\"")
Fnd_Test_Assert($lastColumn_o.fo_type=Is text; "the object form should honour an explicit fo_type rather than deriving one")
Fnd_Test_Assert($lastColumn_o.fo_maxWidth=250; "fo_maxWidth supplied via the object form should be honoured but gave "+String($lastColumn_o.fo_maxWidth))

//MARK:- Fnd_Grid_ColumnObjectName

$result_t:=Fnd_Grid_ColumnObjectName("contact.reversedFullName()")
Fnd_Test_Assert($result_t="contact_reversedFullName()"; "every \".\" should become \"_\" but gave \""+$result_t+"\"")

$result_t:=Fnd_Grid_ColumnObjectName("Name")
Fnd_Test_Assert($result_t="Name"; "a plain name with no dots should come back unchanged but gave \""+$result_t+"\"")

//MARK:- Fnd_Out_fieldType

$field_ptr:=->[Fnd_Pref]Name
Fnd_Test_Assert(Fnd_Out_fieldType($field_ptr)=Type($field_ptr->); "a field pointer should give the pointer's own type")
Fnd_Test_Assert(Fnd_Out_fieldType("Value")=ds["Fnd_Pref"]["Value"].fieldType; "a bare field name should resolve through the current dataclass")

// A "Formula: " path or a method()-shaped path is never a datastore field
//   path, so Fnd_Out_fieldType no longer tries to resolve either as an
//   attribute - both give Is text without ever touching ds.
Fnd_Test_Assert(Fnd_Out_fieldType("Formula: x")=Is text; "a \"Formula: \" path should give Is text but gave "+String(Fnd_Out_fieldType("Formula: x")))
Fnd_Test_Assert(Fnd_Out_fieldType("Method()")=Is text; "a method()-shaped path should give Is text but gave "+String(Fnd_Out_fieldType("Method()")))

// A path that looks like a field name but isn't one still reaches
//   ds[dataclass][name], which gives Null for an unknown attribute rather
//   than raising - guarded anyway, per the project's ON ERR CALL convention
//   (Try/Catch is unavailable on the 20 LTS floor), since that is not
//   documented to be safe.
$oldHandler_t:=Method called on error
ON ERR CALL("Fnd_Gen_SilentError")
$probeResult_v:=Fnd_Out_fieldType("NoSuchField")
ON ERR CALL($oldHandler_t)
Fnd_Test_Assert($probeResult_v=Is text; "a path that doesn't resolve to a real attribute should give Is text, not Null.fieldType (0), but gave "+String($probeResult_v))

//MARK:- Fnd_Out_fieldName

$result_t:=Fnd_Out_fieldName("Name")
Fnd_Test_Assert($result_t="Name"; "a plain field name should come back unchanged but gave \""+$result_t+"\"")

// No relation exists in this catalog to build a real dotted path, but
//   fieldName never touches ds — it only splits the string — so a
//   synthetic path still pins the behaviour: the last segment is the header.
$result_t:=Fnd_Out_fieldName("Invoice.Customer.FirstName")
Fnd_Test_Assert($result_t="FirstName"; "a dotted path should give its last segment but gave \""+$result_t+"\"")

//MARK:- Fnd_Out_getPrimaryKey

$primaryKeyFieldNumber_i:=Fnd_Out_getPrimaryKey(Table(->[Fnd_Pref]))
Fnd_Test_Assert($primaryKeyFieldNumber_i=ds["Fnd_Pref"]["ID"].fieldNumber; "getPrimaryKey should return Fnd_Pref's actual primary key field number")
Fnd_Test_Assert(ds["Fnd_Pref"].getInfo().primaryKey="ID"; "the primary key attribute itself should be \"ID\" but is \""+ds["Fnd_Pref"].getInfo().primaryKey+"\"")

//MARK:- Fnd_Out_PickOutputColumns

// No Form.* or FORM reference anywhere in its source, so it runs headless.
Fnd.out.lbox:=New object("columns"; New collection)
Fnd_Out_PickOutputColumns

$columns_c:=Fnd.out.lbox.columns
Fnd_Test_Assert($columns_c.length<=Fnd.out.maxColumns; "PickOutputColumns should never exceed maxColumns ("+String(Fnd.out.maxColumns)+") but picked "+String($columns_c.length))

// AddField auto-inserts the PK as an invisible column 0 the first time it
//   runs — including here, since PickOutputColumns calls it — so the PK
//   check has to look only at the visible columns actually picked.
$pkFieldName_t:=Field name(Field(Fnd.out.currentTable; Fnd.out.recordIDField))
$pkVisibleCount_i:=0
For each ($column_o; $columns_c)

	If (($column_o.fo_field=$pkFieldName_t) && ($column_o.fo_visible))
		$pkVisibleCount_i:=$pkVisibleCount_i+1
	End if

End for each

Fnd_Test_Assert($pkVisibleCount_i=0; "the primary key field should not be among the visible columns PickOutputColumns picked")

//MARK:- View Options: Fnd_Out_CandidateColumns

// [Fnd_Pref] has no relations, so this only exercises the direct-attribute
//   half of the candidate walk - the relation walk can't be
//   pinned down against this catalog.
Fnd.out.lbox:=New object("columns"; New collection)
$candidates_c:=Fnd_Out_CandidateColumns(Fnd.out.currentTable)

$fieldOccurrences_i:=0
$pkListed_b:=False
For each ($candidate_o; $candidates_c)

	If ($candidate_o.fo_field="Value")
		$fieldOccurrences_i:=$fieldOccurrences_i+1
	End if

	If ($candidate_o.fo_field=$pkFieldName_t)
		$pkListed_b:=True
	End if

End for each

Fnd_Test_Assert($fieldOccurrences_i=1; "\"Value\" should appear exactly once among the candidates but appeared "+String($fieldOccurrences_i)+" times")
Fnd_Test_Assert(Not($pkListed_b); "the primary key ("+$pkFieldName_t+") should be excluded from the candidate list")

// A "Formula: " column the host already defined is listed - and only
//   listed, never invented by the candidate walk itself.
Fnd.out.lbox:=New object("columns"; New collection)
Fnd_Out_AddField(New object(\
"fo_field"; "Formula: Uppercase(This.Name)"; \
"fo_title"; "Upper Name"; \
"fo_type"; Is text; \
"fo_visible"; True))

$candidates_c:=Fnd_Out_CandidateColumns(Fnd.out.currentTable)
$formulaListed_b:=False
For each ($candidate_o; $candidates_c)

	If ($candidate_o.fo_field="Formula: Uppercase(This.Name)")
		$formulaListed_b:=True
		Fnd_Test_Assert($candidate_o.fo_visible; "the pre-defined Formula: column should be listed as visible, matching the column it mirrors")
	End if

End for each

Fnd_Test_Assert($formulaListed_b; "a pre-defined Formula: column should appear in the candidate list")

// FND-72: a folded-in Formula: column is a calculation on the table itself,
//   so it files under the own block, behind that block's header row - block
//   headers aren't real columns, and this is the one block this catalog (no
//   relations) can exercise.
$headerFound_b:=False
$headerIndex_i:=-1
$formulaIndex_i:=-1
For ($currentIndex_i; 0; $candidates_c.length-1)

	$candidate_o:=$candidates_c[$currentIndex_i]

	If ($candidate_o.isHeader) && ($candidate_o.group="~own~")
		$headerFound_b:=True
		$headerIndex_i:=$currentIndex_i
	End if

	If ($candidate_o.fo_field="Formula: Uppercase(This.Name)")
		$formulaIndex_i:=$currentIndex_i
	End if

End for

Fnd_Test_Assert($headerFound_b; "the own block's header row should precede a folded-in Formula: column")
Fnd_Test_Assert(($headerIndex_i>=0) & ($formulaIndex_i>$headerIndex_i); "the header row should come before the Formula: column it introduces")

// Applying this candidate list (headers included) must never add a header
//   row as a real column - it carries no fo_field to match or invent one from.
Fnd_Out_ApplyViewOptions($candidates_c)
$headerAddedAsColumn_b:=False
For each ($column_o; Fnd.out.lbox.columns)
	If ($column_o.fo_field="")
		$headerAddedAsColumn_b:=True
	End if
End for each
Fnd_Test_Assert(Not($headerAddedAsColumn_b); "Fnd_Out_ApplyViewOptions must never add a header row as a real column")

//MARK:- View Options: Custom Columns block (FND-72)

// A formula the user added files under "~custom~": a header "Custom Columns"
//   after the own block, its row carrying isUser, and no offer rule hides it.
//   The table's definition file is put back afterwards.
Fnd.out.currentTable:=Table(->[Fnd_Pref])
Fnd.out.lbox:=New object("columns"; New collection)
$savedDefinition_o:=Fnd_Out_PrefRead(Table(->[Fnd_Pref]))
Fnd_Out_PrefWrite(Table(->[Fnd_Pref]); New object("formulas"; New collection(New object("formula"; "Uppercase(This.Name)"; "title"; "Upper Name"; "type"; Is text; "source"; "Uppercase([Fnd_Pref]Name)"))))
Fnd.out.devConfig:=New object("Fnd_Pref"; New object("offer"; New object("hide"; New collection("Formula: Uppercase(This.Name)"); "only"; New collection("Name")); "formulas"; New collection; "builtInLayouts"; New collection; "appearance"; New object))

$candidates_c:=Fnd_Out_CandidateColumns(Fnd.out.currentTable)
$found_o:=$candidates_c.query("fo_field = :1"; "Formula: Uppercase(This.Name)").first()
Fnd_Test_Assert($found_o#Null; "a user formula should be a candidate even when an offer rule names it")
Fnd_Test_Assert(String($found_o.group)="~custom~"; "a user formula should carry block ~custom~ but has \""+String($found_o.group)+"\"")
Fnd_Test_Assert(Bool($found_o.isUser) && Bool($found_o.isFormula); "a user formula should be isUser and isFormula")
Fnd_Test_Assert($found_o.source="Uppercase([Fnd_Pref]Name)"; "a user formula should keep its source")

$headerIndex_i:=-1
$formulaIndex_i:=-1
$currentIndex_i:=-1
For ($i_i; 0; $candidates_c.length-1)
	$candidate_o:=$candidates_c[$i_i]
	If ($candidate_o.isHeader) && ($candidate_o.group="~own~")
		$currentIndex_i:=$i_i
	End if
	If ($candidate_o.isHeader) && ($candidate_o.group="~custom~")
		$headerIndex_i:=$i_i
		Fnd_Test_Assert($candidate_o.fo_title="Custom Columns"; "the custom header should read Custom Columns but reads "+$candidate_o.fo_title)
	End if
	If ($candidate_o.fo_field="Formula: Uppercase(This.Name)")
		$formulaIndex_i:=$i_i
	End if
End for
Fnd_Test_Assert(($currentIndex_i>=0) && ($headerIndex_i>$currentIndex_i); "the Custom Columns header should follow the own block's")
Fnd_Test_Assert($formulaIndex_i=($headerIndex_i+1); "the user formula should sit directly under the Custom Columns header")
Fnd_Test_Assert($candidates_c.query("group = :1 AND isHeader = :2"; "~own~"; False).query("fo_field = :1"; "Formula: Uppercase(This.Name)").length=0; "the own block should not also list the user formula")

Fnd_Out_PrefWrite(Table(->[Fnd_Pref]); $savedDefinition_o)
Fnd.out.devConfig:=New object
$candidates_c:=Fnd_Out_CandidateColumns(Fnd.out.currentTable)
Fnd_Test_Assert($candidates_c.query("group = :1"; "~custom~").length=0; "with no user formula there should be no Custom Columns block")

//MARK:- View Options: Fnd_Out_ApplyViewOptions

// Headless: no Form, no live listbox - the host-only application of the
//   result (OBJECT SET VISIBLE / Fnd_Grid_InsertColumn) is Fnd_Out_ViewOptionsToListBox,
//   covered in FPS.
Fnd.out.lbox:=New object("columns"; New collection)
$candidates_c:=Fnd_Out_CandidateColumns(Fnd.out.currentTable)

For each ($candidate_o; $candidates_c)
	$candidate_o.fo_visible:=($candidate_o.fo_field="Name")
End for each

Fnd_Out_ApplyViewOptions($candidates_c)
$columns_c:=Fnd.out.lbox.columns

$nameVisible_b:=False
$valuePresent_b:=False
For each ($column_o; $columns_c)

	If ($column_o.fo_field="Name")
		$nameVisible_b:=$column_o.fo_visible
	End if

	If ($column_o.fo_field="Value")
		$valuePresent_b:=True
	End if

End for each

Fnd_Test_Assert($nameVisible_b; "a checked candidate with no existing column should be added, visible, through AddField")
Fnd_Test_Assert(Not($valuePresent_b); "an unchecked candidate with no existing column should never be added")

// Toggling an existing column off leaves it in place, just not visible -
//   ApplyViewOptions never removes a column.
For each ($candidate_o; $candidates_c)
	$candidate_o.fo_visible:=($candidate_o.fo_field="Value")  // uncheck Name, check Value
End for each

Fnd_Out_ApplyViewOptions($candidates_c)
$columns_c:=Fnd.out.lbox.columns

$nameStillPresent_b:=False
$nameVisible_b:=True
$valueVisible_b:=False
For each ($column_o; $columns_c)

	If ($column_o.fo_field="Name")
		$nameStillPresent_b:=True
		$nameVisible_b:=$column_o.fo_visible
	End if

	If ($column_o.fo_field="Value")
		$valueVisible_b:=$column_o.fo_visible
	End if

End for each

Fnd_Test_Assert($nameStillPresent_b; "toggling an existing column off should leave it in Fnd.out.lbox.columns, not remove it")
Fnd_Test_Assert(Not($nameVisible_b); "an existing column unchecked in the candidates should have fo_visible toggled off")
Fnd_Test_Assert($valueVisible_b; "a candidate checked on a later apply should be added visible")

//MARK:- View Options: Storage.Fnd.Out registry (FND-72)

Fnd_Test_Assert(Storage.Fnd.Out#Null; "Fnd_Out_Init should create Storage.Fnd.Out")
Fnd_Test_Assert(Storage.Fnd.Out.paletteWindow=Num(Storage.Fnd.Out.paletteWindow); "Storage.Fnd.Out.paletteWindow should be present and numeric")
Fnd_Test_Assert(Storage.Fnd.Out.paletteProcess=Num(Storage.Fnd.Out.paletteProcess); "Storage.Fnd.Out.paletteProcess should be present and numeric")
Fnd_Test_Assert(Storage.Fnd.Out.frontWindow=Num(Storage.Fnd.Out.frontWindow); "Storage.Fnd.Out.frontWindow should be present and numeric")
Fnd_Test_Assert(Value type(Storage.Fnd.Out.frontTable)=Is text; "Storage.Fnd.Out.frontTable should be present and Text")
Fnd_Test_Assert(Value type(Storage.Fnd.Out.listWindows)=Is collection; "Storage.Fnd.Out.listWindows should be present and a Collection")

//MARK:- View Options: Fnd_Out_PaletteIsOpen clears a stale registry (FND-72)

$savedWindow_i:=Storage.Fnd.Out.paletteWindow
$savedProcess_i:=Storage.Fnd.Out.paletteProcess
Use (Storage.Fnd.Out)
	Storage.Fnd.Out.paletteWindow:=0
	Storage.Fnd.Out.paletteProcess:=32000
End use
Fnd_Test_Assert(Not(Fnd_Out_PaletteIsOpen); "a dead process number with no window should read as not open")
Fnd_Test_Assert((Storage.Fnd.Out.paletteWindow=0) && (Storage.Fnd.Out.paletteProcess=0); "the stale registry should read 0/0 afterwards")
Use (Storage.Fnd.Out)
	Storage.Fnd.Out.paletteWindow:=987654
	Storage.Fnd.Out.paletteProcess:=32000
End use
Fnd_Test_Assert(Not(Fnd_Out_PaletteIsOpen); "a dead process with a window number should read as not open")
Fnd_Test_Assert((Storage.Fnd.Out.paletteWindow=0) && (Storage.Fnd.Out.paletteProcess=0); "the stale window and process should be cleared")
Use (Storage.Fnd.Out)
	Storage.Fnd.Out.paletteWindow:=$savedWindow_i
	Storage.Fnd.Out.paletteProcess:=$savedProcess_i
End use

//MARK:- View Options: list window registry and palette hide rule (FND-72)

$savedWindow_i:=Storage.Fnd.Out.paletteWindow
$savedListWindows_c:=Storage.Fnd.Out.listWindows.copy()
Use (Storage.Fnd.Out)
	Storage.Fnd.Out.listWindows.clear()
	Storage.Fnd.Out.paletteWindow:=555001
End use

$remaining_i:=Fnd_Out_ListWindowRegister(910001; True)
$remaining_i:=Fnd_Out_ListWindowRegister(910002; True)
Fnd_Test_Assert($remaining_i=2; "two registered lists should count 2 but gave "+String($remaining_i))
Fnd_Test_Assert(Not(Fnd_Out_PaletteShouldHide(910001; 0)); "a registered list in front should not hide the palette")
Fnd_Test_Assert(Fnd_Out_PaletteShouldHide(910003; 0); "an unregistered window in front should hide the palette")
Fnd_Test_Assert(Not(Fnd_Out_PaletteShouldHide(555001; 0)); "the palette itself in front should not hide it")

$remaining_i:=Fnd_Out_ListWindowRegister(910001; False)
Fnd_Test_Assert($remaining_i=1; "closing one of two lists should leave 1 but left "+String($remaining_i))
Fnd_Test_Assert(Not(Fnd_Out_PaletteShouldHide(910001; 910001)); "a list that is closing, already deregistered, should not hide the palette")
Fnd_Test_Assert(Fnd_Out_PaletteShouldHide(910001; 0); "a deregistered window that is not our own counts as a non-list")
Fnd_Test_Assert(Not(Fnd_Out_PaletteShouldHide(910002; 910001)); "the surviving list in front should not hide the palette")

$remaining_i:=Fnd_Out_ListWindowRegister(910001; False)
Fnd_Test_Assert($remaining_i=1; "removing a window that is not listed should change nothing but left "+String($remaining_i))
$remaining_i:=Fnd_Out_ListWindowRegister(910002; False)
Fnd_Test_Assert($remaining_i=0; "closing the last list should leave 0 but left "+String($remaining_i))

Use (Storage.Fnd.Out)
	Storage.Fnd.Out.paletteWindow:=0
End use
Fnd_Test_Assert(Not(Fnd_Out_PaletteShouldHide(910003; 0)); "no palette open means nothing to hide")

Use (Storage.Fnd.Out)
	Storage.Fnd.Out.listWindows.clear()
	Storage.Fnd.Out.listWindows.combine($savedListWindows_c)
	Storage.Fnd.Out.paletteWindow:=$savedWindow_i
End use

//MARK:- View Options: Fnd_Out_ViewOptionsState (FND-72)

Fnd_Gen_CurrentTable(->[Fnd_Pref])
Fnd.out.currentTable:=Table(->[Fnd_Pref])
Fnd.out.lbox:=New object("columns"; New collection)
Fnd_Out_AddField(New object("fo_field"; "Name"; "fo_type"; Is text; "fo_visible"; True))
Fnd.out.columnFontSize:=12
Fnd.out.columnRowHeight:=2

$state_o:=Fnd_Out_ViewOptionsState

Fnd_Test_Assert($state_o.tableName="Fnd_Pref"; "the state object's tableName should be \"Fnd_Pref\" but is \""+$state_o.tableName+"\"")
Fnd_Test_Assert($state_o.layout="Standard"; "the state object's layout should default to \"Standard\" (Phase A) but is \""+$state_o.layout+"\"")
Fnd_Test_Assert(Not($state_o.edited); "the state object's edited flag should default to False (Phase A)")
Fnd_Test_Assert($state_o.textSize=12; "the state object's textSize should mirror Fnd.out.columnFontSize (12) but is "+String($state_o.textSize))
Fnd_Test_Assert($state_o.rowHeight=2; "the state object's rowHeight should mirror Fnd.out.columnRowHeight (2) but is "+String($state_o.rowHeight))
Fnd_Test_Assert($state_o.visibleColumns.indexOf("Name")>=0; "the state object's visibleColumns should include the visible \"Name\" column")

//MARK:- Fnd_Out_ViewOptionsWithDefaults / Fnd_Out_ViewOptionsLoad (FND-72 Phase B1)

$defaults_o:=Fnd_Out_ViewOptionsWithDefaults(Null)
Fnd_Test_Assert($defaults_o.layout="Standard"; "a Null state should default layout to \"Standard\" but gave \""+$defaults_o.layout+"\"")
Fnd_Test_Assert(Not($defaults_o.edited); "a Null state should default edited to False")
Fnd_Test_Assert(Value type($defaults_o.columns)=Is collection; "a Null state should default columns to a Collection")
Fnd_Test_Assert(Value type($defaults_o.visibleColumns)=Is collection; "a Null state should default visibleColumns to a Collection")
Fnd_Test_Assert(Value type($defaults_o.collapsed)=Is object; "a Null state should default collapsed to an Object")
Fnd_Test_Assert(Value type($defaults_o.layouts)=Is collection; "a Null state should default layouts to a Collection")

$defaults_o:=Fnd_Out_ViewOptionsWithDefaults(New object("layout"; "Custom"))
Fnd_Test_Assert($defaults_o.layout="Custom"; "an existing layout property should survive defaulting but gave \""+$defaults_o.layout+"\"")
Fnd_Test_Assert(Not($defaults_o.edited); "a partial state should still default edited to False")

Fnd.out.currentTable:=Table(->[Fnd_Pref])
$state_o:=Fnd_Out_ViewOptionsLoad()
Fnd_Test_Assert($state_o.layout#Null; "Fnd_Out_ViewOptionsLoad should always return a non-Null layout")
Fnd_Test_Assert(Value type($state_o.visibleColumns)=Is collection; "Fnd_Out_ViewOptionsLoad should always return a visibleColumns Collection")

//MARK:- Developer configuration: hide/only rules and declared formulas (FND-72 Phase B1)

$scratchFolder_folder:=Folder(Temporary folder; fk platform path).folder("Fnd_Out_Test")
If ($scratchFolder_folder.exists)
	$scratchFolder_folder.delete(fk recursive)
End if
$scratchFolder_folder.create()

// A fresh developer configuration offers everything - no hide, no only.
$devConfig_o:=Fnd_Out_DevConfigLoad(Fnd.out.currentTable; $scratchFolder_folder)
Fnd_Test_Assert($devConfig_o.offer.hide.length=0; "a fresh developer configuration should have an empty hide list")
Fnd_Test_Assert($devConfig_o.offer.only.length=0; "a fresh developer configuration should have an empty only list")

$devConfig_o.offer.hide.push("Owner")
Fnd_Out_DevConfigSave(Fnd.out.currentTable; $devConfig_o; $scratchFolder_folder)
$devConfig_o:=Fnd_Out_DevConfigLoad(Fnd.out.currentTable; $scratchFolder_folder)
Fnd_Test_Assert($devConfig_o.offer.hide.length=1; "a saved hide rule should round-trip through the scratch file")
Fnd_Test_Assert($devConfig_o.offer.hide[0]="Owner"; "the round-tripped hide rule should still be \"Owner\" but is \""+$devConfig_o.offer.hide[0]+"\"")

// Fnd_Out_ApplyOfferRules: a hidden candidate not already on Fnd.out.lbox.columns
//   is dropped when the host is compiled, kept with offered:False when not -
//   the assertions below hold in both modes (an absent candidate reads as not offered).
Fnd.out.lbox:=New object("columns"; New collection)
Fnd_Out_AddField(New object("fo_field"; "Value"; "fo_type"; Is text; "fo_visible"; True))  // already listed - untouched by rules

$candidates_c:=New collection
$candidates_c.push(New object("fo_field"; "Owner"; "fo_title"; "Owner"; "fo_type"; Is text; "fo_visible"; False; "isHeader"; False))
$candidates_c.push(New object("fo_field"; "Value"; "fo_title"; "Value"; "fo_type"; Is text; "fo_visible"; True; "isHeader"; False))
$candidates_c:=Fnd_Out_ApplyOfferRules($candidates_c; $devConfig_o; New collection("Value"))

$ownerOffered_b:=False  // a compiled host drops the candidate, so absence must read as not offered
$valueOffered_b:=False
For each ($candidate_o; $candidates_c)
	If ($candidate_o.fo_field="Owner")
		$ownerOffered_b:=$candidate_o.offered
	End if
	If ($candidate_o.fo_field="Value")
		$valueOffered_b:=$candidate_o.offered
	End if
End for each
Fnd_Test_Assert(Not($ownerOffered_b); "a hidden candidate not already listed should come back offered:False")
Fnd_Test_Assert($valueOffered_b; "a candidate already on Fnd.out.lbox.columns should always come back offered:True, hide rule or not")

// An "only" rule limits everything except already-listed columns.
$devConfig_o.offer.hide:=New collection
$devConfig_o.offer.only:=New collection("Name")
$candidates_c:=New collection
$candidates_c.push(New object("fo_field"; "Name"; "fo_title"; "Name"; "fo_type"; Is text; "fo_visible"; False; "isHeader"; False))
$candidates_c.push(New object("fo_field"; "Owner"; "fo_title"; "Owner"; "fo_type"; Is text; "fo_visible"; False; "isHeader"; False))
$candidates_c:=Fnd_Out_ApplyOfferRules($candidates_c; $devConfig_o; New collection)
$nameOffered_b:=False
$ownerOffered_b:=False  // dropped when compiled, offered:False when interpreted
For each ($candidate_o; $candidates_c)
	If ($candidate_o.fo_field="Name")
		$nameOffered_b:=$candidate_o.offered
	End if
	If ($candidate_o.fo_field="Owner")
		$ownerOffered_b:=$candidate_o.offered
	End if
End for each
Fnd_Test_Assert($nameOffered_b; "an \"only\" rule should offer a matching candidate")
Fnd_Test_Assert(Not($ownerOffered_b); "an \"only\" rule should not offer a non-matching candidate")

// Fnd_Out_OfferFormula: declaring the same formula twice must not duplicate it,
//   and a formula already defined as a real column by AddField must not be
//   offered a second time as a declared candidate.
Fnd.out.devConfig:=New object  // force a fresh, uncached developer configuration for the current table
Fnd.out.lbox:=New object("columns"; New collection)
Fnd_Out_AddField(New object(\
"fo_field"; "Formula: Uppercase(This.Name)"; \
"fo_title"; "Upper Name"; \
"fo_type"; Is text; \
"fo_visible"; True))

Fnd_Out_OfferFormula("This.reversedName()"; "Reversed name"; Is text)
Fnd_Out_OfferFormula("This.reversedName()"; "Reversed name"; Is text)  // duplicate declaration - must be a no-op
Fnd_Out_OfferFormula("Uppercase(This.Name)"; "Upper Name"; Is text)  // already a real column via AddField

$candidates_c:=Fnd_Out_CandidateColumns(Fnd.out.currentTable)
$formulaOccurrenceCount_i:=0
For each ($candidate_o; $candidates_c)
	If ($candidate_o.fo_field="Formula: This.reversedName()")
		$formulaOccurrenceCount_i:=$formulaOccurrenceCount_i+1
	End if
End for each
Fnd_Test_Assert($formulaOccurrenceCount_i=1; "a declared formula should appear exactly once among the candidates even when declared twice, but appeared "+String($formulaOccurrenceCount_i)+" times")

$formulaOccurrenceCount_i:=0
For each ($candidate_o; $candidates_c)
	If ($candidate_o.fo_field="Formula: Uppercase(This.Name)")
		$formulaOccurrenceCount_i:=$formulaOccurrenceCount_i+1
	End if
End for each
Fnd_Test_Assert($formulaOccurrenceCount_i=1; "a formula already defined by AddField and separately declared should still appear exactly once, but appeared "+String($formulaOccurrenceCount_i)+" times")

$scratchFolder_folder.delete(fk recursive)
Fnd.out.devConfig:=New object  // drop the cache before the Layout tests below build their own

//MARK:- Layouts: Fnd_Out_LayoutList, SaveAs, Rename, Delete, collisions (FND-72 Phase B1)

Fnd.out.currentTable:=Table(->[Fnd_Pref])
Fnd.out.lbox:=New object("columns"; New collection)
Fnd_Out_AddField(New object("fo_field"; "Name"; "fo_type"; Is text; "fo_visible"; True))
Fnd.out.standardVisible:=Fnd.out.lbox.columns.query("fo_visible = :1"; True).extract("fo_field")
Fnd.out.standardTextSize:=Fnd.out.columnFontSize
Fnd.out.standardRowHeight:=Fnd.out.columnRowHeight

// Start from a clean slate: delete any user layouts a previous run left behind.
$state_o:=Fnd_Out_ViewOptionsLoad()
For each ($found_o; $state_o.layouts.copy())
	Fnd_Out_LayoutDelete($found_o.name)
End for each

$layouts_c:=Fnd_Out_LayoutList()
Fnd_Test_Assert($layouts_c.length>=1; "LayoutList should always include at least the Standard entry")
$standardEntry_o:=$layouts_c[0]
Fnd_Test_Assert($standardEntry_o.name="Standard"; "the first layout should be \"Standard\" but is \""+$standardEntry_o.name+"\"")
Fnd_Test_Assert($standardEntry_o.kind="standard"; "the Standard entry's kind should be \"standard\" but is \""+$standardEntry_o.kind+"\"")

$status_o:=Fnd_Out_LayoutSaveAs("My Layout")
Fnd_Test_Assert($status_o.success; "LayoutSaveAs should succeed for a fresh name but said: "+$status_o.error)

$layouts_c:=Fnd_Out_LayoutList()
$found_o:=$layouts_c.query("name = :1"; "My Layout").first()
Fnd_Test_Assert($found_o#Null; "the saved user layout should appear in LayoutList")
Fnd_Test_Assert($found_o.kind="user"; "the saved layout's kind should be \"user\" but is \""+$found_o.kind+"\"")

$status_o:=Fnd_Out_LayoutSaveAs("Standard")
Fnd_Test_Assert(Not($status_o.success); "LayoutSaveAs should refuse the reserved name \"Standard\"")

$status_o:=Fnd_Out_LayoutRename("My Layout"; "Renamed Layout")
Fnd_Test_Assert($status_o.success; "LayoutRename should succeed but said: "+$status_o.error)
$layouts_c:=Fnd_Out_LayoutList()
Fnd_Test_Assert($layouts_c.query("name = :1"; "My Layout").length=0; "the old name should be gone after a rename")
Fnd_Test_Assert($layouts_c.query("name = :1"; "Renamed Layout").length=1; "the new name should be present after a rename")

$status_o:=Fnd_Out_LayoutRename("No Such Layout"; "Whatever")
Fnd_Test_Assert(Not($status_o.success); "LayoutRename should refuse a name that isn't a user layout")

$status_o:=Fnd_Out_LayoutDelete("Renamed Layout")
Fnd_Test_Assert($status_o.success; "LayoutDelete should succeed but said: "+$status_o.error)
$layouts_c:=Fnd_Out_LayoutList()
Fnd_Test_Assert($layouts_c.query("name = :1"; "Renamed Layout").length=0; "the deleted layout should be gone from LayoutList")

$status_o:=Fnd_Out_LayoutDelete("Renamed Layout")
Fnd_Test_Assert(Not($status_o.success); "LayoutDelete should refuse a name that no longer exists")

//MARK:- Fnd_Out_LayoutApply: sets flags, clears edited, restores Standard (FND-72 Phase B1)

Fnd.out.lbox:=New object("columns"; New collection)
Fnd_Out_AddField(New object("fo_field"; "Name"; "fo_type"; Is text; "fo_visible"; True))
Fnd_Out_AddField(New object("fo_field"; "Value"; "fo_type"; Is text; "fo_visible"; False))
Fnd.out.standardVisible:=New collection("Name")
Fnd.out.standardTextSize:=Fnd.out.columnFontSize
Fnd.out.standardRowHeight:=Fnd.out.columnRowHeight

$status_o:=Fnd_Out_LayoutSaveAs("Value Layout")  // saves the current (Name-only) visible set under a new name
$state_o:=Fnd_Out_ViewOptionsLoad()
$state_o.visibleColumns:=New collection("Value")
$state_o.layouts.query("name = :1"; "Value Layout").first().visibleColumns:=New collection("Value")
Fnd_Out_ViewOptionsSave($state_o)

$result_t:=""
If (Fnd_Out_LayoutApply("Value Layout"))
	$result_t:="applied"
End if
Fnd_Test_Assert($result_t="applied"; "LayoutApply should succeed for a layout LayoutList lists")

$columns_c:=Fnd.out.lbox.columns
$valueVisible_b:=False
$nameVisible_b:=True
For each ($column_o; $columns_c)
	If ($column_o.fo_field="Value")
		$valueVisible_b:=$column_o.fo_visible
	End if
	If ($column_o.fo_field="Name")
		$nameVisible_b:=$column_o.fo_visible
	End if
End for each
Fnd_Test_Assert($valueVisible_b; "LayoutApply(\"Value Layout\") should make Value visible")
Fnd_Test_Assert(Not($nameVisible_b); "LayoutApply(\"Value Layout\") should make Name invisible")

$state_o:=Fnd_Out_ViewOptionsLoad()
Fnd_Test_Assert($state_o.layout="Value Layout"; "LayoutApply should set the saved layout name but is \""+$state_o.layout+"\"")
Fnd_Test_Assert(Not($state_o.edited); "LayoutApply should clear edited")

Fnd_Test_Assert(Fnd_Out_LayoutReset; "LayoutReset should succeed once Standard has been captured")
$state_o:=Fnd_Out_ViewOptionsLoad()
Fnd_Test_Assert($state_o.layout="Standard"; "LayoutReset should set the layout back to \"Standard\" but is \""+$state_o.layout+"\"")
Fnd_Test_Assert($state_o.visibleColumns.indexOf("Name")>=0; "LayoutReset should restore Standard's own visible set (Name)")

Fnd_Out_LayoutDelete("Value Layout")

//MARK:- Applying a change while a layout is selected marks it edited (FND-72 Phase B1)

Fnd_Out_LayoutReset()
$state_o:=Fnd_Out_ViewOptionsLoad()
Fnd_Test_Assert(Not($state_o.edited); "a freshly reset layout should not be marked edited")

$candidates_c:=Fnd_Out_CandidateColumns(Fnd.out.currentTable)
For each ($candidate_o; $candidates_c)
	If (Not($candidate_o.isHeader))
		$candidate_o.fo_visible:=($candidate_o.fo_field="Name")
	End if
End for each

Fnd_Out_ApplyViewOptions($candidates_c)
$state_o:=Fnd_Out_ViewOptionsLoad()
$state_o.edited:=True  // Fnd_Out_ViewOptionsApply (host-only, sets this the same way) isn't exercised here
Fnd_Out_ViewOptionsSave($state_o)
$state_o:=Fnd_Out_ViewOptionsLoad()
Fnd_Test_Assert($state_o.edited; "the pref should be markable edited after a column visibility change")

//MARK:- Fnd_Out_OpenLayoutChoice (FND-72 Phase B1)

$result_t:=Fnd_Out_OpenLayoutChoice(Null; Null; Null)
Fnd_Test_Assert($result_t="Standard"; "no pref, no config, no shared layouts should choose \"Standard\" but gave \""+$result_t+"\"")

$result_t:=Fnd_Out_OpenLayoutChoice(New object("visibleColumns"; New collection("Name"); "layout"; "My Saved Layout"); Null; Null)
Fnd_Test_Assert($result_t="My Saved Layout"; "a saved pref with a non-empty visibleColumns should win with its own layout name but gave \""+$result_t+"\"")

$result_t:=Fnd_Out_OpenLayoutChoice(New object("visibleColumns"; New collection("Name")); Null; Null)
Fnd_Test_Assert($result_t="Standard"; "a saved pref with no recorded layout name should fall back to \"Standard\" but gave \""+$result_t+"\"")

$result_t:=Fnd_Out_OpenLayoutChoice(New object("visibleColumns"; New collection("Name"); "layout"; "My Saved Layout"; "edited"; True); Null; Null)
Fnd_Test_Assert($result_t="Standard"; "an edited pref should open as \"Standard\" so the edits survive but gave \""+$result_t+"\"")

$result_t:=Fnd_Out_OpenLayoutChoice(New object("visibleColumns"; New collection("Name"); "layout"; "My Saved Layout"; "edited"; False); Null; Null)
Fnd_Test_Assert($result_t="My Saved Layout"; "an unedited pref should still open with its layout but gave \""+$result_t+"\"")

$result_t:=Fnd_Out_OpenLayoutChoice(Null; New object("builtInLayouts"; New collection(New object("name"; "Built-in Default"; "default"; True))); Null)
Fnd_Test_Assert($result_t="Built-in Default"; "no pref, a built-in default layout, should choose it but gave \""+$result_t+"\"")

$result_t:=Fnd_Out_OpenLayoutChoice(Null; Null; New object("layouts"; New collection(New object("name"; "Shared Default"; "default"; True))))
Fnd_Test_Assert($result_t="Shared Default"; "no pref, no built-in default, a shared default layout, should choose it but gave \""+$result_t+"\"")

Fnd_Out_LayoutReset()

//MARK:- Fnd_Out_FormulaToOrda (FND-72)

// [Fnd_Pref] has no relations, so only the own-table half can be pinned
//   down here; a related table's path is exercised in FPS.
Fnd.out.currentTable:=Table(->[Fnd_Pref])
Fnd.out.lbox:=New object("columns"; New collection)

$state_o:=Fnd_Out_FormulaToOrda("[Fnd_Pref]Name+\"x\""; Fnd.out.currentTable)
Fnd_Test_Assert($state_o.success; "an own-table formula should translate but failed with: "+$state_o.error)
Fnd_Test_Assert(Position("This.Name"; $state_o.formula)=1; "[Fnd_Pref]Name should become This.Name but the formula is "+$state_o.formula)
Fnd_Test_Assert(Position("["; $state_o.formula)=0; "no [Table] reference should survive but the formula is "+$state_o.formula)

$state_o:=Fnd_Out_FormulaToOrda("[NoSuchTable]Name"; Fnd.out.currentTable)
Fnd_Test_Assert(Not($state_o.success); "a formula naming a table that doesn't exist should fail")
Fnd_Test_Assert($state_o.error#""; "a failed translation should say why")

$state_o:=Fnd_Out_FormulaToOrda("[Fnd_Pref]NoSuchField"; Fnd.out.currentTable)
Fnd_Test_Assert(Not($state_o.success); "a formula naming a field that doesn't exist should fail")

//MARK:- Fnd_Out_FormulaAction (FND-72)

Fnd_Test_Assert(Fnd_Out_FormulaAction(True; "[Fnd_Pref]Name"; "[Fnd_Pref]Name+\"x\"")="changeFormula"; "an edited user formula should be changed")
Fnd_Test_Assert(Fnd_Out_FormulaAction(False; "[Fnd_Pref]Name"; "[Fnd_Pref]Name+\"x\"")="addFormula"; "an edited field should propose a new custom column")
Fnd_Test_Assert(Fnd_Out_FormulaAction(False; "This.Name"; "This.Name+\"x\"")="addFormula"; "an edited declared formula should propose a new custom column")
Fnd_Test_Assert(Fnd_Out_FormulaAction(False; "[Fnd_Pref]Name"; "[Fnd_Pref]Name")="none"; "an unchanged field should do nothing")
Fnd_Test_Assert(Fnd_Out_FormulaAction(True; "[Fnd_Pref]Name"; "[Fnd_Pref]Name")="none"; "an unchanged user formula should do nothing")
Fnd_Test_Assert(Fnd_Out_FormulaAction(True; "[Fnd_Pref]Name"; "")="none"; "an emptied formula should do nothing")
Fnd_Test_Assert(Fnd_Out_FormulaAction(False; ""; "[Fnd_Pref]Name")="addFormula"; "a formula typed with nothing highlighted should be added")

//MARK:- Fnd_Out_ApplyColumnOverrides (FND-72)

Fnd.out.currentTable:=Table(->[Fnd_Pref])
Fnd.out.lbox:=New object("columns"; New collection)
Fnd_Out_AddField(New object("fo_field"; "Name"; "fo_title"; "Pref Name"; "fo_type"; Is text; "fo_visible"; True))

Fnd_Out_ApplyColumnOverrides(New object("Name"; New object("fo_title"; "Renamed"; "fo_hAlign"; Align right)))
$column_o:=Fnd.out.lbox.columns.query("fo_field = :1"; "Name").first()
Fnd_Test_Assert($column_o.fo_title="Renamed"; "an overridden title should be Renamed but is "+String($column_o.fo_title))
Fnd_Test_Assert($column_o.fo_hAlign=Align right; "an overridden alignment should be Align right but is "+String($column_o.fo_hAlign))

Fnd_Out_ApplyColumnOverrides(New object)
Fnd_Test_Assert($column_o.fo_title="Pref Name"; "with the override gone the title should be back to Pref Name but is "+String($column_o.fo_title))

Fnd_Out_ApplyColumnOverrides(Null)
Fnd_Test_Assert($column_o.fo_title="Pref Name"; "Null overrides should leave the definition's own title but it is "+String($column_o.fo_title))

//MARK:- Fnd_Out_ColumnVAlign: the column's own, then the layout's, then center (FND-72)

Fnd_Out_ApplyColumnOverrides(New object("Name"; New object("fo_vAlign"; Align bottom)))
Fnd_Test_Assert($column_o.fo_vAlign=Align bottom; "an overridden vertical alignment should be Align bottom but is "+String($column_o.fo_vAlign))
Fnd_Out_ApplyColumnOverrides(New object)
Fnd_Test_Assert($column_o.fo_vAlign=Null; "with the override gone the column should have no vertical alignment of its own but has "+String($column_o.fo_vAlign))

Fnd.out.columnVAlign:=Align top
$vAlign_i:=Fnd_Out_ColumnVAlign($column_o)
Fnd_Test_Assert($vAlign_i=Align top; "a column with none of its own should take the layout's Align top but takes "+String($vAlign_i))
$vAlign_i:=Fnd_Out_ColumnVAlign(New object("fo_vAlign"; Align bottom))
Fnd_Test_Assert($vAlign_i=Align bottom; "the column's own should outrank the layout's but the result is "+String($vAlign_i))
Fnd.out.columnVAlign:=Null
$vAlign_i:=Fnd_Out_ColumnVAlign(New object)
Fnd_Test_Assert($vAlign_i=Align center; "with neither set the result should be Align center but is "+String($vAlign_i))
$vAlign_i:=Fnd_Out_ColumnVAlign(New object("fo_vAlign"; 99))
Fnd_Test_Assert($vAlign_i=Align center; "an unknown value should be ignored but the result is "+String($vAlign_i))
Fnd.out.columnVAlign:=Align center

//MARK:- Fnd_Out_FontChoice / Fnd_Out_ColumnFont / the list font in layouts (FND-82)

$fontSavedName_t:=Fnd.out.columnFontName
$fontSavedStandard_t:=Fnd.out.standardFontName

$fontChoice_o:=Fnd_Out_FontChoice("")
Fnd_Test_Assert($fontChoice_o.index=0; "an empty font name should select Default (0) but selects "+String($fontChoice_o.index))
Fnd_Test_Assert($fontChoice_o.values[0]="Default"; "the first entry should be Default but is "+String($fontChoice_o.values[0]))
Fnd_Test_Assert($fontChoice_o.values.length>1; "the list should hold the system's fonts after Default but holds "+String($fontChoice_o.values.length)+" entries")

$fontSystem_t:=$fontChoice_o.values[$fontChoice_o.values.length-1]
$fontChoice_o:=Fnd_Out_FontChoice($fontSystem_t)
Fnd_Test_Assert($fontChoice_o.index=($fontChoice_o.values.length-1); "a font from the list should select its own entry ("+String($fontChoice_o.values.length-1)+") but selects "+String($fontChoice_o.index))

$fontChoice_o:=Fnd_Out_FontChoice("Zz No Such Font")
Fnd_Test_Assert($fontChoice_o.values[$fontChoice_o.index]="Zz No Such Font"; "an unknown font should be added and selected but the selection is "+String($fontChoice_o.values[$fontChoice_o.index]))
Fnd_Test_Assert($fontChoice_o.index=($fontChoice_o.values.length-1); "an unknown font should be the last entry but is entry "+String($fontChoice_o.index))
$fontChoice_o:=Fnd_Out_FontChoice("")
Fnd_Test_Assert($fontChoice_o.values.indexOf("Zz No Such Font")<0; "an unknown font should not have joined the cached list")

Fnd.out.columnFontName:="Test List Font"
Fnd_Test_Assert(Fnd_Out_ColumnFont(New object)="Test List Font"; "a column with no font of its own should take the list's but takes "+Fnd_Out_ColumnFont(New object))
Fnd_Test_Assert(Fnd_Out_ColumnFont(New object("fo_fontName"; ""))="Test List Font"; "an empty fo_fontName should take the list's font")
Fnd_Test_Assert(Fnd_Out_ColumnFont(New object("fo_fontName"; Null))="Test List Font"; "a Null fo_fontName should take the list's font")
Fnd_Test_Assert(Fnd_Out_ColumnFont(New object("fo_fontName"; "Test Column Font"))="Test Column Font"; "the column's own font should outrank the list's but the result is "+Fnd_Out_ColumnFont(New object("fo_fontName"; "Test Column Font")))

Fnd.out.currentTable:=Table(->[Fnd_Pref])
Fnd.out.lbox:=New object("columns"; New collection)
Fnd_Out_AddField(New object("fo_field"; "Name"; "fo_title"; "Pref Name"; "fo_type"; Is text; "fo_visible"; True))
Fnd_Out_ApplyColumnOverrides(New object("Name"; New object("fo_fontName"; "Test Column Font")))
$column_o:=Fnd.out.lbox.columns.query("fo_field = :1"; "Name").first()
Fnd_Test_Assert($column_o.fo_fontName="Test Column Font"; "an overridden font should be Test Column Font but is "+String($column_o.fo_fontName))
Fnd_Out_ApplyColumnOverrides(New object)
Fnd_Test_Assert($column_o.fo_fontName=Null; "with the override gone the column should have no font of its own but has "+String($column_o.fo_fontName))

Fnd.out.standardVisible:=New collection("Name")
Fnd.out.standardFontName:="Test Standard Font"
Fnd.out.standardTextSize:=Fnd.out.columnFontSize
Fnd.out.standardRowHeight:=Fnd.out.columnRowHeight

$layouts_c:=Fnd_Out_LayoutList()
Fnd_Test_Assert($layouts_c[0].fontName="Test Standard Font"; "the Standard entry's font should be Test Standard Font but is "+String($layouts_c[0].fontName))

$state_o:=Fnd_Out_ViewOptionsLoad()
For each ($found_o; $state_o.layouts.copy())
	Fnd_Out_LayoutDelete($found_o.name)
End for each

$state_o:=Fnd_Out_ViewOptionsLoad()
$state_o.fontName:="Test Layout Font"
Fnd_Out_ViewOptionsSave($state_o)
$status_o:=Fnd_Out_LayoutSaveAs("Font Layout")
Fnd_Test_Assert($status_o.success; "LayoutSaveAs should succeed but said: "+$status_o.error)
$found_o:=Fnd_Out_LayoutList().query("name = :1"; "Font Layout").first()
Fnd_Test_Assert(String($found_o.fontName)="Test Layout Font"; "the saved layout should carry the font but carries "+String($found_o.fontName))

Fnd.out.columnFontName:="Test List Font"
Fnd_Test_Assert(Fnd_Out_LayoutApply("Font Layout"); "LayoutApply should succeed for the layout just saved")
Fnd_Test_Assert(Fnd.out.columnFontName="Test Layout Font"; "applying the layout should bring its font but the list's is "+Fnd.out.columnFontName)
$state_o:=Fnd_Out_ViewOptionsLoad()
Fnd_Test_Assert($state_o.fontName="Test Layout Font"; "applying the layout should save its font but the pref holds "+String($state_o.fontName))

// A layout saved without a font means the standard one
$state_o:=Fnd_Out_ViewOptionsLoad()
$found_o:=$state_o.layouts.query("name = :1"; "Font Layout").first()
OB REMOVE($found_o; "fontName")
Fnd_Out_ViewOptionsSave($state_o)
Fnd_Test_Assert(Fnd_Out_LayoutApply("Font Layout"); "LayoutApply should succeed for the layout with its font removed")
Fnd_Test_Assert(Fnd.out.columnFontName="Test Standard Font"; "a layout with no font should bring the standard one but the list's is "+Fnd.out.columnFontName)
$state_o:=Fnd_Out_ViewOptionsLoad()
Fnd_Test_Assert($state_o.fontName=""; "the standard font should be saved as an empty name but the pref holds "+String($state_o.fontName))

// The standard font is not written into a layout, so it cannot reach another machine
$status_o:=Fnd_Out_LayoutSaveAs("Font Layout 2")
$found_o:=Fnd_Out_LayoutList().query("name = :1"; "Font Layout 2").first()
Fnd_Test_Assert(String($found_o.fontName)=""; "a layout saved on the standard font should carry no name but carries "+String($found_o.fontName))
Fnd_Out_LayoutDelete("Font Layout 2")

// The test's layout is deleted and the state put back
Fnd_Out_LayoutDelete("Font Layout")
Fnd_Out_LayoutReset
Fnd.out.columnFontName:=$fontSavedName_t
Fnd.out.standardFontName:=$fontSavedStandard_t
$state_o:=Fnd_Out_ViewOptionsLoad()
$state_o.fontName:=""
Fnd_Out_ViewOptionsSave($state_o)

//MARK:- Fnd_Out_PrefRead / Fnd_Out_PrefWrite (FND-72)

// Round trip through the table's own definition file. Whatever was there is
//   put back afterwards, so the suite leaves a developer's own file alone.
$savedDefinition_o:=Fnd_Out_PrefRead(Table(->[Fnd_Pref]))

Fnd_Out_PrefWrite(Table(->[Fnd_Pref]); New object("layout"; "Probe"; "formulas"; New collection(New object("formula"; "This.Name"; "title"; "N"; "type"; Is text))))
Fnd_Test_Assert(Fnd_Out_PrefFile(Table(->[Fnd_Pref])).exists; "Fnd_Out_PrefWrite should create the definition file")

$state_o:=Fnd_Out_PrefRead(Table(->[Fnd_Pref]))
Fnd_Test_Assert($state_o.layout="Probe"; "the layout read back should be Probe but is "+String($state_o.layout))
Fnd_Test_Assert($state_o.formulas.length=1; "one formula should be read back but there are "+String($state_o.formulas.length))

// A list closed after the palette and the user changed it must reopen the same:
//   visible set, order and widths survive the write, the read and the choice.
$roundTripColumns_c:=New collection(\
New object("columnNumber"; 1; "columnName"; "B_Col"; "columnWidth"; 140; "headerTitle"; "B"); \
New object("columnNumber"; 2; "columnName"; "Gone_Col"; "columnWidth"; 90; "headerTitle"; "Gone"); \
New object("columnNumber"; 3; "columnName"; "A_Col"; "columnWidth"; 75; "headerTitle"; "A"))
Fnd_Out_PrefWrite(Table(->[Fnd_Pref]); New object("layout"; "Saved"; "edited"; True; "visibleColumns"; New collection("B"; "A"); "columns"; $roundTripColumns_c))

$state_o:=Fnd_Out_PrefRead(Table(->[Fnd_Pref]))
Fnd_Test_Assert(Fnd_Out_OpenLayoutChoice($state_o; Null; Null)="Standard"; "an edited definition read back should open as Standard")
Fnd_Test_Assert(JSON Stringify($state_o.visibleColumns)=JSON Stringify(New collection("B"; "A")); "the visible set should round-trip but is "+JSON Stringify($state_o.visibleColumns))

$plan_c:=Fnd_Out_ColumnReplayPlan($state_o.columns; New collection("A_Col"; "B_Col"; "C_Col"))
Fnd_Test_Assert($plan_c.length=2; "a column that no longer exists should be skipped but the plan has "+String($plan_c.length))
Fnd_Test_Assert(($plan_c[0].columnName="B_Col") && ($plan_c[0].position=1) && ($plan_c[0].width=140); "B should lead at position 1, width 140 but is "+JSON Stringify($plan_c[0]))
Fnd_Test_Assert(($plan_c[1].columnName="A_Col") && ($plan_c[1].position=2) && ($plan_c[1].width=75); "A should follow at position 2, width 75 but is "+JSON Stringify($plan_c[1]))
Fnd_Test_Assert(Fnd_Out_ColumnReplayPlan(Null; New collection("A_Col")).length=0; "no saved columns should give an empty plan")

// A former last column saved at its stretched width overflows the list and goes back to
//   its declared width; a wide column that fits, a narrow one and a hidden one stay as saved.
$fitWidths_o:=New object("Stored_Col"; 36; "Vet_Col"; 60; "Date_Col"; 72; "Client_Col"; 165; "Summary_Col"; 120; "Fee_Col"; 72)
$fitPlan_c:=New collection(New object("columnName"; "Summary_Col"; "position"; 1; "width"; 1275))
$fitted_c:=Fnd_Out_ColumnReplayFit($fitPlan_c; $fitWidths_o; 1500)
Fnd_Test_Assert($fitted_c[0].width=120; "a saved width past the list should go back to 120 but is "+String($fitted_c[0].width))
Fnd_Test_Assert($fitPlan_c[0].width=1275; "the plan passed in should be left alone but is "+String($fitPlan_c[0].width))
$fitted_c:=Fnd_Out_ColumnReplayFit($fitPlan_c; $fitWidths_o; 2500)
Fnd_Test_Assert($fitted_c[0].width=1275; "a wide saved width that fits should stay 1275 but is "+String($fitted_c[0].width))
$fitPlan_c:=New collection(New object("columnName"; "Client_Col"; "position"; 1; "width"; 50); New object("columnName"; "Hidden_Col"; "position"; 2; "width"; 3000))
$fitted_c:=Fnd_Out_ColumnReplayFit($fitPlan_c; $fitWidths_o; 400)
Fnd_Test_Assert($fitted_c[0].width=50; "a saved width narrower than declared should stay 50 but is "+String($fitted_c[0].width))
Fnd_Test_Assert($fitted_c[1].width=3000; "a hidden column should keep its saved width but has "+String($fitted_c[1].width))
Fnd_Test_Assert(Fnd_Out_ColumnReplayFit(Null; $fitWidths_o; 400).length=0; "no plan should give an empty plan")

// Fit Column Widths: room for the widest cell, never narrower than the title, within the cap
Fnd_Test_Assert(Fnd_Grid_FitColumnsWidth(100; 40; 500)=108; "a 100 px cell should give 108 but gives "+String(Fnd_Grid_FitColumnsWidth(100; 40; 500)))
Fnd_Test_Assert(Fnd_Grid_FitColumnsWidth(20; 60; 500)=76; "a 60 px title should give 76 but gives "+String(Fnd_Grid_FitColumnsWidth(20; 60; 500)))
Fnd_Test_Assert(Fnd_Grid_FitColumnsWidth(2000; 60; 500)=500; "a long cell should stop at the 500 px cap but gives "+String(Fnd_Grid_FitColumnsWidth(2000; 60; 500)))
Fnd_Test_Assert(Fnd_Grid_FitColumnsWidth(0; 0; 500)=24; "an empty column should get 24 but gets "+String(Fnd_Grid_FitColumnsWidth(0; 0; 500)))
Fnd_Test_Assert(Fnd_Grid_FitColumnsWidth(2000; 60; 0)=2008; "no cap should leave 2008 but gives "+String(Fnd_Grid_FitColumnsWidth(2000; 60; 0)))

Fnd_Out_PrefWrite(Table(->[Fnd_Pref]); $savedDefinition_o)

//MARK:- Fnd_Out_Default / Fnd_Out_ApplyDefaults / Fnd_Out_AppearanceMerge (FND-72)

Fnd_Out_Init
$savedAppearance_o:=OB Copy(Storage.Fnd.Out.defaults)  // put back at the end
Use (Storage.Fnd.Out.defaults)
	For each ($result_t; OB Keys(Storage.Fnd.Out.defaults))
		OB REMOVE(Storage.Fnd.Out.defaults; $result_t)
	End for each
End use

Fnd_Test_Assert(Fnd_Out_Default("textSize")=Null; "an unset default should read Null")
Fnd_Test_Assert(Fnd_Out_Default("textSize"; 14)=14; "setting a default should return it")
Fnd_Test_Assert(Fnd_Out_Default("textSize")=14; "a stored default should read back as 14 but is "+String(Fnd_Out_Default("textSize")))
Fnd_Out_Default("textSize"; 16)
Fnd_Test_Assert(Fnd_Out_Default("textSize")=16; "the last call should win")
Fnd_Test_Assert(Fnd_Out_Default("textSize"; 12.0)=12; "a Real holding a whole number should be accepted")

Fnd_Test_Assert(Fnd_Out_Default("nonsense"; 5)=Null; "an unknown tag should return Null")
Fnd_Test_Assert(Fnd_Out_Default("nonsense")=Null; "an unknown tag should read Null")
Fnd_Test_Assert(Storage.Fnd.Out.defaults.nonsense=Null; "an unknown tag should store nothing")

Fnd_Test_Assert(Fnd_Out_Default("textSize"; "big")=Null; "a Text size should be refused")
Fnd_Test_Assert(Fnd_Out_Default("textSize"; 12.5)=Null; "a fractional size should be refused")
Fnd_Test_Assert(Fnd_Out_Default("textSize")=12; "a refused value should leave 12 in place but it is "+String(Fnd_Out_Default("textSize")))
Fnd_Test_Assert(Fnd_Out_Default("fontName"; 7)=Null; "a number should be refused as a font name")
Fnd_Test_Assert(Fnd_Out_Default("fontName"; "Menlo")="Menlo"; "a font name should be stored")
Fnd_Test_Assert(Fnd_Out_Default("vAlign"; 7)=Null; "a number that is no alignment should be refused for vAlign")
Fnd_Test_Assert(Fnd_Out_Default("vAlign"; Align bottom)=Align bottom; "Align bottom should be accepted for vAlign")
Fnd_Test_Assert(Fnd_Out_Default("spareWidth"; 7)=Null; "a number should be refused for spareWidth")
Fnd_Test_Assert(Fnd_Out_Default("spareWidth"; "wide")=Null; "a mode that is none, last or text should be the only one accepted for spareWidth")
Fnd_Test_Assert(Fnd_Out_Default("spareWidth"; "text")="text"; "text should be accepted for spareWidth")
Fnd_Test_Assert(Fnd_Out_Default("spareWidth")="text"; "the stored spareWidth should read back as text but is "+String(Fnd_Out_Default("spareWidth")))

// Fnd_Out_AppearanceMerge: last non-Null layer wins; colours may be spelt either way
$merged_o:=Fnd_Out_AppearanceMerge(\
	New object("textSize"; 11; "rowHeight"; 0; "fill"; Null); \
	New object("textSize"; 13; "fill"; 100); \
	New object("textSize"; 14); \
	New object("textSize"; 15; "fillColor"; 200); \
	Null)
Fnd_Test_Assert($merged_o.textSize=15; "the user layer should beat the table layer: "+String($merged_o.textSize))
Fnd_Test_Assert($merged_o.rowHeight=0; "a lone form value should survive: "+String($merged_o.rowHeight))
Fnd_Test_Assert($merged_o.fill=200; "fillColor should merge as fill: "+String($merged_o.fill))
Fnd_Test_Assert($merged_o.altFill=Null; "nothing set should stay Null")
Fnd_Test_Assert($merged_o.vAlign=Null; "an unset vAlign should stay Null")
$merged_o:=Fnd_Out_AppearanceMerge(New object("vAlign"; Align center); New object("vAlign"; Align top); Null; Null; Null)
Fnd_Test_Assert($merged_o.vAlign=Align top; "the programmed vAlign should beat the form's: "+String($merged_o.vAlign))
$merged_o:=Fnd_Out_AppearanceMerge(New object("textSize"; 11); Null; Null; Null; Null)
Fnd_Test_Assert($merged_o.spareWidth=Null; "an unset spareWidth should stay Null")
$merged_o:=Fnd_Out_AppearanceMerge(New object("spareWidth"; "none"); New object("spareWidth"; "last"); Null; Null; Null)
Fnd_Test_Assert($merged_o.spareWidth="last"; "the programmed spareWidth should beat the form's: "+String($merged_o.spareWidth))
$merged_o:=Fnd_Out_AppearanceMerge(New object("spareWidth"; "none"); New object("spareWidth"; "last"); New object("spareWidth"; "text"); Null; Null)
Fnd_Test_Assert($merged_o.spareWidth="text"; "the table's spareWidth should beat the programmed one: "+String($merged_o.spareWidth))
$merged_o:=Fnd_Out_AppearanceMerge(New object("textSize"; 11); New object("textSize"; 13); New object("textSize"; 14); New object("textSize"; 15); New object("textSize"; 16))
Fnd_Test_Assert($merged_o.textSize=16; "the saved layer should win last: "+String($merged_o.textSize))
$merged_o:=Fnd_Out_AppearanceMerge(New object("textSize"; 11); New object("textSize"; 13); New object("textSize"; 14); Null; Null)
Fnd_Test_Assert($merged_o.textSize=14; "table over programmed over form: "+String($merged_o.textSize))

// Fnd_Out_DevConfigLoad: appearance defaults to empty, and loads from the file
$appearanceFolder_folder:=Folder(Temporary folder; fk platform path).folder("Fnd_Out_Test_Appearance")
If ($appearanceFolder_folder.exists)
	$appearanceFolder_folder.delete(fk recursive)
End if
$appearanceFolder_folder.create()
$appearanceFolderDevConfig_o:=Fnd_Out_DevConfigLoad(Table(->[Fnd_Pref]); $appearanceFolder_folder)
Fnd_Test_Assert($appearanceFolderDevConfig_o.appearance#Null; "a fresh developer configuration should have an appearance object")
Fnd_Test_Assert(OB Keys($appearanceFolderDevConfig_o.appearance).length=0; "a fresh appearance should be empty")
$appearanceFolder_folder.file("Fnd_Pref.json").setText("{\"appearance\":{\"textSize\":18,\"altFill\":300}}"; "UTF-8")
$appearanceFolderDevConfig_o:=Fnd_Out_DevConfigLoad(Table(->[Fnd_Pref]); $appearanceFolder_folder)
Fnd_Test_Assert($appearanceFolderDevConfig_o.appearance.textSize=18; "a file's appearance should load")
Fnd_Test_Assert($appearanceFolderDevConfig_o.offer.hide.length=0; "other keys should still default")
$appearanceFolder_folder.delete(fk recursive)

// Fnd_Out_ApplyDefaults: programmed defaults, then the table's appearance, over Fnd.out
Fnd.out.currentTable:=Table(->[Fnd_Pref])
Fnd.out.devConfig:=New object("Fnd_Pref"; New object("appearance"; New object("altFill"; 300)))
Fnd.out.columnFontName:="Form"
Fnd.out.columnFontSize:=9
Fnd.out.columnRowHeight:=0
Fnd.out.columnRowPixels:=0
Fnd.out.columnVAlign:=Align center
Fnd.out.columnSpareWidth:="none"
Fnd.out.fillColor:=Null
Fnd.out.altFillColor:=Null
Fnd.out.maxColumns:=5
Fnd_Out_Default("rowPixels"; 30)
Fnd_Out_Default("vAlign"; Align top)
Fnd_Out_Default("spareWidth"; "last")
Fnd_Out_Default("fill"; 100)
Fnd_Out_Default("altFill"; 200)
Fnd_Out_Default("maxColumns"; 8)
Fnd_Out_ApplyDefaults(Fnd.out.currentTable)
Fnd_Test_Assert(Fnd.out.columnFontName="Menlo"; "the programmed font should reach Fnd.out: "+Fnd.out.columnFontName)
Fnd_Test_Assert(Fnd.out.columnFontSize=12; "the programmed size should reach Fnd.out: "+String(Fnd.out.columnFontSize))
Fnd_Test_Assert(Fnd.out.columnRowPixels=30; "the programmed pixels should reach Fnd.out")
Fnd_Test_Assert(Fnd.out.columnVAlign=Align top; "the programmed vAlign should reach Fnd.out: "+String(Fnd.out.columnVAlign))
Fnd_Test_Assert(Fnd.out.columnSpareWidth="last"; "the programmed spareWidth should reach Fnd.out: "+String(Fnd.out.columnSpareWidth))
Fnd_Test_Assert(Fnd.out.fillColor=100; "the programmed fill should reach Fnd.out")
Fnd_Test_Assert(Fnd.out.altFillColor=300; "the table's altFill should beat the programmed one: "+String(Fnd.out.altFillColor))
Fnd_Test_Assert(Fnd.out.maxColumns=8; "the programmed maxColumns should reach Fnd.out")

// Fnd_Out_SpareWidthTarget: the column that takes the spare width
$spareColumns_c:=New collection(\
	New object("name"; "Id_Col"; "width"; 40; "isText"; False); \
	New object("name"; "Name_Col"; "width"; 120; "isText"; True); \
	New object("name"; "Notes_Col"; "width"; 120; "isText"; True); \
	New object("name"; "Amount_Col"; "width"; 200; "isText"; False))
$spareTarget_t:=Fnd_Out_SpareWidthTarget("none"; $spareColumns_c)
Fnd_Test_Assert($spareTarget_t=""; "none should widen nothing but returns \""+$spareTarget_t+"\"")
$spareTarget_t:=Fnd_Out_SpareWidthTarget("last"; $spareColumns_c)
Fnd_Test_Assert($spareTarget_t="Amount_Col"; "last should return the last column but returns \""+$spareTarget_t+"\"")
$spareTarget_t:=Fnd_Out_SpareWidthTarget("text"; $spareColumns_c)
Fnd_Test_Assert($spareTarget_t="Name_Col"; "text should return the leftmost of the widest text columns but returns \""+$spareTarget_t+"\"")
$spareColumns_c[2].width:=150
$spareTarget_t:=Fnd_Out_SpareWidthTarget("text"; $spareColumns_c)
Fnd_Test_Assert($spareTarget_t="Notes_Col"; "text should return the widest text column but returns \""+$spareTarget_t+"\"")
$spareColumns_c:=New collection(\
	New object("name"; "Id_Col"; "width"; 40; "isText"; False); \
	New object("name"; "Amount_Col"; "width"; 200; "isText"; False))
$spareTarget_t:=Fnd_Out_SpareWidthTarget("text"; $spareColumns_c)
Fnd_Test_Assert($spareTarget_t="Amount_Col"; "text with no text column should fall back to the last but returns \""+$spareTarget_t+"\"")
$spareTarget_t:=Fnd_Out_SpareWidthTarget("text"; New collection)
Fnd_Test_Assert($spareTarget_t=""; "an empty collection should return \"\" for text but returns \""+$spareTarget_t+"\"")
$spareTarget_t:=Fnd_Out_SpareWidthTarget("last"; New collection)
Fnd_Test_Assert($spareTarget_t=""; "an empty collection should return \"\" for last but returns \""+$spareTarget_t+"\"")
$spareTarget_t:=Fnd_Out_SpareWidthTarget("sideways"; $spareColumns_c)
Fnd_Test_Assert($spareTarget_t=""; "an unknown mode should read as none but returns \""+$spareTarget_t+"\"")

//MARK:- Fnd_Out_AllowCustomColumns / Fnd_Out_CustomAllowed: application AND table AND list (FND-72)

Fnd.out.currentTable:=Table(->[Fnd_Pref])
Fnd.out.lbox:=New object("columns"; New collection)
Fnd.out.devConfig:=New object("Fnd_Pref"; Fnd_Out_DevConfigLoad(Table(->[Fnd_Pref]); Folder(Temporary folder; fk platform path).folder("Fnd_Out_Test_NoSuchFolder")))  // All defaults
Fnd.out.allowCustom:=True
Fnd.out.allowCustomSet:=False
Use (Storage.Fnd.Out.defaults)
	OB REMOVE(Storage.Fnd.Out.defaults; "allowCustom")
End use

Fnd_Test_Assert(Fnd_Out_CustomAllowed(); "with nothing set custom columns should be allowed")
Fnd_Test_Assert(Fnd_Out_AllowCustomColumns(); "reading Fnd_Out_AllowCustomColumns with nothing set should give True")
Fnd_Test_Assert(Not(Bool(Fnd.out.allowCustomSet)); "reading must not mark the list's value as set")

Fnd_Test_Assert(Fnd_Out_Default("allowCustom"; "no")=Null; "a Text should be refused for allowCustom")
Fnd_Test_Assert(Fnd_Out_CustomAllowed(); "a refused value should change nothing")
Fnd_Out_Default("allowCustom"; False)
Fnd_Test_Assert(Not(Fnd_Out_CustomAllowed()); "an application default of False should forbid custom columns")
Fnd_Test_Assert(Not(Fnd_Out_ViewOptionsState().allowCustom); "the palette's state should carry allowCustom False")
Fnd_Out_AllowCustomColumns(True)
Fnd_Test_Assert(Not(Fnd_Out_CustomAllowed()); "a list's True must not override the application default")
Fnd_Out_Default("allowCustom"; True)
Fnd_Test_Assert(Fnd_Out_CustomAllowed(); "application True, table True and list True should allow")
Fnd_Test_Assert(Fnd_Out_ViewOptionsState().allowCustom; "the palette's state should carry allowCustom True")

Fnd.out.devConfig.Fnd_Pref.allowCustomColumns:=False
Fnd_Test_Assert(Not(Fnd_Out_CustomAllowed()); "a table file of False should forbid custom columns")
Fnd.out.devConfig.Fnd_Pref.allowCustomColumns:=True

Fnd_Test_Assert(Not(Fnd_Out_AllowCustomColumns(False)); "setting the list to False should return False")
Fnd_Test_Assert(Bool(Fnd.out.allowCustomSet); "setting the list's value should mark it set")
Fnd_Test_Assert(Not(Fnd_Out_CustomAllowed()); "a list value of False should forbid custom columns")
Fnd_Test_Assert(Not(Fnd_Out_AllowCustomColumns()); "reading back should give False")
Fnd_Out_ApplyDefaults(Fnd.out.currentTable)
Fnd_Test_Assert(Not(Fnd_Out_CustomAllowed()); "ApplyDefaults must leave the list's own choice alone")
Fnd.out.allowCustomSet:=False
Fnd_Test_Assert(Fnd_Out_CustomAllowed(); "a list value that was never set must not be consulted")

Fnd_Out_Default("allowCustom"; False)
Fnd_Out_ApplyDefaults(Fnd.out.currentTable)
Fnd_Test_Assert(Not(Bool(Fnd.out.allowCustom)); "ApplyDefaults should seed Fnd.out.allowCustom from the application default")
Fnd_Out_Default("allowCustom"; True)

// Off behaviour: the formula actions are refused, silently, and nothing else is
$status_o:=Fnd_Out_CustomGate("addFormula")
Fnd_Test_Assert($status_o.success; "with custom columns on addFormula should pass")
Fnd_Out_AllowCustomColumns(False)
For each ($result_t; New collection("addFormula"; "editFormula"; "changeFormula"; "removeFormula"; "formulaBox"))
	$status_o:=Fnd_Out_CustomGate($result_t)
	Fnd_Test_Assert(Not($status_o.success) && ($status_o.error="custom columns are off"); $result_t+" should be refused with custom columns off")
End for each
For each ($result_t; New collection("apply"; "layout"; "column"; "offer"; "resetAppearance"))
	Fnd_Test_Assert(Fnd_Out_CustomGate($result_t).success; $result_t+" should pass with custom columns off")
End for each
Fnd.out.allowCustomSet:=False

Fnd.out.devConfig:=New object
$appearanceFolder_folder:=Folder(Temporary folder; fk platform path).folder("Fnd_Out_Test_AllowCustom")
If ($appearanceFolder_folder.exists)
	$appearanceFolder_folder.delete(fk recursive)
End if
$appearanceFolder_folder.create()
Fnd_Test_Assert(Fnd_Out_DevConfigLoad(Table(->[Fnd_Pref]); $appearanceFolder_folder).allowCustomColumns=True; "allowCustomColumns should default to True")
$appearanceFolder_folder.file("Fnd_Pref.json").setText("{\"allowCustomColumns\":false}"; "UTF-8")
Fnd_Test_Assert(Fnd_Out_DevConfigLoad(Table(->[Fnd_Pref]); $appearanceFolder_folder).allowCustomColumns=False; "a file's allowCustomColumns of false should load")
$appearanceFolder_folder.file("Fnd_Pref.json").setText("{\"offer\":{}}"; "UTF-8")
Fnd_Test_Assert(Fnd_Out_DevConfigLoad(Table(->[Fnd_Pref]); $appearanceFolder_folder).allowCustomColumns=True; "a file without allowCustomColumns should default to True")
$appearanceFolder_folder.delete(fk recursive)
Fnd.out.allowCustom:=True
Fnd.out.allowCustomSet:=False

Use (Storage.Fnd.Out.defaults)
	For each ($result_t; OB Keys(Storage.Fnd.Out.defaults))
		OB REMOVE(Storage.Fnd.Out.defaults; $result_t)
	End for each
	For each ($result_t; OB Keys($savedAppearance_o))
		Storage.Fnd.Out.defaults[$result_t]:=$savedAppearance_o[$result_t]
	End for each
End use
Fnd.out.devConfig:=New object
Fnd.out.columnFontName:=Storage.font.largeName
Fnd.out.columnFontSize:=Storage.font.listItem
Fnd.out.columnRowPixels:=0
Fnd.out.fillColor:=Null
Fnd.out.altFillColor:=Null
Fnd.out.maxColumns:=5

//MARK:- Popup labels: ornamental parentheses and the three-section Layout popup (FND-72)
Fnd_Test_Assert(Fnd_Out_PopupParens("edited")=(Char(0x2768)+"edited"+Char(0x2769)); "PopupParens should wrap in U+2768/U+2769")
$layouts_c:=New collection(New object("name"; "Standard"; "kind"; "standard"); New object("name"; "Mine"; "kind"; "user"); New object("name"; "Team"; "kind"; "shared"))
$items_c:=Fnd_Out_LayoutPopupValues($layouts_c; "Mine"; True; False)
Fnd_Test_Assert($items_c.length=9; "without developer mode the popup should hold 3 layouts, a rule and 5 actions but holds "+String($items_c.length))
Fnd_Test_Assert($items_c[1].text="Mine (edited)"; "the edited layout should read Mine (edited)")
Fnd_Test_Assert(Bool($items_c[1].current) && Not(Bool($items_c[0].current)); "only the layout in force should be flagged current")
Fnd_Test_Assert($items_c[2].text="Team (Shared)"; "a shared layout should carry the Shared marker")
Fnd_Test_Assert(($items_c[3].text="-") && ($items_c[3].kind="separator"); "the layouts should be followed by a - separator")
Fnd_Test_Assert(Bool($items_c.query("name = :1"; "delete").first().enabled); "Delete should be enabled for a user layout")
Fnd_Test_Assert(Not(Bool(Fnd_Out_LayoutPopupValues(New collection(New object("name"; "Standard"; "kind"; "builtin")); "Standard"; False; False).query("name = :1"; "delete").first().enabled)); "Delete should be present but not enabled for a built-in layout")
Fnd_Test_Assert($items_c.extract("text").indexOf("Save as Application Layout…")<0; "Application Layout actions should be absent outside developer mode")
$items_c:=Fnd_Out_LayoutPopupValues($layouts_c; "Standard"; False; True)
Fnd_Test_Assert($items_c.length=12; "in developer mode the popup should hold 12 items but holds "+String($items_c.length))
Fnd_Test_Assert($items_c.query("kind = :1"; "separator").length=2; "developer mode should give two separators")
Fnd_Test_Assert($items_c[9].text="-"; "a - separator should open the Application Layout section")
Fnd_Test_Assert($items_c[11].text="Delete Application Layout"; "the last item should be Delete Application Layout but is "+$items_c[11].text)

//MARK:- Search box: Fnd_Out_SearchDate (FND-81)
$searchYear_i:=Year of(Current date)
$searchMonth_i:=Month of(Current date)

For each ($searchText_t; New collection(""; "   "; "abc"; "hello world"; "4/"; "/4"))
	$searchActual_d:=Fnd_Out_SearchDate($searchText_t)
	Fnd_Test_Assert($searchActual_d=!00-00-00!; "SearchDate(\""+$searchText_t+"\") should be the blank date but gave "+String($searchActual_d; ISO date))
End for each

// The words come from the Fnd_IO strings, which load when Fnd_IO initialises
Fnd_IO_Init
$searchActual_d:=Fnd_Out_SearchDate(Fnd_Loc_GetString("Fnd_IO"; "SearchToday"))
Fnd_Test_Assert($searchActual_d=Current date; "the localised word for today (\""+Fnd_Loc_GetString("Fnd_IO"; "SearchToday")+"\") should give today but gave "+String($searchActual_d; ISO date))
$searchActual_d:=Fnd_Out_SearchDate("  "+Fnd_Loc_GetString("Fnd_IO"; "SearchToday")+"  ")
Fnd_Test_Assert($searchActual_d=Current date; "today with surrounding spaces should still give today")
$searchActual_d:=Fnd_Out_SearchDate(Fnd_Loc_GetString("Fnd_IO"; "SearchYesterday"))
Fnd_Test_Assert($searchActual_d=(Current date-1); "the localised word for yesterday should give yesterday but gave "+String($searchActual_d; ISO date))

// A bare number is that day of the current month, when the month has one
$searchDaysInMonth_i:=Day of(Add to date(!00-00-00!; $searchYear_i; $searchMonth_i+1; 1)-1)
For each ($searchDay_i; New collection(1; 5; 15; 28; 29; 30; 31))
	$searchExpected_d:=!00-00-00!
	If ($searchDay_i<=$searchDaysInMonth_i)
		$searchExpected_d:=Add to date(!00-00-00!; $searchYear_i; $searchMonth_i; $searchDay_i)
	End if 
	$searchActual_d:=Fnd_Out_SearchDate(String($searchDay_i))
	Fnd_Test_Assert($searchActual_d=$searchExpected_d; "SearchDate(\""+String($searchDay_i)+"\") should be "+String($searchExpected_d; ISO date)+" but gave "+String($searchActual_d; ISO date))
End for each
$searchActual_d:=Fnd_Out_SearchDate("05")
Fnd_Test_Assert($searchActual_d=Add to date(!00-00-00!; $searchYear_i; $searchMonth_i; 5); "SearchDate(\"05\") should be the 5th of this month but gave "+String($searchActual_d; ISO date))
$searchActual_d:=Fnd_Out_SearchDate("  15  ")
Fnd_Test_Assert($searchActual_d=Add to date(!00-00-00!; $searchYear_i; $searchMonth_i; 15); "SearchDate(\"  15  \") should ignore the spaces but gave "+String($searchActual_d; ISO date))

// A full date, in ISO form and in the system's short format
Fnd_Test_Assert(Fnd_Out_SearchDate("2026-03-04")=!2026-03-04!; "the ISO text 2026-03-04 should read as itself but gave "+String(Fnd_Out_SearchDate("2026-03-04"); ISO date))
Fnd_Test_Assert(Fnd_Out_SearchDate("1999-12-31")=!1999-12-31!; "the ISO text 1999-12-31 should read as itself but gave "+String(Fnd_Out_SearchDate("1999-12-31"); ISO date))
$searchText_t:=String(!2026-03-04!; System date short)
Fnd_Test_Assert(Fnd_Out_SearchDate($searchText_t)=!2026-03-04!; "the system short date \""+$searchText_t+"\" should read as 2026-03-04 but gave "+String(Fnd_Out_SearchDate($searchText_t); ISO date))

// Day and month, in the order the system writes them
GET SYSTEM FORMAT(Short date day position; $searchDayPosition_t)
GET SYSTEM FORMAT(Short date month position; $searchMonthPosition_t)
If (Num($searchDayPosition_t)<Num($searchMonthPosition_t))
	$searchFirst_i:=4
	$searchSecond_i:=11
Else 
	$searchFirst_i:=11
	$searchSecond_i:=4
End if 
$searchExpected_d:=Add to date(!00-00-00!; $searchYear_i; 11; 4)
For each ($searchText_t; New collection("/"; "."; "-"))
	$searchActual_d:=Fnd_Out_SearchDate(String($searchFirst_i)+$searchText_t+String($searchSecond_i))
	Fnd_Test_Assert($searchActual_d=$searchExpected_d; "SearchDate(\""+String($searchFirst_i)+$searchText_t+String($searchSecond_i)+"\") should be "+String($searchExpected_d; ISO date)+" but gave "+String($searchActual_d; ISO date))
End for each
$searchActual_d:=Fnd_Out_SearchDate(String($searchFirst_i; "00")+"/"+String($searchSecond_i; "00"))
Fnd_Test_Assert($searchActual_d=$searchExpected_d; "a zero-padded day and month should read the same but gave "+String($searchActual_d; ISO date))

// Out-of-range values give the blank date, whatever the system's order
For each ($searchText_t; New collection("0"; "00"; "32"; "99"; "0/0"; "0/5"; "5/0"; "13/13"; "99/99"; "32/1"; "1/32"; "31/2"; "2/31"))
	$searchActual_d:=Fnd_Out_SearchDate($searchText_t)
	Fnd_Test_Assert($searchActual_d=!00-00-00!; "SearchDate(\""+$searchText_t+"\") is out of range and should be blank but gave "+String($searchActual_d; ISO date))
End for each

//MARK:- Search box: Fnd_Out_AddSearchField (FND-81)
// The module's declarations are put back at the end of the search tests.
$savedSearchFields_c:=Fnd.out.searchFields
Fnd.out.searchFields:=New collection

Fnd_Out_AddSearchField(->[Fnd_Pref]Name)
Fnd_Test_Assert(Fnd.out.searchFields.length=1; "a pointer should declare one field but declared "+String(Fnd.out.searchFields.length))
Fnd_Test_Assert(String(Fnd.out.searchFields[0].path)="Name"; "a pointer should declare its field name but declared \""+String(Fnd.out.searchFields[0].path)+"\"")
Fnd_Test_Assert(String(Fnd.out.searchFields[0].operator)="begins"; "the default operator should be begins but is \""+String(Fnd.out.searchFields[0].operator)+"\"")
Fnd_Test_Assert(String(Fnd.out.searchFields[0].title)#""; "a declared field should carry a title")

Fnd_Out_AddSearchField(->[Fnd_Pref]Owner; "contains")
Fnd_Test_Assert(Fnd.out.searchFields.length=2; "a second pointer should add a second field")
Fnd_Test_Assert((String(Fnd.out.searchFields[1].path)="Owner") && (String(Fnd.out.searchFields[1].operator)="contains"); "a pointer with contains should keep it")

Fnd_Out_AddSearchField("Value"; "KeyWord")
Fnd_Test_Assert(Fnd.out.searchFields.length=3; "a text path should declare a field")
Fnd_Test_Assert((String(Fnd.out.searchFields[2].path)="Value") && (String(Fnd.out.searchFields[2].operator)="keyword"); "a text path should keep its path and lower-case the operator but gave \""+String(Fnd.out.searchFields[2].path)+"\"/\""+String(Fnd.out.searchFields[2].operator)+"\"")

Fnd_Out_AddSearchField("contact.LastName")
Fnd_Test_Assert((String(Fnd.out.searchFields[3].path)="contact.LastName") && (String(Fnd.out.searchFields[3].operator)="begins"); "a dotted path should be kept whole with the default operator")

Fnd_Out_AddSearchField("Name"; "bogus")
Fnd_Test_Assert(String(Fnd.out.searchFields[4].operator)="begins"; "an unknown operator should fall back to begins but is \""+String(Fnd.out.searchFields[4].operator)+"\"")

Fnd_Out_AddSearchField(New object("fo_field"; "Owner"; "fo_operator"; "exact"); "contains")
Fnd_Test_Assert(Fnd.out.searchFields.length=6; "an object should declare a field")
Fnd_Test_Assert((String(Fnd.out.searchFields[5].path)="Owner") && (String(Fnd.out.searchFields[5].operator)="exact"); "the object's operator should outrank the second parameter but is \""+String(Fnd.out.searchFields[5].operator)+"\"")

Fnd_Out_AddSearchField(New object("fo_field"; "Name"); "contains")
Fnd_Test_Assert(String(Fnd.out.searchFields[6].operator)="contains"; "an object with no operator should take the second parameter but has \""+String(Fnd.out.searchFields[6].operator)+"\"")

Fnd_Out_AddSearchField(New object("fo_field"; "Name"))
Fnd_Test_Assert(String(Fnd.out.searchFields[7].operator)="begins"; "an object with no operator and no second parameter should begin")

Fnd_Out_AddSearchField(->[Fnd_Pref]Name; ""; "Pref name")
Fnd_Test_Assert((String(Fnd.out.searchFields[8].operator)="begins") && (String(Fnd.out.searchFields[8].title)="Pref name"); "a pointer with an empty operator and a title should begin and keep the title but gave \""+String(Fnd.out.searchFields[8].operator)+"\"/\""+String(Fnd.out.searchFields[8].title)+"\"")

Fnd_Out_AddSearchField("contact.LastName"; "contains"; "Customer")
Fnd_Test_Assert((String(Fnd.out.searchFields[9].operator)="contains") && (String(Fnd.out.searchFields[9].title)="Customer"); "a text path with a title should keep it but gave \""+String(Fnd.out.searchFields[9].operator)+"\"/\""+String(Fnd.out.searchFields[9].title)+"\"")

Fnd_Out_AddSearchField(New object("fo_field"; "contact.LastName"; "fo_title"; "Buyer"))
Fnd_Test_Assert(String(Fnd.out.searchFields[10].title)="Buyer"; "an object's fo_title should be the title but is \""+String(Fnd.out.searchFields[10].title)+"\"")

Fnd_Out_AddSearchField(New object("fo_field"; "contact.LastName"; "fo_title"; "Buyer"); "begins"; "Customer")
Fnd_Test_Assert(String(Fnd.out.searchFields[11].title)="Buyer"; "the object's fo_title should outrank the third parameter but the title is \""+String(Fnd.out.searchFields[11].title)+"\"")

Fnd_Out_AddSearchField("contact.LastName"; "begins"; "")
Fnd_Test_Assert(String(Fnd.out.searchFields[12].title)="LastName"; "an empty title should fall back to the path's last segment but is \""+String(Fnd.out.searchFields[12].title)+"\"")

$searchSavedTable_i:=Num(Fnd.out.currentTable)
Fnd.out.currentTable:=Table(->[Fnd_Pref])
Fnd_Out_AddSearchField("Owner")
Fnd_Test_Assert(String(Fnd.out.searchFields[13].title)=Fnd_VS_FieldName(->[Fnd_Pref]Owner); "a path's default title should be the virtual field name \""+Fnd_VS_FieldName(->[Fnd_Pref]Owner)+"\" but is \""+String(Fnd.out.searchFields[13].title)+"\"")
Fnd_Out_AddSearchField("NoSuch.Name")
Fnd_Test_Assert(String(Fnd.out.searchFields[14].title)="Name"; "an unresolvable path should fall back to its last segment but the title is \""+String(Fnd.out.searchFields[14].title)+"\"")
Fnd.out.currentTable:=$searchSavedTable_i

$searchFirst_i:=Fnd.out.searchFields.length
Fnd_Out_AddSearchField("")
Fnd_Out_AddSearchField(New object("fo_operator"; "contains"))
Fnd_Out_AddSearchField(New object)
Fnd_Out_AddSearchField(42)
Fnd_Test_Assert(Fnd.out.searchFields.length=$searchFirst_i; "an empty path, an object without fo_field and another type should declare nothing but the count went from "+String($searchFirst_i)+" to "+String(Fnd.out.searchFields.length))

//MARK:- Search box: Fnd_Out_SearchHelp (FND-81)
Fnd.out.searchFields:=New collection(New object("title"; "LastName"); New object("title"; "FirstName"); New object("title"; "Company"))
Fnd_Test_Assert(Fnd_Out_SearchHelp="LastName, FirstName, Company"; "the help tip should list every field but is \""+Fnd_Out_SearchHelp+"\"")
Fnd_Test_Assert(Fnd_Out_SearchHelp(100)="LastName, FirstName, Company"; "a hint with room should list every field but is \""+Fnd_Out_SearchHelp(100)+"\"")
Fnd_Test_Assert(Fnd_Out_SearchHelp(20)="LastName, FirstName…"; "a short hint should keep the names that fit but is \""+Fnd_Out_SearchHelp(20)+"\"")
Fnd_Test_Assert(Fnd_Out_SearchHelp(5)="LastName…"; "a very short hint should still name the first field but is \""+Fnd_Out_SearchHelp(5)+"\"")
Fnd.out.searchFields:=New collection(New object("title"; "AVeryLongFieldNameIndeedForThisBox"))
Fnd_Test_Assert(Fnd_Out_SearchHelp(20)="AVeryLongFieldNameIndeedForThisBox"; "a single name should not be shortened but is \""+Fnd_Out_SearchHelp(20)+"\"")

//MARK:- Search box: Fnd_Out_SearchFieldType (FND-81)
$searchDataClass_o:=ds.Fnd_Pref
Fnd_Test_Assert((Fnd_Out_SearchFieldType($searchDataClass_o; "Name")=Is text) || (Fnd_Out_SearchFieldType($searchDataClass_o; "Name")=Is alpha field); "Name should be a text field but is type "+String(Fnd_Out_SearchFieldType($searchDataClass_o; "Name")))
Fnd_Test_Assert((Fnd_Out_SearchFieldType($searchDataClass_o; "Value")=Is text) || (Fnd_Out_SearchFieldType($searchDataClass_o; "Value")=Is alpha field); "Value should be a text field but is type "+String(Fnd_Out_SearchFieldType($searchDataClass_o; "Value")))
$searchFirst_i:=Fnd_Out_SearchFieldType($searchDataClass_o; "Type")
Fnd_Test_Assert(($searchFirst_i=Is integer) || ($searchFirst_i=Is longint) || ($searchFirst_i=Is integer 64 bits); "Type should be a whole-number field but is type "+String($searchFirst_i))
$searchFirst_i:=Fnd_Out_SearchFieldType($searchDataClass_o; "ID")
Fnd_Test_Assert(($searchFirst_i=Is integer) || ($searchFirst_i=Is longint) || ($searchFirst_i=Is integer 64 bits); "ID should be a whole-number field but is type "+String($searchFirst_i))
For each ($searchText_t; New collection(""; "."; "NoSuchField"; "Name.Value"; "NoSuch.Name"; "ID.x"))
	$searchFirst_i:=Fnd_Out_SearchFieldType($searchDataClass_o; $searchText_t)
	Fnd_Test_Assert($searchFirst_i=-1; "the path \""+$searchText_t+"\" does not resolve and should give -1 but gave "+String($searchFirst_i))
End for each

//MARK:- Search box: Fnd_Grid_FieldPointer (FND-81)
$searchPointer_ptr:=Fnd_Grid_FieldPointer($searchDataClass_o; "Name")
Fnd_Test_Assert($searchPointer_ptr=(->[Fnd_Pref]Name); "the path Name should give a pointer to [Fnd_Pref]Name but the pointer is "+Choose(Is nil pointer($searchPointer_ptr); "nil"; "another field"))
For each ($searchText_t; New collection(""; "NoSuchField"; "Name.Value"; "NoSuch.Name"))
	$searchPointer_ptr:=Fnd_Grid_FieldPointer($searchDataClass_o; $searchText_t)
	Fnd_Test_Assert(Is nil pointer($searchPointer_ptr); "the path \""+$searchText_t+"\" does not resolve to a field and should give a nil pointer but gave "+Choose(Is nil pointer($searchPointer_ptr); "nil"; "a pointer"))
End for each

//MARK:- Search box: Fnd_Out_SearchHint (FND-81)
$searchSavedHint_t:=String(Fnd.out.searchHint)
$searchSavedTooltip_t:=String(Fnd.out.searchTooltip)
Fnd_Out_SearchHint("Hint"; "Tip")
Fnd_Test_Assert((String(Fnd.out.searchHint)="Hint") && (String(Fnd.out.searchTooltip)="Tip"); "the hint and tooltip should be stored as \"Hint\" and \"Tip\" but are \""+String(Fnd.out.searchHint)+"\" and \""+String(Fnd.out.searchTooltip)+"\"")
Fnd_Out_SearchHint("Only hint")
Fnd_Test_Assert((String(Fnd.out.searchHint)="Only hint") && (String(Fnd.out.searchTooltip)=""); "a hint alone should leave the tooltip empty but they are \""+String(Fnd.out.searchHint)+"\" and \""+String(Fnd.out.searchTooltip)+"\"")
Fnd.out.searchHint:=$searchSavedHint_t
Fnd.out.searchTooltip:=$searchSavedTooltip_t

//MARK:- Search box: Fnd_Out_SearchQuery (FND-81)
// The rows are this test's own: one Owner value marks them, they are dropped at
//   the end, and every result is narrowed to that Owner, so whatever else the
//   table holds cannot disturb the counts.
$searchOwner_t:="FndOutSearchTest"
ds.Fnd_Pref.query("Owner = :1"; $searchOwner_t).drop()
$searchSaved_b:=True
For each ($searchRow_o; New collection(New object("name"; "zqfoo bar"; "type"; 7001); New object("name"; "bar zqfoo"; "type"; 7002); New object("name"; "zqfoo"; "type"; 7003); New object("name"; "xzqfoox"; "type"; 7004)))
	$searchEntity_e:=ds.Fnd_Pref.new()
	If ($searchEntity_e.ID=0)
		$searchEntity_e.ID:=Sequence number([Fnd_Pref])
	End if 
	$searchEntity_e.Owner:=$searchOwner_t
	$searchEntity_e.Name:=$searchRow_o.name
	$searchEntity_e.Type:=$searchRow_o.type
	$searchStatus_o:=$searchEntity_e.save()
	$searchSaved_b:=$searchSaved_b && $searchStatus_o.success
End for each
Fnd_Test_Assert($searchSaved_b; "the four search rows should have saved")

// Operators on a text field; the narrowed result is listed by Type
Fnd.out.searchFields:=New collection
Fnd_Out_AddSearchField("Name")
$searchTypes_c:=Fnd_Out_SearchQuery(ds.Fnd_Pref; "zqfoo").query("Owner = :1"; $searchOwner_t).orderBy("Type").extract("Type")
Fnd_Test_Assert(JSON Stringify($searchTypes_c)="[7001,7003]"; "begins zqfoo should find rows 7001 and 7003 but found "+JSON Stringify($searchTypes_c))

Fnd.out.searchFields:=New collection
Fnd_Out_AddSearchField("Name"; "contains")
$searchTypes_c:=Fnd_Out_SearchQuery(ds.Fnd_Pref; "zqfoo").query("Owner = :1"; $searchOwner_t).orderBy("Type").extract("Type")
Fnd_Test_Assert(JSON Stringify($searchTypes_c)="[7001,7002,7003,7004]"; "contains zqfoo should find all four rows but found "+JSON Stringify($searchTypes_c))

Fnd.out.searchFields:=New collection
Fnd_Out_AddSearchField("Name"; "keyword")
$searchTypes_c:=Fnd_Out_SearchQuery(ds.Fnd_Pref; "zqfoo").query("Owner = :1"; $searchOwner_t).orderBy("Type").extract("Type")
Fnd_Test_Assert(JSON Stringify($searchTypes_c)="[7001,7002,7003]"; "keyword zqfoo should find the three rows with it as a whole word but found "+JSON Stringify($searchTypes_c))

Fnd.out.searchFields:=New collection
Fnd_Out_AddSearchField("Name"; "exact")
$searchTypes_c:=Fnd_Out_SearchQuery(ds.Fnd_Pref; "zqfoo").query("Owner = :1"; $searchOwner_t).orderBy("Type").extract("Type")
Fnd_Test_Assert(JSON Stringify($searchTypes_c)="[7003]"; "exact zqfoo should find only row 7003 but found "+JSON Stringify($searchTypes_c))
$searchTypes_c:=Fnd_Out_SearchQuery(ds.Fnd_Pref; "zqfo@").query("Owner = :1"; $searchOwner_t).extract("Type")
Fnd_Test_Assert($searchTypes_c.length=0; "exact should take @ literally, so zqfo@ should find nothing but found "+JSON Stringify($searchTypes_c))
$searchTypes_c:=Fnd_Out_SearchQuery(ds.Fnd_Pref; "ZQFOO").query("Owner = :1"; $searchOwner_t).extract("Type")
Fnd_Test_Assert($searchTypes_c.length=1; "exact should ignore case, so ZQFOO should find one row but found "+JSON Stringify($searchTypes_c))

// A number field is searched only when the text is a number
Fnd.out.searchFields:=New collection
Fnd_Out_AddSearchField("Type")
For each ($searchText_t; New collection("7002"; "7002.0"; "+7002"))
	$searchTypes_c:=Fnd_Out_SearchQuery(ds.Fnd_Pref; $searchText_t).query("Owner = :1"; $searchOwner_t).extract("Type")
	Fnd_Test_Assert(JSON Stringify($searchTypes_c)="[7002]"; "the number text \""+$searchText_t+"\" should find row 7002 but found "+JSON Stringify($searchTypes_c))
End for each
For each ($searchText_t; New collection("zqfoo"; "7002x"; "x7002"; "70 02"; ""; "2026-11-04"))
	$searchResult_es:=Fnd_Out_SearchQuery(ds.Fnd_Pref; $searchText_t)
	Fnd_Test_Assert($searchResult_es.length=0; "the text \""+$searchText_t+"\" is not a number, so a number field alone should find nothing but found "+String($searchResult_es.length))
End for each

// Declared fields are ORed, each taking only the text it can
Fnd.out.searchFields:=New collection
Fnd_Out_AddSearchField("Name")
Fnd_Out_AddSearchField("Type")
$searchTypes_c:=Fnd_Out_SearchQuery(ds.Fnd_Pref; "7004").query("Owner = :1"; $searchOwner_t).extract("Type")
Fnd_Test_Assert(JSON Stringify($searchTypes_c)="[7004]"; "number text with a text and a number field should match the number field but found "+JSON Stringify($searchTypes_c))
$searchTypes_c:=Fnd_Out_SearchQuery(ds.Fnd_Pref; "zqfoo").query("Owner = :1"; $searchOwner_t).orderBy("Type").extract("Type")
Fnd_Test_Assert(JSON Stringify($searchTypes_c)="[7001,7003]"; "non-number text with a text and a number field should match the text field only but found "+JSON Stringify($searchTypes_c))

// No usable declared field: the result is empty
Fnd.out.searchFields:=New collection
$searchResult_es:=Fnd_Out_SearchQuery(ds.Fnd_Pref; "zqfoo")
Fnd_Test_Assert($searchResult_es.length=0; "with no declared field the result should be empty but holds "+String($searchResult_es.length))
Fnd_Out_AddSearchField("NoSuchField")
$searchResult_es:=Fnd_Out_SearchQuery(ds.Fnd_Pref; "zqfoo")
Fnd_Test_Assert($searchResult_es.length=0; "a field that does not resolve should be ignored and the result empty but it holds "+String($searchResult_es.length))

// The declared fields are put back, and the rows dropped
Fnd.out.searchFields:=$savedSearchFields_c
ds.Fnd_Pref.query("Owner = :1"; $searchOwner_t).drop()
Fnd_Test_Assert(ds.Fnd_Pref.query("Owner = :1"; $searchOwner_t).length=0; "the search test rows should have been dropped")

//MARK:- ORDA optimization context on the list's selection

// Fnd_Out_OpenDialog needs an open form, so the selection is built here the
//   way it builds it: from the table's current selection, with a context
//   label made from the table's name. A context is only learned in
//   client-server, so standalone its attribute list is empty text.
$contextLabel_t:="Fnd_Out:"+Table name(->[Fnd_Pref])
Fnd_Test_Assert($contextLabel_t="Fnd_Out:Fnd_Pref"; "the context label should follow the table as \"Fnd_Out:Fnd_Pref\" but is \""+$contextLabel_t+"\"")

$contextSelection_es:=Create entity selection([Fnd_Pref]; New object("context"; $contextLabel_t))
Fnd_Test_Assert($contextSelection_es#Null; "Create entity selection with a context label should return a selection")
Fnd_Test_Assert($contextSelection_es.getDataClass().getInfo().name="Fnd_Pref"; "the selection should belong to Fnd_Pref but belongs to "+$contextSelection_es.getDataClass().getInfo().name)
Fnd_Test_Assert($contextSelection_es.length=Records in selection([Fnd_Pref]); "the selection should hold the current selection's "+String(Records in selection([Fnd_Pref]))+" records but holds "+String($contextSelection_es.length))
Fnd_Test_Assert(Value type($contextSelection_es.getRemoteContextAttributes())=Is text; "getRemoteContextAttributes should return text")
If (Application type#4D Remote mode)
	Fnd_Test_Assert($contextSelection_es.getRemoteContextAttributes()=""; "standalone, no context is learned, so the attribute list should be empty but is \""+$contextSelection_es.getRemoteContextAttributes()+"\"")
End if

//MARK:- Standard layout override in the developer file (Save follows the layout's kind)

$standardFolder_folder:=Folder(Temporary folder; fk platform path).folder("Fnd_Out_Test_Standard")
If ($standardFolder_folder.exists)
	$standardFolder_folder.delete(fk recursive)
End if
$standardFolder_folder.create()

// A fresh configuration has no Standard of its own; saving one without leaves the key out of the file
$devConfig_o:=Fnd_Out_DevConfigLoad(Table(->[Fnd_Pref]); $standardFolder_folder)
Fnd_Test_Assert($devConfig_o.standard=Null; "a fresh developer configuration should have no standard layout")
Fnd_Out_DevConfigSave(Table(->[Fnd_Pref]); $devConfig_o; $standardFolder_folder)
Fnd_Test_Assert(Position("\"standard\""; $standardFolder_folder.file("Fnd_Pref.json").getText("UTF-8"))=0; "a Null standard should not be written to the file")

// A saved Standard comes back, and removing it removes the key again
$devConfig_o.standard:=New object("name"; "Standard"; "visibleColumns"; New collection("Name"); "textSize"; 17; "rowHeight"; 2)
Fnd_Out_DevConfigSave(Table(->[Fnd_Pref]); $devConfig_o; $standardFolder_folder)
$devConfig_o:=Fnd_Out_DevConfigLoad(Table(->[Fnd_Pref]); $standardFolder_folder)
Fnd_Test_Assert($devConfig_o.standard#Null; "a saved standard layout should round-trip through the file")
Fnd_Test_Assert($devConfig_o.standard.textSize=17; "the round-tripped standard text size should be 17 but is "+String($devConfig_o.standard.textSize))
$devConfig_o.standard:=Null
Fnd_Out_DevConfigSave(Table(->[Fnd_Pref]); $devConfig_o; $standardFolder_folder)
Fnd_Test_Assert(Position("\"standard\""; $standardFolder_folder.file("Fnd_Pref.json").getText("UTF-8"))=0; "a removed standard should leave the file")
$standardFolder_folder.delete(fk recursive)

// Fnd_Out_LayoutList: the table's own Standard is what Standard means, the programmed one is the fallback
Fnd.out.currentTable:=Table(->[Fnd_Pref])
Fnd.out.standardVisible:=New collection("Name")
Fnd.out.standardTextSize:=12
Fnd.out.devConfig:=New object("Fnd_Pref"; Fnd_Out_DevConfigLoad(Table(->[Fnd_Pref]); Folder(Temporary folder; fk platform path).folder("Fnd_Out_Test_NoSuchFolder")))
$standardEntry_o:=Fnd_Out_LayoutList()[0]
Fnd_Test_Assert($standardEntry_o.textSize=12; "without an override Standard should be the programmed one but its text size is "+String($standardEntry_o.textSize))
Fnd.out.devConfig.Fnd_Pref.standard:=New object("name"; "Standard"; "visibleColumns"; New collection("Value"); "textSize"; 17; "default"; True)
$standardEntry_o:=Fnd_Out_LayoutList()[0]
Fnd_Test_Assert($standardEntry_o.textSize=17; "with an override Standard should take its text size but it is "+String($standardEntry_o.textSize))
Fnd_Test_Assert($standardEntry_o.visibleColumns[0]="Value"; "with an override Standard should take its columns")
Fnd_Test_Assert(($standardEntry_o.kind="standard") && ($standardEntry_o.name="Standard") && Not($standardEntry_o.default); "the override should stay named Standard, of kind standard, and not the default")
Fnd.out.devConfig:=Null

//MARK:- the right-click menu: Prepare, Add, Enable
// $items_c is the menu being built. Nothing is highlighted here, so only New is enabled.
Fnd.out.contextMenu:=New object("items"; New collection; "enabled"; True; "selected"; Null; "row"; 0)
Fnd_Out_ContextMenuPrepare
$items_c:=Fnd.out.contextMenu.items
Fnd_Test_Assert($items_c.length=8; "Prepare should add eight items but added "+String($items_c.length))
Fnd_Test_Assert(($items_c[0].method="Fnd_Rec_NewRecord") && Bool($items_c[0].enabled); "item 1 should be New, enabled")
Fnd_Test_Assert(($items_c[1].title="-") && ($items_c[3].title="-") && ($items_c[5].title="-"); "items 2, 4 and 6 should be separators")
Fnd_Test_Assert(($items_c[2].method="Fnd_Out_EditRecord") && Not(Bool($items_c[2].enabled)); "item 3 should be Edit, disabled with nothing highlighted")
Fnd_Test_Assert(($items_c[4].method="Fnd_Rec_DeleteUserSet") && Not(Bool($items_c[4].enabled)); "item 5 should be Delete, disabled with nothing highlighted")
Fnd_Test_Assert(($items_c[6].method="Fnd_Rec_ShowSubset") && ($items_c[7].method="Fnd_Rec_OmitSubset"); "items 7 and 8 should be Show Subset and Omit Subset")

Fnd_Out_ContextMenuAdd("-")
Fnd_Out_ContextMenuAdd("Archive"; "MyArchiveMethod")
Fnd_Out_ContextMenuAdd("Purge"; "MyPurgeMethod"; False)
Fnd_Out_ContextMenuAdd("")
Fnd_Test_Assert($items_c.length=11; "three Adds and an empty title should leave eleven items but there are "+String($items_c.length))
Fnd_Test_Assert(($items_c[9].title="Archive") && ($items_c[9].method="MyArchiveMethod") && Bool($items_c[9].enabled); "an added item should be enabled unless told otherwise")
Fnd_Test_Assert(Not(Bool($items_c[10].enabled)); "an item added with False should be disabled")

Fnd_Out_ContextMenuEnable(False)
Fnd_Test_Assert(Not(Bool(Fnd.out.contextMenu.enabled)); "Enable(False) should switch the menu off")
Fnd_Out_ContextMenuExecute  // Shows nothing while switched off, and empties the menu
Fnd_Test_Assert(Fnd.out.contextMenu.items.length=0; "Execute should leave the menu empty but it has "+String(Fnd.out.contextMenu.items.length)+" items")
Fnd.out.contextMenu:=New object("items"; New collection; "enabled"; True; "selected"; Null; "row"; 0)

//MARK:- Fnd_Out_ViewOptionsShow
$shown_b:=Fnd_Out_ViewOptionsShow(Fnd_Out_ViewOptionsToolbar)
Fnd_Test_Assert(Not(Fnd_Out_ViewOptionsShow(Fnd_Out_ViewOptionsToolbar; False)); "hiding the toolbar section should report it hidden")
Fnd_Test_Assert(Fnd_Out_ViewOptionsShow(Fnd_Out_ViewOptionsPanel); "hiding the toolbar section should leave the palette shown")
Fnd_Test_Assert(Fnd_Out_ViewOptionsShow(Fnd_Out_ViewOptionsToolbar; True); "showing the toolbar section should report it shown")
Fnd_Out_ViewOptionsShow(Fnd_Out_ViewOptionsToolbar; $shown_b)

//MARK:- Fnd_Out_Table

// Declares the table the columns are for; adds and clears nothing. Foundation's own
//   catalog has one table, so the mismatch needs a host with a second one.
var $tableSavedNum_i; $tableOtherNum_i; $tableLast_i; $tableColumns_i : Integer
var $tableResult_ptr : Pointer
var $tableSavedColumns_o : Object

$tableSavedNum_i:=Fnd.out.currentTable
$tableSavedColumns_o:=Fnd.out.lbox
Fnd.out.lbox:=New object("columns"; New collection)

Fnd.out.currentTable:=Table(->[Fnd_Pref])
$tableResult_ptr:=Fnd_Out_Table
Fnd_Test_Assert((Not(Is nil pointer($tableResult_ptr))) && (Table($tableResult_ptr)=Table(->[Fnd_Pref])); "the getter should return the table being built")

$tableResult_ptr:=Fnd_Out_Table(->[Fnd_Pref])
Fnd_Test_Assert((Not(Is nil pointer($tableResult_ptr))) && (Table($tableResult_ptr)=Table(->[Fnd_Pref])); "declaring the list's own table by pointer should return it")
$tableResult_ptr:=Fnd_Out_Table("fnd_pref")
Fnd_Test_Assert((Not(Is nil pointer($tableResult_ptr))) && (Table($tableResult_ptr)=Table(->[Fnd_Pref])); "declaring the list's own table by name, in any case, should return it")
$tableResult_ptr:=Fnd_Out_Table(Table(->[Fnd_Pref]))
Fnd_Test_Assert((Not(Is nil pointer($tableResult_ptr))) && (Table($tableResult_ptr)=Table(->[Fnd_Pref])); "declaring the list's own table by number should return it")
Fnd_Test_Assert(Fnd.out.lbox.columns.length=0; "declaring a table should add no column")

$tableResult_ptr:=Fnd_Out_Table("NoSuchTable_Fnd_Out")
Fnd_Test_Assert((Not(Is nil pointer($tableResult_ptr))) && (Fnd.out.currentTable=Table(->[Fnd_Pref])); "an unknown table should change nothing")

Fnd_Out_AddField(->[Fnd_Pref]Owner)
$tableColumns_i:=Fnd.out.lbox.columns.length
$tableResult_ptr:=Fnd_Out_Table(->[Fnd_Pref])
Fnd_Test_Assert(Fnd.out.lbox.columns.length=$tableColumns_i; "declaring the table again should leave the columns as they are")

$tableLast_i:=Fnd_Shell_CommandWrapper("Get last table number")
For ($i_i; 1; $tableLast_i)
	If (($tableOtherNum_i=0) && Is table number valid($i_i) && ($i_i#Table(->[Fnd_Pref])))
		$tableOtherNum_i:=$i_i
	End if
End for
If ($tableOtherNum_i>0)
	$tableResult_ptr:=Fnd_Out_Table($tableOtherNum_i)
	Fnd_Test_Assert(Fnd.out.currentTable=Table(->[Fnd_Pref]); "declaring another table should leave the list's table as it was")
	Fnd_Test_Assert(Fnd.out.lbox.columns.length=$tableColumns_i; "declaring another table should leave the columns as they are")
	Fnd_Test_Assert((Not(Is nil pointer($tableResult_ptr))) && (Table($tableResult_ptr)=Table(->[Fnd_Pref])); "declaring another table should still return the list's table")
End if

If (Is nil pointer(Fnd_Gen_CurrentTable))  // Headless: no table is open
	Fnd.out.currentTable:=0
	$tableResult_ptr:=Fnd_Out_Table(->[Fnd_Pref])
	Fnd_Test_Assert(Fnd.out.currentTable=Table(->[Fnd_Pref]); "with no table yet, declaring one should record it")
End if

Fnd.out.currentTable:=$tableSavedNum_i
Fnd.out.lbox:=$tableSavedColumns_o

//MARK:- done

Fnd_Test_End
