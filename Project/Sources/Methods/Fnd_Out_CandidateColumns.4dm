//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_CandidateColumns ($inTableNumber_i : Integer) --> $candidates_c : Collection

// Builds the candidate column list for the View Options picker: every
//   storage attribute of the table itself, plus the storage attributes
//   reached through each related-entity attribute - followed up to five
//   relations deep ("invoice.contact.LastName"; Fnd_Out_MaxRelationDepth
//   changes the limit), never back through a dataclass the path already
//   crossed - plus each related table's own declared formulas
//   (Fnd_Out_OfferFormula) that are written against This, re-rooted onto the
//   relation path ("invoice.contact.fullName()"), plus any
//   column already on Fnd.out.lbox.columns that isn't a plain attribute
//   path (chiefly a "Formula: " column). The primary key is excluded,
//   matching Fnd_Out_AddField's own always-invisible auto-inserted PK
//   column.

// The result is grouped and ordered for the palette, not just built: the
//   table's own fields come first (no header - they're the top block by
//   convention), then one block per relation - each preceded by a header
//   row (isHeader:True, fo_field:"", fo_title the relation name
//   capitalised; group the relation path, e.g. "invoice.contact") - in
//   the order the relations were discovered (a "Custom Columns" block,
//   group "~custom~", holding the formulas the user added, sits between the
//   own table's block and the relations), then a
//   final "Other Columns" block (also header-led) for any folded-in
//   non-attribute column. Fnd_Out_ApplyViewOptions and
//   Fnd_Out_RestoreVisibleColumns both skip isHeader rows - they aren't
//   real columns and carry no fo_field to match against.

// DataClass.getInfo() doesn't enumerate attributes (only .name, .primaryKey,
//   .tableNumber, .exposed - confirmed against the 20 and 21-R3 API docs, so
//   this isn't a version gap). A dataclass's attributes are its own object
//   properties, so OB Keys(ds[dataClassName]) is what actually lists them;
//   ds[dataClassName][attributeName] then gives the per-attribute .kind,
//   .fieldType and .relatedDataClass used below.

// A relation-path candidate's fo_title is the field's Fnd_VS name (Fnd_Grid_FieldName
//   drops everything before the last "." and looks the field up), since its block
//   header supplies the relation context.

// Access: Private

// Parameters:
//   $inTableNumber_i : Integer : The table to build candidates for

// Returns:
//   $candidates_c : Collection : Objects with fo_field, fo_title, fo_type,
//               fo_visible, group, isHeader, (for a calculated column) isFormula
//               and (for a formula the user added) isUser and source

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inTableNumber_i : Integer)->$candidates_c : Collection

var $tableName_t; $pkName_t; $attributeName_t; $relationName_t; $candidateRelation_t; $path_t : Text
var $attribute_o; $step_o; $existing_o; $candidate_o; $headerRow_o; $relationFields_c; $devConfig_o; $relatedConfig_o; $declaredFormula_o; $userFormula_o : Object
var $pending_c; $trail_c; $ownFields_c; $relationNames_c; $otherFields_c; $existingFields_c; $customFields_c; $keptFields_c; $userFormulas_c; $offeredFormulas_c : Collection
var $isUserFormula_b : Boolean
var $formulaIndex_i : Integer
var $alreadyListed_b : Boolean
var $maxDepth_i : Integer

$tableName_t:=Table name($inTableNumber_i)
$pkName_t:=ds[$tableName_t].getInfo().primaryKey

$candidates_c:=New collection  // Flat working list - grouped and ordered at the bottom.
$ownFields_c:=New collection
$relationNames_c:=New collection  // Discovery order, one entry per relation.
$relationFields_c:=New object  // relationName -> Collection of its candidates.
$otherFields_c:=New collection

$devConfig_o:=Fnd_Out_DevConfigForTable($inTableNumber_i)

$maxDepth_i:=5
If (Value type($devConfig_o.maxRelationDepth)=Is real)  // Set by Fnd_Out_MaxRelationDepth; 0 is a real choice
	$maxDepth_i:=$devConfig_o.maxRelationDepth
Else
	If (Value type(Storage.Fnd.Out.defaults.maxRelationDepth)=Is real)  // Fnd_Out_Default's, when the table has none
		$maxDepth_i:=Storage.Fnd.Out.defaults.maxRelationDepth
	End if
End if

// Walked breadth first from the own table, so a relation's block is
//   discovered before the blocks reached through it. A step's path is the
//   relation path that led to it ("" for the own table, "invoice.contact"
//   two hops out) and doubles as its candidates' group. The trail stops a
//   chain from circling back through a dataclass it already crossed, and
//   holds one entry per dataclass, so its length less one is the hops so far.
$pending_c:=New collection(New object("path"; ""; "dataClass"; $tableName_t; "trail"; New collection($tableName_t)))

While ($pending_c.length>0)

	$step_o:=$pending_c.shift()

	// A related table's own declared formulas (Fnd_Out_OfferFormula, or its
	//   Resources/Foundation/Fnd_Out/<Table>.json) are offered through the relation too.
	//   Only one written against This can be re-rooted onto the path:
	//   "This.fullName()" becomes "invoice.contact.fullName()".
	If ($step_o.path#"")

		$relatedConfig_o:=Fnd_Out_DevConfigForTable(ds[$step_o.dataClass].getInfo().tableNumber)

		For each ($declaredFormula_o; $relatedConfig_o.formulas)

			If ($declaredFormula_o.formula="This.@")

				$candidate_o:=New object
				$candidate_o.fo_field:=$step_o.path+"."+Substring($declaredFormula_o.formula; 6)
				$candidate_o.fo_title:=$declaredFormula_o.title
				$candidate_o.fo_type:=$declaredFormula_o.type
				$candidate_o.fo_visible:=False
				$candidate_o.group:=$step_o.path
				$candidate_o.isHeader:=False
				$candidate_o.isFormula:=True
				$relationFields_c[$step_o.path].push($candidate_o)
				$candidates_c.push($candidate_o)

			End if

		End for each

	End if

	For each ($attributeName_t; OB Keys(ds[$step_o.dataClass]))

		$attribute_o:=ds[$step_o.dataClass][$attributeName_t]

		Case of
			: ($attribute_o.kind="storage")

				If ($step_o.path="") && ($attributeName_t=$pkName_t)
					// The own primary key is never a candidate

				Else

					$path_t:=Choose($step_o.path=""; $attributeName_t; $step_o.path+"."+$attributeName_t)

					$candidate_o:=New object
					$candidate_o.fo_field:=$path_t
					$candidate_o.fo_title:=Fnd_Grid_FieldName($path_t; $inTableNumber_i)
					$candidate_o.fo_type:=Fnd_Out_fieldType($path_t)
					$candidate_o.fo_visible:=False
					$candidate_o.group:=$step_o.path
					$candidate_o.isHeader:=False
					$candidates_c.push($candidate_o)

					If ($step_o.path="")
						$ownFields_c.push($candidate_o)
					Else
						$relationFields_c[$step_o.path].push($candidate_o)
					End if

				End if

			: ($attribute_o.kind="relatedEntity") && ($step_o.trail.length<=$maxDepth_i) && ($step_o.trail.indexOf($attribute_o.relatedDataClass)<0)

				$relationName_t:=Choose($step_o.path=""; $attributeName_t; $step_o.path+"."+$attributeName_t)
				$relationFields_c[$relationName_t]:=New collection
				$relationNames_c.push($relationName_t)

				$trail_c:=$step_o.trail.copy()
				$trail_c.push($attribute_o.relatedDataClass)
				$pending_c.push(New object("path"; $relationName_t; "dataClass"; $attribute_o.relatedDataClass; "trail"; $trail_c))

		End case

	End for each

End while

// Mark candidates already displayed, and fold in any defined column that
//   isn't a plain attribute path (a "Formula: " column, most commonly) -
//   listed and toggleable, but never invented: the walk above only ever
//   builds candidates from real attributes.
If (Fnd.out.lbox#Null)

	For each ($existing_o; Fnd.out.lbox.columns)

		If ($existing_o.fo_field#$pkName_t)

			$alreadyListed_b:=False

			For each ($candidate_o; $candidates_c)

				If ($candidate_o.fo_field=$existing_o.fo_field)
					$candidate_o.fo_visible:=$existing_o.fo_visible
					$alreadyListed_b:=True
				End if

			End for each

			If (Not($alreadyListed_b))

				$candidate_o:=New object
				$candidate_o.fo_field:=$existing_o.fo_field
				$candidate_o.fo_title:=$existing_o.fo_title
				$candidate_o.fo_type:=$existing_o.fo_type
				$candidate_o.fo_visible:=$existing_o.fo_visible
				$candidate_o.isHeader:=False
				$candidate_o.isFormula:=True  // Not a plain attribute path - the palette shows it in italics

				// A path through a relation ("contact.reversedFullName()") files
				//   under that relation's block, beside its real attributes;
				//   anything else is a calculation on the table itself and files
				//   under the own block.
				//   The longest matching relation path wins, so
				//   "invoice.contact.fullName()" lands under invoice.contact.
				$relationName_t:=""
				For each ($candidateRelation_t; $relationNames_c)
					If (Position($candidateRelation_t+"."; $existing_o.fo_field)=1) && (Length($candidateRelation_t)>Length($relationName_t))
						$relationName_t:=$candidateRelation_t
					End if
				End for each
				If ($relationName_t#"")
					$candidate_o.group:=$relationName_t
					$relationFields_c[$relationName_t].push($candidate_o)
				Else
					$candidate_o.group:=""
					$ownFields_c.push($candidate_o)
				End if

			End if

		End if

	End for each

End if

// FND-72: a formula the user added is a custom column: it leaves the own block
//   for its own, and no offer rule may hide it.
$userFormulas_c:=Fnd_Out_ViewOptionsLoad().formulas
$customFields_c:=New collection
$keptFields_c:=New collection

For each ($candidate_o; $ownFields_c)

	$userFormula_o:=Null
	If ($candidate_o.fo_field="Formula: @")
		$userFormula_o:=$userFormulas_c.query("formula = :1"; Substring($candidate_o.fo_field; 10)).first()
	End if

	If ($userFormula_o=Null)
		$keptFields_c.push($candidate_o)
	Else
		$candidate_o.group:="~custom~"
		$candidate_o.isUser:=True
		$candidate_o.source:=$userFormula_o.source  // As the user wrote it, for the palette to show
		$candidate_o.offered:=True
		$customFields_c.push($candidate_o)
	End if

End for each

$ownFields_c:=$keptFields_c

// FND-72: developer offer rules (Fnd_Out_HideField/Fnd_Out_OfferField) limit
//   which of the real attributes just walked may be newly added - a column
//   the host itself defined is untouched by them, so only the own and
//   relation blocks are filtered, never $otherFields_c. The host's set is
//   Fnd.out.standardFields, captured by Fnd_Out_OpenDialog before anything
//   else touched the list: Fnd.out.lbox.columns itself also holds every
//   column the palette has since switched on, and those must stay hideable.
//   Headless callers with no open list fall back to the live columns.
$existingFields_c:=New collection
If (Fnd.out.standardFields#Null)
	$existingFields_c:=Fnd.out.standardFields
Else
	If (Fnd.out.lbox#Null)
		$existingFields_c:=Fnd.out.lbox.columns.extract("fo_field")
	End if
End if

$ownFields_c:=Fnd_Out_ApplyOfferRules($ownFields_c; $devConfig_o; $existingFields_c)

For each ($relationName_t; $relationNames_c)
	$relationFields_c[$relationName_t]:=Fnd_Out_ApplyOfferRules($relationFields_c[$relationName_t]; $devConfig_o; $existingFields_c)
End for each

// FND-72: a developer-declared formula (Fnd_Out_OfferFormula) is offered
//   under Other Columns, unless the host's AddField already defined the same
//   normalised formula - in which case the fold-in loop above already added
//   it, and declaring it again must not duplicate the candidate.
// The user's own formulas (added from the palette) are offered the same way.
//   One already switched on is on Fnd.out.lbox.columns, so the fold-in loop
//   above has listed it - hence the second test.
$offeredFormulas_c:=$devConfig_o.formulas.concat($userFormulas_c)

For ($formulaIndex_i; 0; $offeredFormulas_c.length-1)

	$declaredFormula_o:=$offeredFormulas_c[$formulaIndex_i]
	$isUserFormula_b:=($formulaIndex_i>=$devConfig_o.formulas.length)
	$path_t:="Formula: "+Fnd_Text_Trim($declaredFormula_o.formula)

	If ($existingFields_c.indexOf($path_t)<0) && ($ownFields_c.query("fo_field = :1"; $path_t).length=0) && ($customFields_c.query("fo_field = :1"; $path_t).length=0)

		$candidate_o:=New object
		$candidate_o.fo_field:=$path_t
		$candidate_o.fo_title:=$declaredFormula_o.title
		$candidate_o.fo_type:=$declaredFormula_o.type
		$candidate_o.fo_visible:=False
		$candidate_o.isHeader:=False
		$candidate_o.isFormula:=True
		$candidate_o.offered:=True

		If ($isUserFormula_b)  // Theirs to edit and delete again
			$candidate_o.group:="~custom~"
			$candidate_o.isUser:=True
			$candidate_o.source:=$declaredFormula_o.source
			$customFields_c.push($candidate_o)
		Else
			$candidate_o.group:=""  // A declared formula is a calculation on the table itself
			$ownFields_c.push($candidate_o)
		End if

	End if

End for

// Assemble the final, grouped and header-led order: own fields, then one
//   header + block per relation in discovery order, then a final header +
//   block for any folded-in non-attribute column.
// The own table's block opens with a plain header (no disclosure, never
//   collapsed); GridPlan reads alwaysOpen to draw it that way.
$candidates_c:=New collection
If ($ownFields_c.length>0)
	$headerRow_o:=New object
	$headerRow_o.fo_field:=""
	$headerRow_o.fo_title:=Fnd_VS_TableName(Table($inTableNumber_i))
	$headerRow_o.fo_type:=""
	$headerRow_o.fo_visible:=False
	$headerRow_o.group:="~own~"
	$headerRow_o.isHeader:=True
	$headerRow_o.alwaysOpen:=True
	$candidates_c.push($headerRow_o)
	$candidates_c:=$candidates_c.combine($ownFields_c.orderBy("fo_title asc"))
End if

If ($customFields_c.length>0)
	$headerRow_o:=New object
	$headerRow_o.fo_field:=""
	$headerRow_o.fo_title:="Custom Columns"
	$headerRow_o.fo_type:=""
	$headerRow_o.fo_visible:=False
	$headerRow_o.group:="~custom~"
	$headerRow_o.isHeader:=True
	$candidates_c.push($headerRow_o)
	$candidates_c:=$candidates_c.combine($customFields_c.orderBy("fo_title asc"))
End if

For each ($relationName_t; $relationNames_c)

	If ($relationFields_c[$relationName_t].length>0)

		$headerRow_o:=New object
		$headerRow_o.fo_field:=""
		// Shown as a path ("Invoices › Contact") so the block reads as reached
		//   through the own table, not as a table of its own.
		$headerRow_o.fo_title:=Fnd_VS_TableName(Table($inTableNumber_i))+" › "+Replace string(Fnd_Text_Capitalize($relationName_t); "."; " › ")  // Capitalize uppercases after each "."
		$headerRow_o.fo_type:=""
		$headerRow_o.fo_visible:=False
		$headerRow_o.group:=$relationName_t
		$headerRow_o.isHeader:=True

		$candidates_c.push($headerRow_o)
		$candidates_c:=$candidates_c.combine($relationFields_c[$relationName_t].orderBy("fo_title asc"))

	End if

End for each

If ($otherFields_c.length>0)

	$headerRow_o:=New object
	$headerRow_o.fo_field:=""
	$headerRow_o.fo_title:="Other Columns"
	$headerRow_o.fo_type:=""
	$headerRow_o.fo_visible:=False
	$headerRow_o.group:="~other~"
	$headerRow_o.isHeader:=True

	$candidates_c.push($headerRow_o)
	$candidates_c:=$candidates_c.combine($otherFields_c.orderBy("fo_title asc"))

End if
