//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_InstallerIconHtml (sets; strings; escape) --> Text

// Returns the installer page's Toolbar icons section: a tab for each icon set, showing
//   sample icons in light and dark mode at 1x and 2x, and the set on the toolbar in each
//   button style and background. The pictures come from Resources/Fnd_Shell_Installer/
//   IconPreviews and travel inside the page.

// Access: Private

// Parameters:
//   $iconSets_c : Collection : One object per set: set, tab, text, size and installed
//   $strings_o : Object : The installer's strings, in the developer's language
//   $escape_f : 4D.Function : Escapes text for HTML

// Returns:
//   $html_t : Text : The section

// Created by Wayne Stewart (Claude) on 2026-12-11
// ----------------------------------------------------

#DECLARE($iconSets_c : Collection; $strings_o : Object; $escape_f : 4D.Function)->$html_t : Text

var $tabs_t; $panels_t; $rows_t; $key_t; $picture_t; $scheme_t; $cell_t : Text
var $picture_x : Blob
var $set_o; $row_o : Object
var $rows_c : Collection
var $folder_d : 4D.Folder
var $file_f : 4D.File

$folder_d:=Folder("/RESOURCES/Fnd_Shell_Installer/IconPreviews")

// A set without a picture for a row leaves that row out
$rows_c:=New collection
$rows_c.push(New object("key"; "plainSingle"; "label"; "previewPlainSingle"))
$rows_c.push(New object("key"; "plainTinted"; "label"; "previewPlainTinted"))
$rows_c.push(New object("key"; "roundSingle"; "label"; "previewRoundSingle"))
$rows_c.push(New object("key"; "roundTinted"; "label"; "previewRoundTinted"))
$rows_c.push(New object("key"; "plain"; "label"; "previewPlain"))
$rows_c.push(New object("key"; "round"; "label"; "previewRound"))
$rows_c.push(New object("key"; "bgLighter"; "label"; "previewLighter"))
$rows_c.push(New object("key"; "bgDarker"; "label"; "previewDarker"))
$rows_c.push(New object("key"; "bgClear"; "label"; "previewClear"))

$tabs_t:=""
$panels_t:=""

For each ($set_o; $iconSets_c)
	// The tabs are radio buttons, so the page needs no script; the first set shown is Lucide, the default
	$tabs_t:=$tabs_t+"<input type=\"radio\" name=\"iconSet\" id=\"tab"+$set_o.set+"\""+Choose($set_o.set="Lucide"; " checked"; "")+">"
	$tabs_t:=$tabs_t+"<label for=\"tab"+$set_o.set+"\">"+$escape_f.call(Null; $strings_o[$set_o.tab])+"</label>"

	$panels_t:=$panels_t+"<div class=\"panel\" id=\"panel"+$set_o.set+"\">"
	$panels_t:=$panels_t+"<p>"+$escape_f.call(Null; $strings_o[$set_o.text]+" ("+Choose($set_o.installed; $strings_o.iconsInstalled; $strings_o[$set_o.size])+")")+"</p>"

	// The sample icons: light above dark, standard above Retina
	$panels_t:=$panels_t+"<p>"+$escape_f.call(Null; $strings_o.previewIcons)+"</p><table class=\"preview\">"

	For each ($scheme_t; New collection("light"; "dark"))
		For each ($key_t; New collection("icons1x"; "icons2x"))
			$file_f:=$folder_d.file($set_o.set+"_"+$key_t+"_"+$scheme_t+".png")

			If ($file_f.exists)
				DOCUMENT TO BLOB($file_f.platformPath; $picture_x)
				BASE64 ENCODE($picture_x; $picture_t)
				$cell_t:=$strings_o[Choose($scheme_t="light"; "previewLight"; "previewDark")]+", "+$strings_o[Choose($key_t="icons1x"; "preview1x"; "preview2x")]
				$panels_t:=$panels_t+"<tr><th>"+$escape_f.call(Null; $cell_t)+"</th></tr><tr><td><img class=\"icons\" alt=\"\" src=\"data:image/png;base64,"+$picture_t+"\"></td></tr>"
			End if
		End for each
	End for each

	$panels_t:=$panels_t+"</table>"

	// The toolbar: one row per button style and background, light beside dark
	$rows_t:=""

	For each ($row_o; $rows_c)
		$cell_t:=""

		For each ($scheme_t; New collection("light"; "dark"))
			$file_f:=$folder_d.file($set_o.set+"_"+$row_o.key+"_"+$scheme_t+".png")

			If ($file_f.exists)
				DOCUMENT TO BLOB($file_f.platformPath; $picture_x)
				BASE64 ENCODE($picture_x; $picture_t)
				$cell_t:=$cell_t+"<td><img class=\"bar\" alt=\"\" src=\"data:image/png;base64,"+$picture_t+"\"></td>"
			End if
		End for each

		If ($cell_t#"")
			$rows_t:=$rows_t+"<tr><th colspan=\"2\">"+$escape_f.call(Null; $strings_o[$row_o.label])+"</th></tr><tr>"+$cell_t+"</tr>"
		End if
	End for each

	$panels_t:=$panels_t+"<p>"+$escape_f.call(Null; $strings_o.previewBars)+"</p><table class=\"preview\"><tr><th>"+$escape_f.call(Null; $strings_o.previewLight)+"</th><th>"+$escape_f.call(Null; $strings_o.previewDark)+"</th></tr>"+$rows_t+"</table>"
	$panels_t:=$panels_t+"</div>"
End for each

$html_t:="<section class=\"icons\"><h2>"+$escape_f.call(Null; $strings_o.iconsHeading)+"</h2><p>"+$escape_f.call(Null; $strings_o.iconsWhy)+"</p>"
$html_t:=$html_t+"<div class=\"tabs\">"+$tabs_t+$panels_t+"</div></section>"+Char(Line feed)
