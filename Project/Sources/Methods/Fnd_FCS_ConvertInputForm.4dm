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
// - Single-line fields take their height from the Fnd_ThemeHeight style: 24 on the Mac,
//   19 for Fluent UI and 17 elsewhere. Rows move down where they need the room.
// The result is meant for 4D 21 R5 and later, and is a starting point to adjust.
// Pass "" as the new form name to get the report without writing anything.

// Access: Private

// Parameters:
//   $table_ptr : Pointer : The table the form belongs to
//   $source_t : Text : The form to convert
//   $target_t : Text : The name of the new form, or "" to report only

// Returns:
//   $report_o : Object : {success; message; form; themed; recoloured; styleSheet;
//     heights: how many objects take their height from the style;
//     addedHeight: how much taller the form is, in pixels;
//     narrow: names of inputs whose text may be clipped by a rounded border;
//     fixedColours: names of objects that keep a colour of their own;
//     nameUsed: names of project methods that contain the original form name in quotes}

// Created by Wayne Stewart on 2026-12-23
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $source_t : Text; $target_t : Text)->$report_o : Object

var $tableFolder_o; $form_o; $page_o; $item_o; $object_o : Object
var $sheet_o; $method_o : 4D.File
var $sourceFolder_o : 4D.Folder
var $pending_c; $darkText_c; $borders_c; $shapes_c : Collection
var $name_t; $key_t; $css_t; $added_t; $rounded_t; $version_t; $lf_t : Text
var $value_v : Variant
var $isShape_b; $changed_b : Boolean

$report_o:=New object("success"; False; "message"; ""; "form"; $target_t; "themed"; 0; "recoloured"; 0; "styleSheet"; "unchanged"; \
	"heights"; 0; "addedHeight"; 0; "narrow"; New collection; "fixedColours"; New collection; "nameUsed"; New collection)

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
						End if 
					End if 
					
					If ($changed_b)
						$report_o.recoloured:=$report_o.recoloured+1
					End if 
				End for each 
			End if 
		End for each 
		
		$report_o.fixedColours:=$report_o.fixedColours.distinct()
		Fnd_FCS_ConvertFormLayout($form_o; $report_o)
		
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
			$added_t:=""
			$lf_t:=Char(Line feed)
			
			If (Position(".Fnd_ThemeField"; $css_t)=0)
				$version_t:=Application version  // "2150" is 21 R5
				$rounded_t:="sunken"
				If ((Num(Substring($version_t; 1; 2))>21) | ((Num(Substring($version_t; 1; 2))=21) & (Position(Substring($version_t; 3; 1); "56789ABCDEF")>0)))
					$rounded_t:="systemRounded"
				End if 
				
				$added_t:=$added_t+"/* Added by Foundation for converted input forms. Change it to suit; Foundation will not replace it."+$lf_t
				$added_t:=$added_t+"   4D 20 and 21 LTS use the first rule only. systemRounded needs 4D 21 R5: in 21 R4 it draws no border. */"+$lf_t
				$added_t:=$added_t+".Fnd_ThemeField {"+$lf_t+"\tfill: automatic;"+$lf_t+"\tstroke: automatic;"+$lf_t+"\tborderStyle: sunken;"+$lf_t+"}"+$lf_t+$lf_t
				$added_t:=$added_t+"@media (form-theme: liquid-glass) {"+$lf_t+"\t.Fnd_ThemeField {"+$lf_t+"\t\tborderStyle: "+$rounded_t+";"+$lf_t+"\t}"+$lf_t+"}"+$lf_t+$lf_t
				$added_t:=$added_t+"@media (form-theme: fluent-ui) {"+$lf_t+"\t.Fnd_ThemeField {"+$lf_t+"\t\tborderStyle: system;"+$lf_t+"\t}"+$lf_t+"}"+$lf_t
			End if 
			
			If (Position(".Fnd_ThemeHeight"; $css_t)=0)
				$added_t:=$added_t+Choose($added_t=""; ""; $lf_t)
				$added_t:=$added_t+"/* Height of single-line fields, and of the labels and buttons beside them. A height set in the form wins."+$lf_t
				$added_t:=$added_t+"   Fluent UI draws a field about 6 pixels taller than this, and allows no less than 19. */"+$lf_t
				$added_t:=$added_t+".Fnd_ThemeHeight {"+$lf_t+"\theight: 17;"+$lf_t+"\tverticalAlign: middle;"+$lf_t+"}"+$lf_t+$lf_t
				$added_t:=$added_t+"@media (form-theme: liquid-glass) {"+$lf_t+"\t.Fnd_ThemeHeight {"+$lf_t+"\t\theight: 24;"+$lf_t+"\t}"+$lf_t+"}"+$lf_t+$lf_t
				$added_t:=$added_t+"@media (form-theme: fluent-ui) {"+$lf_t+"\t.Fnd_ThemeHeight {"+$lf_t+"\t\theight: 19;"+$lf_t+"\t}"+$lf_t+"}"+$lf_t
			End if 
			
			If ($added_t#"")
				$report_o.styleSheet:=Choose($sheet_o.exists; "added to"; "created")
				$css_t:=$css_t+Choose($css_t=""; ""; $lf_t+$lf_t)+$added_t
				$sheet_o.setText($css_t; "UTF-8-no-bom")
			End if 
		End if 
		
		$report_o.success:=True
End case 
