//%attributes = {"invisible":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_ConvertInputForm (->table; form name; new form name) --> Object

// Saves a modern copy of one of the host's input forms beside the original, with
//   its form method and object methods. The original is never changed, and nothing
//   is written if the new name is already in use. No dialogs.
// - Bordered inputs get the Fnd_ThemeField style, which draws them to suit each
//   platform; the style is added to the host's styleSheets.css if it isn't there.
// - White backgrounds and black or dark grey text become automatic, so the form
//   follows dark mode. Shapes keep their fill, and other colours are left alone.
// - Nothing moves or changes size. The report says what may need adjusting.
// Pass "" as the new form name to get the report without writing anything.

// Access: Private

// Parameters:
//   $table_ptr : Pointer : The table the form belongs to
//   $source_t : Text : The form to convert
//   $target_t : Text : The name of the new form, or "" to report only

// Returns:
//   $report_o : Object : {success; message; form; themed; recoloured; styleSheet;
//     narrow: names of inputs whose text may be clipped by a rounded border;
//     crowded: names of inputs too close to the next one for Fluent UI;
//     fixedColours: names of objects that keep a colour of their own;
//     nameUsed: names of project methods that contain the original form name in quotes}

// Created by Wayne Stewart on 2026-12-23
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $source_t : Text; $target_t : Text)->$report_o : Object

var $tableFolder_o; $form_o; $page_o; $item_o; $object_o; $entry_o; $other_o : Object
var $sheet_o; $method_o : 4D.File
var $sourceFolder_o : 4D.Folder
var $pending_c; $darkText_c; $borders_c; $shapes_c; $single_c : Collection
var $name_t; $key_t; $css_t; $rounded_t; $version_t; $lf_t : Text
var $value_v : Variant
var $gap_i; $drawn_i : Integer
var $isShape_b; $changed_b; $crowded_b : Boolean

$report_o:=New object("success"; False; "message"; ""; "form"; $target_t; "themed"; 0; "recoloured"; 0; "styleSheet"; "unchanged"; \
	"narrow"; New collection; "crowded"; New collection; "fixedColours"; New collection; "nameUsed"; New collection)

$tableFolder_o:=Folder("/SOURCES/TableForms/"+String(Table($table_ptr)); *)
$sourceFolder_o:=$tableFolder_o.folder($source_t)
$sheet_o:=File("/SOURCES/styleSheets.css"; *)

Case of 
	: (Is compiled mode(*))
		$report_o.message:="Forms can only be converted in interpreted mode."
		
	: (Not($sourceFolder_o.file("form.4DForm").exists))
		$report_o.message:="The form "+$source_t+" was not found."
		
	: (($target_t#"") && ($tableFolder_o.folder($target_t).exists))
		$report_o.message:="There is already a form called "+$target_t+"."
		
	Else 
		$form_o:=JSON Parse($sourceFolder_o.file("form.4DForm").getText(); Is object)
		$darkText_c:=New collection("#000000"; "#333333"; "#444444"; "#555555"; "#666666")  // #696969 marks a read-only field, so it stays
		$borders_c:=New collection("sunken"; "system"; "systemRounded")
		$shapes_c:=New collection("rectangle"; "oval"; "line")
		
		For each ($page_o; $form_o.pages)
			$single_c:=New collection
			
			If (($page_o#Null) && ($page_o.objects#Null))
				For each ($name_t; $page_o.objects)
					$object_o:=$page_o.objects[$name_t]
					$isShape_b:=($shapes_c.indexOf(String($object_o.type))>=0)
					$changed_b:=False
					
					// The object and everything inside it: a list box's columns, headers and footers have colours too
					$pending_c:=New collection($object_o)
					While ($pending_c.length>0)
						$item_o:=$pending_c.pop()
						
						If ((Uppercase(String($item_o.fill))="#FFFFFF") & Not($isShape_b))
							$item_o.fill:="automatic"
							$changed_b:=True
						End if 
						If ($darkText_c.indexOf(Uppercase(String($item_o.stroke)))>=0)
							$item_o.stroke:="automatic"
							$changed_b:=True
						End if 
						If ((Substring(String($item_o.fill); 1; 1)="#") | (Substring(String($item_o.stroke); 1; 1)="#"))
							$report_o.fixedColours.push($name_t)
						End if 
						
						For each ($key_t; $item_o)
							$value_v:=$item_o[$key_t]
							Case of 
								: ((Value type($value_v)=Is object) && ($value_v#Null))
									$pending_c.push($value_v)
								: (Value type($value_v)=Is collection)
									$pending_c.combine($value_v.filter(Formula(Value type($1.value)=Is object)))
							End case 
						End for each 
					End while 
					
					If (String($object_o.type)="input")
						If ($borders_c.indexOf(String($object_o.borderStyle))>=0)
							// The form's own settings beat the style sheet, so they have to go
							OB REMOVE($object_o; "borderStyle")
							If (String($object_o.fill)="automatic")
								OB REMOVE($object_o; "fill")
							End if 
							If (String($object_o.stroke)="automatic")
								OB REMOVE($object_o; "stroke")
							End if 
							If (String($object_o.class)="")
								$object_o.class:="Fnd_ThemeField"
							Else 
								$object_o.class:=$object_o.class+" Fnd_ThemeField"
							End if 
							$report_o.themed:=$report_o.themed+1
							
							If (Num($object_o.width)<100)
								$report_o.narrow.push($name_t)
							End if 
							If (Num($object_o.height)<=30)
								$single_c.push(New object("name"; $name_t; "left"; Num($object_o.left); "top"; Num($object_o.top); \
									"right"; Num($object_o.left)+Num($object_o.width); "height"; Num($object_o.height)))
							End if 
						End if 
					End if 
					
					If ($changed_b)
						$report_o.recoloured:=$report_o.recoloured+1
					End if 
				End for each 
			End if 
			
			// Fluent UI draws a 17-high input about 25 high, and a 24-high one about 30
			For each ($entry_o; $single_c)
				$drawn_i:=Choose($entry_o.height<20; 25; $entry_o.height+6)
				$crowded_b:=False
				For each ($other_o; $single_c)
					$gap_i:=$other_o.top-$entry_o.top
					If (($gap_i>=$entry_o.height) & ($gap_i<$drawn_i) & ($other_o.left<$entry_o.right) & ($entry_o.left<$other_o.right))
						$crowded_b:=True
					End if 
				End for each 
				If ($crowded_b)
					$report_o.crowded.push($entry_o.name)
				End if 
			End for each 
		End for each 
		
		$report_o.fixedColours:=$report_o.fixedColours.distinct()
		
		// Code that tests for the old form name, such as Fnd_Hook_IO_OnValidate, would skip the new form
		For each ($method_o; Folder("/SOURCES/Methods"; *).files(fk ignore invisible))
			If (Position("\""+$source_t+"\""; $method_o.getText())>0)
				$report_o.nameUsed.push($method_o.name)
			End if 
		End for each 
		
		If ($target_t#"")
			$sourceFolder_o.copyTo($tableFolder_o; $target_t)
			$tableFolder_o.folder($target_t).file("form.4DForm").setText(JSON Stringify($form_o; *); "UTF-8-no-bom")
			
			$css_t:=""
			If ($sheet_o.exists)
				$css_t:=$sheet_o.getText()
			End if 
			
			If (Position(".Fnd_ThemeField"; $css_t)=0)
				$version_t:=Application version  // "2150" is 21 R5
				$rounded_t:="sunken"
				If ((Num(Substring($version_t; 1; 2))>21) | ((Num(Substring($version_t; 1; 2))=21) & (Position(Substring($version_t; 3; 1); "56789ABCDEF")>0)))
					$rounded_t:="systemRounded"
				End if 
				
				$lf_t:=Char(Line feed)
				If ($css_t#"")
					$css_t:=$css_t+$lf_t+$lf_t
				End if 
				$css_t:=$css_t+"/* Added by Foundation for converted input forms. Change it to suit; Foundation will not replace it."+$lf_t
				$css_t:=$css_t+"   4D 20 and 21 LTS use the first rule only. systemRounded needs 4D 21 R5: in 21 R4 it draws no border."+$lf_t
				$css_t:=$css_t+"   For Windows, add a rule for (form-theme: fluent-ui) or (form-theme: win-classic). */"+$lf_t
				$css_t:=$css_t+".Fnd_ThemeField {"+$lf_t+"\tfill: automatic;"+$lf_t+"\tstroke: automatic;"+$lf_t+"\tborderStyle: sunken;"+$lf_t+"}"+$lf_t+$lf_t
				$css_t:=$css_t+"@media (form-theme: liquid-glass) {"+$lf_t+"\t.Fnd_ThemeField {"+$lf_t+"\t\tborderStyle: "+$rounded_t+";"+$lf_t+"\t}"+$lf_t+"}"+$lf_t
				$report_o.styleSheet:=Choose($sheet_o.exists; "added to"; "created")
				$sheet_o.setText($css_t; "UTF-8-no-bom")
			End if 
		End if 
		
		$report_o.success:=True
End case 
