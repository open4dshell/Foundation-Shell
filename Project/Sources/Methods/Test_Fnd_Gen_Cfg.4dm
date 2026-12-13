//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Gen_Cfg

// Unit tests for the logic behind Fnd_Dev_Configurator: the list of items (Fnd_Gen_CfgItems), how
//   a stored preference is assigned to a group (Fnd_Gen_CfgPrefCategory) and the pages
//   (Fnd_Gen_CfgPageHtml), and the toolbar icon converter's logic: names (Fnd_Gen_CfgIconName), the
//   files in what is dropped (Fnd_Gen_CfgIconFiles), grouping (Fnd_Gen_CfgIconGroup), the source
//   picture chosen for a size (Fnd_Tlbr_IconSource), checking (Fnd_Gen_CfgIconCheck), previews and
//   conversion into a folder of its own, and the host's own toolbar pictures (Fnd_Gen_CfgIconHostSet). The dialogs themselves are not tested, and nor is anything
//   that changes the host.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

var $items_c; $ids_c; $kinds_c; $results_c : Collection
var $item_o : Object
var $html_t : Text
var $name_t; $scratch_t; $path_t; $key_t : Text
var $count_i : Integer
var $width_r; $height_r : Real
var $files_c; $paths_c; $icons_c; $darkIcons_c; $cases_c; $entry_c : Collection
var $scratchRoot_d; $target_d; $target2_d : 4D.Folder
var $entry_o; $darkIcon_o; $result_o; $lock_o; $add_o; $sources_o; $pick_o; $case_o; $sizes_o : Object
var $picture_pic; $blank_pic : Picture
var $file_f : 4D.File
var $svg_t; $ref_t; $oldPath_t : Text
var $target3_d; $host_d : 4D.Folder

//MARK:- Fnd_Gen_CfgItems
$items_c:=Fnd_Gen_CfgItems
$ids_c:=New collection
$kinds_c:=New collection("install"; "tool")

Fnd_Test_Assert($items_c.length>0; "the list should not be empty but has "+String($items_c.length)+" items")

For each ($item_o; $items_c)
	Fnd_Test_Assert($ids_c.indexOf($item_o.id)<0; "the id "+String($item_o.id)+" should be unique")
	$ids_c.push($item_o.id)
	Fnd_Test_Assert($kinds_c.indexOf($item_o.kind)>=0; "the kind of "+String($item_o.id)+" should be install or tool but is "+String($item_o.kind))
	Fnd_Test_Assert(File("/RESOURCES/Fnd_Dev_Configurator/"+String($item_o.page)).exists; "the page "+String($item_o.page)+" of "+String($item_o.id)+" should exist")
	Fnd_Test_Assert((String($item_o.name)#"") && (Value type($item_o.state)=Is boolean) && (Value type($item_o.available)=Is boolean); "the item "+String($item_o.id)+" should have a name, a Boolean state and a Boolean available")
	Fnd_Test_Assert(Not(Bool($item_o.state)); "the item "+String($item_o.id)+" should start unticked")
	Fnd_Test_Assert(String($item_o.mark)=Choose(Bool($item_o.done); "➖"; ""); "an unticked item should show no mark, or a minus sign when there is nothing to do")
	Fnd_Test_Assert(Not(Bool($item_o.done) & Bool($item_o.available)); "the item "+String($item_o.id)+" cannot be both done and available")

	If ($item_o.kind="tool")
		Fnd_Test_Assert(String($item_o.launch)#""; "the tool "+String($item_o.id)+" should name a method to launch")
	End if
End for each

Fnd_Test_Assert(($ids_c.indexOf("forms")>=0) && ($ids_c.indexOf("startup")>=0) && ($ids_c.indexOf("toolbarMode")>=0) && ($ids_c.indexOf("iconSets")>=0) && ($ids_c.indexOf("hooks")>=0) && ($ids_c.indexOf("prefsReset")>=0); "the first version's six items should all be listed but the ids are "+$ids_c.join(", "))

$item_o:=$items_c.query("id = :1"; "toolbarMode").first()
Fnd_Test_Assert(($item_o#Null) && (($item_o.options.mode="classic") || ($item_o.options.mode="modern")); "the toolbar mode should start as classic or modern")

$item_o:=$items_c.query("id = :1"; "prefsReset").first()
Fnd_Test_Assert(($item_o#Null) && Bool($item_o.options.window) && Bool($item_o.options.layout) && Bool($item_o.options.toolbar); "all three preference groups should start ticked")

$item_o:=$items_c.query("id = :1"; "hooks").first()
Fnd_Test_Assert(($item_o#Null) && ($item_o.kind="tool"); "the hook methods should be a tool")

//MARK:- Fnd_Gen_CfgPrefCategory
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Fnd_Tlbr: Appearance"; "{}")="toolbar"; "Fnd_Tlbr: Appearance should be toolbar but was "+Fnd_Gen_CfgPrefCategory("Fnd_Tlbr: Appearance"; "{}"))
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("fnd_tlbr: appearance"; "{}")="toolbar"; "the name's case should not matter")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Fnd_Out_CustomerDefault"; "{}")="layout"; "Fnd_Out_<Table>Default should be layout")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Fnd_Out_VisualDefault"; "{}")="layout"; "Fnd_Out_VisualDefault should be layout")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Fnd_Out: View Options List Open"; "true")="layout"; "Fnd_Out: View Options List Open should be layout")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Fnd_Incl Customer.Fnd_IO_InputForm Orders 1"; "{}")="layout"; "Fnd_Incl <list> should be layout")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Fnd_Wnd"; "10, 20, 600, 480")="window"; "a bare process name with window coordinates should be window")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Any old name"; "-1200, 30, -400, 500")="window"; "window coordinates under any name, negative ones included, should be window")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Fnd_Out_ViewOptions"; "10, 20, 600, 480"; Is Window Coordinates)="window"; "a window position should be window even under a Fnd_Out_ name, which Fnd_Out_ViewOptions is")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Any old name"; "10, 20, 600, 480"; Is text)=""; "four numbers stored as ordinary text, not a window, should be left alone when the type is passed")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("MyCompanyName"; "Acme")=""; "a host key should be empty but was "+Fnd_Gen_CfgPrefCategory("MyCompanyName"; "Acme"))
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Fnd_Wnd"; "Acme")=""; "a process-like name with a value that is not a window should be empty")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Fnd_Wnd"; "10, 20, 600")=""; "three coordinates are not a window")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Fnd_Wnd"; "10, 20, 600, abc")=""; "a coordinate that is not a number is not a window")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Fnd_Wnd"; "10, 20, 600, @")=""; "an @ is not a number, whatever the wildcard thinks")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Fnd_Wnd"; 5)=""; "a number is not a window")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory(""; "")=""; "nothing is nothing")
Fnd_Test_Assert(Fnd_Gen_CfgPrefCategory("Fnd_Shared"; "{}")=""; "an unrecognised Fnd_ name should be left alone")

//MARK:- Fnd_Gen_CfgPageHtml
$html_t:=Fnd_Gen_CfgPageHtml
Fnd_Test_Assert((Position("Foundation Configurator"; $html_t)>0) && (Position("{{"; $html_t)=0); "the welcome page should have its heading and no placeholder left")

For each ($item_o; $items_c)
	$html_t:=Fnd_Gen_CfgPageHtml($item_o)
	Fnd_Test_Assert((Position("<h1>"; $html_t)>0) && (Position("{{"; $html_t)=0); "the page of "+String($item_o.id)+" should have a heading and no placeholder left")
End for each

$results_c:=New collection(New object("id"; "a"; "name"; "Alpha <b>"; "ok"; True; "message"; "Fine."); New object("id"; "b"; "name"; "Beta"; "ok"; False; "message"; "No luck."))
$html_t:=Fnd_Gen_CfgPageHtml(Null; $results_c)
Fnd_Test_Assert((Position("✅"; $html_t)>0) && (Position("⚠️"; $html_t)>0) && (Position("No luck."; $html_t)>0); "the results page should mark a success and a failure and give the reason")
Fnd_Test_Assert((Position("Alpha &lt;b&gt;"; $html_t)>0) && (Position("{{"; $html_t)=0); "the results page should escape the names")

//MARK:- Fnd_Gen_CfgIconName
$cases_c:=New collection
$cases_c.push(New collection("Add v2"; "AddV2"))
$cases_c.push(New collection("lock (open)"; "LockOpen"))
$cases_c.push(New collection("user-group"; "UserGroup"))
$cases_c.push(New collection("user_group.old"; "UserGroupOld"))
$cases_c.push(New collection("Lock"; "Lock"))
$cases_c.push(New collection("lock"; "Lock"))
$cases_c.push(New collection("MyIcon"; "MyIcon"))
$cases_c.push(New collection("  spaced   out  "; "SpacedOut"))
$cases_c.push(New collection("2fa key"; "2faKey"))
$cases_c.push(New collection("café au lait"; "CaféAuLait"))
$cases_c.push(New collection("___"; "Icon"))
$cases_c.push(New collection(""; "Icon"))

For each ($entry_c; $cases_c)
	$name_t:=Fnd_Gen_CfgIconName($entry_c[0])
	Fnd_Test_Assert(Compare strings($name_t; $entry_c[1]; sk char codes)=0; "the name for "+$entry_c[0]+" should be "+$entry_c[1]+" but was "+$name_t)
End for each

//MARK:- Fnd_Tlbr_IconSource
$sources_o:=New object("16"; New object("normal"; "p16"; "pressed"; ""); "24"; New object("normal"; "p24"; "pressed"; "q24"); "256"; New object("normal"; "p256"; "pressed"; ""); "48"; New object("normal"; ""; "pressed"; "q48"))
$cases_c:=New collection(New collection(16; 16); New collection(18; 24); New collection(24; 24); New collection(32; 256); New collection(36; 256); New collection(48; 256); New collection(256; 256); New collection(300; 256); New collection(1; 16))

For each ($entry_c; $cases_c)
	$pick_o:=Fnd_Tlbr_IconSource($sources_o; $entry_c[0])
	Fnd_Test_Assert(($pick_o#Null) && ($pick_o.size=$entry_c[1]); "the source for "+String($entry_c[0])+" pixels should be "+String($entry_c[1])+" but was "+JSON Stringify($pick_o))
End for each

$pick_o:=Fnd_Tlbr_IconSource($sources_o; 24)
Fnd_Test_Assert(($pick_o.normal="p24") && ($pick_o.pressed="q24"); "the choice should carry both paths but was "+JSON Stringify($pick_o))
Fnd_Test_Assert(Fnd_Tlbr_IconSource(New object; 24)=Null; "no sources should give Null")
Fnd_Test_Assert(Fnd_Tlbr_IconSource(Null; 24)=Null; "a Null object should give Null")
Fnd_Test_Assert(Fnd_Tlbr_IconSource(New object("48"; New object("normal"; ""; "pressed"; "q48")); 24)=Null; "a size without a normal picture should be ignored")

// Hand-made dark pictures
$pick_o:=Fnd_Tlbr_IconSource($sources_o; 24; True)
Fnd_Test_Assert(($pick_o.size=24) && ($pick_o.normal="p24") && ($pick_o.pressed="q24"); "with no dark pictures the dark choice should be the light one but was "+JSON Stringify($pick_o))
$sources_o:=New object("16"; New object("normal"; "p16"; "pressed"; ""; "darkNormal"; "d16"; "darkPressed"; "e16"); "24"; New object("normal"; "p24"; "pressed"; "q24"; "darkNormal"; ""; "darkPressed"; ""); "64"; New object("normal"; "p64"; "pressed"; ""; "darkNormal"; "d64"; "darkPressed"; ""))
$pick_o:=Fnd_Tlbr_IconSource($sources_o; 24; True)
Fnd_Test_Assert(($pick_o.size=64) && ($pick_o.normal="d64"); "the dark choice for 24 should skip the size without a dark picture and give 64 but was "+JSON Stringify($pick_o))
Fnd_Test_Assert($pick_o.pressed="d64"; "a dark size without a pressed picture should use the dark normal one but was "+JSON Stringify($pick_o))
$pick_o:=Fnd_Tlbr_IconSource($sources_o; 16; True)
Fnd_Test_Assert(($pick_o.size=16) && ($pick_o.normal="d16") && ($pick_o.pressed="e16"); "the dark choice for 16 should carry both dark paths but was "+JSON Stringify($pick_o))
$pick_o:=Fnd_Tlbr_IconSource($sources_o; 24; False)
Fnd_Test_Assert(($pick_o.size=24) && ($pick_o.normal="p24"); "the light choice should ignore dark pictures but was "+JSON Stringify($pick_o))
$pick_o:=Fnd_Tlbr_IconSource($sources_o; 24)
Fnd_Test_Assert(($pick_o.size=24) && ($pick_o.normal="p24"); "without the dark flag the light choice should be made but was "+JSON Stringify($pick_o))

//MARK:- Fnd_Gen_CfgIconWarnings
$sizes_o:=New object("16"; New object("normal"; "a"; "pressed"; ""); "24"; New object("normal"; "b"; "pressed"; ""); "48"; New object("normal"; "c"; "pressed"; ""))
Fnd_Test_Assert(Fnd_Gen_CfgIconWarnings(New object("sizes"; $sizes_o))=""; "an icon in 16, 24 and 48 should have no warning but has "+Fnd_Gen_CfgIconWarnings(New object("sizes"; $sizes_o)))
$sizes_o:=New object("32"; New object("normal"; "a"; "pressed"; ""))
Fnd_Test_Assert(Fnd_Gen_CfgIconWarnings(New object("sizes"; $sizes_o))="Enlarged 1.5×; needs a 48 px source"; "a 32 px icon should say it is enlarged 1.5 times but says "+Fnd_Gen_CfgIconWarnings(New object("sizes"; $sizes_o)))
$sizes_o:=New object("24"; New object("normal"; "a"; "pressed"; ""; "darkNormal"; ""; "darkPressed"; ""); "48"; New object("normal"; "b"; "pressed"; ""; "darkNormal"; "c"; "darkPressed"; ""))
Fnd_Test_Assert(Fnd_Gen_CfgIconWarnings(New object("sizes"; $sizes_o))=""; "a dark picture at 48 only should not warn but the warning is "+Fnd_Gen_CfgIconWarnings(New object("sizes"; $sizes_o)))
$sizes_o:=New object("24"; New object("normal"; "a"; "pressed"; ""; "darkNormal"; "d"; "darkPressed"; ""); "48"; New object("normal"; "b"; "pressed"; ""))
Fnd_Test_Assert(Fnd_Gen_CfgIconWarnings(New object("sizes"; $sizes_o))="Enlarged 2×; needs a 48 px source"; "dark pictures at 24 only should warn of enlarging 2 times but the warning is "+Fnd_Gen_CfgIconWarnings(New object("sizes"; $sizes_o)))
Fnd_Test_Assert(Fnd_Gen_CfgIconWarnings(Null)=""; "a Null icon should have no warning")

//MARK:- The dropped files, grouped (a folder tree made for the test)
$scratch_t:="FndGenCfgIconTest_"+String(Random)+"_"+String(Milliseconds)
$scratchRoot_d:=Folder(Temporary folder; fk platform path).folder($scratch_t)
$scratchRoot_d.folder("png/16x16").create()
$scratchRoot_d.folder("png/24x24").create()
$scratchRoot_d.folder("png/256x256").create()
$scratchRoot_d.folder("pair").create()
$scratchRoot_d.folder("extra").create()
$scratchRoot_d.folder("dark").create()
$target_d:=$scratchRoot_d.folder("target")
$target2_d:=$scratchRoot_d.folder("target2")

$cases_c:=New collection(New collection("png/16x16/Lock.png"; 16); New collection("png/24x24/Lock.png"; 24); New collection("png/256x256/Lock.png"; 256); New collection("pair/Add v2_a.png"; 32); New collection("pair/Add v2_b.png"; 32); New collection("pair/Old_c.png"; 32); New collection("extra/Lock.png"; 48); New collection("dark/X_a.png"; 32); New collection("dark/X_b.png"; 32); New collection("dark/X_dark_a.png"; 32); New collection("dark/X_DARK_B.png"; 32); New collection("dark/Z_dark.png"; 32); New collection("dark/Z_a.png"; 32))

For each ($entry_c; $cases_c)
	$svg_t:="<svg xmlns=\"http://www.w3.org/2000/svg\" width=\""+String($entry_c[1])+"\" height=\""+String($entry_c[1])+"\" viewBox=\"0 0 "+String($entry_c[1])+" "+String($entry_c[1])+"\"><rect x=\"2\" y=\"2\" width=\""+String($entry_c[1]-4)+"\" height=\""+String($entry_c[1]-4)+"\" fill=\"#CC3300\"/></svg>"
	$ref_t:=DOM Parse XML variable($svg_t)
	$picture_pic:=$blank_pic
	SVG EXPORT TO PICTURE($ref_t; $picture_pic; Copy XML data source)
	DOM CLOSE XML($ref_t)
	CONVERT PICTURE($picture_pic; ".png")
	WRITE PICTURE FILE($scratchRoot_d.file($entry_c[0]).platformPath; $picture_pic; ".png")
End for each

$scratchRoot_d.file("readme.txt").setText("not a picture")
$scratchRoot_d.file("pair/broken.png").setText("not a picture either")

// Folders are searched; extra/ is left for a later drop
$files_c:=Fnd_Gen_CfgIconFiles(New collection($scratchRoot_d.folder("png").platformPath; $scratchRoot_d.folder("pair").platformPath; $scratchRoot_d.file("readme.txt").platformPath; $scratchRoot_d.file("nothing.png").platformPath; $scratchRoot_d.file("readme.txt").platformPath))
Fnd_Test_Assert($files_c.length=8; "the dropped folders and files should give 8 files but gave "+String($files_c.length))
$files_c:=Fnd_Gen_CfgIconFiles(Null)
Fnd_Test_Assert($files_c.length=0; "nothing dropped should give no files")

$paths_c:=Fnd_Gen_CfgIconFiles(New collection($scratchRoot_d.folder("png").platformPath; $scratchRoot_d.folder("pair").platformPath; $scratchRoot_d.file("readme.txt").platformPath))
$icons_c:=New collection
$result_o:=Fnd_Gen_CfgIconGroup($paths_c; $icons_c)
Fnd_Test_Assert($result_o.added=5; "5 pictures should be taken but "+String($result_o.added)+" were")
Fnd_Test_Assert($result_o.skipped=1; "readme.txt should be the one skipped but "+String($result_o.skipped)+" were")
Fnd_Test_Assert($result_o.unreadable=1; "broken.png should be the one unreadable but "+String($result_o.unreadable)+" were")
Fnd_Test_Assert($result_o.unused=1; "Old_c.png should be the one unused but "+String($result_o.unused)+" were")
Fnd_Test_Assert($icons_c.length=2; "there should be 2 icons but there are "+String($icons_c.length))
Fnd_Test_Assert($result_o.rows.length=2; "2 icons should have been touched but "+String($result_o.rows.length)+" were")

$lock_o:=Null
$add_o:=Null
For each ($case_o; $icons_c)
	If ($case_o.key="lock")
		$lock_o:=$case_o
	End if
	If ($case_o.key="add v2")
		$add_o:=$case_o
	End if
End for each

Fnd_Test_Assert(($lock_o#Null) && ($add_o#Null); "Lock and Add v2 should both be icons but the keys are "+JSON Stringify($icons_c.extract("key")))

If (($lock_o#Null) && ($add_o#Null))
	Fnd_Test_Assert($lock_o.sizeText="16, 24, 256"; "Lock should have the sizes 16, 24, 256 but has "+String($lock_o.sizeText))
	Fnd_Test_Assert($lock_o.name="Lock"; "Lock's name should be Lock but is "+String($lock_o.name))
	Fnd_Test_Assert(Bool($lock_o.convert) && Bool($lock_o.replace); "a new icon should be ticked to convert and replace")
	Fnd_Test_Assert((String($lock_o.sizes["256"].normal)#"") && (String($lock_o.sizes["256"].pressed)=""); "the 256 size should have a normal picture only")
	Fnd_Test_Assert(($add_o.name="AddV2") && ($add_o.sizeText="32"); "Add v2 should be named AddV2 with size 32 but is "+String($add_o.name)+", "+String($add_o.sizeText))
	Fnd_Test_Assert((String($add_o.sizes["32"].normal)#"") && (String($add_o.sizes["32"].pressed)#"") && (String($add_o.sizes["32"].normal)#String($add_o.sizes["32"].pressed)); "the pair should be one icon with a normal and a pressed picture")

	// A later drop adds to the same icon
	$result_o:=Fnd_Gen_CfgIconGroup(Fnd_Gen_CfgIconFiles(New collection($scratchRoot_d.folder("extra").platformPath)); $icons_c)
	Fnd_Test_Assert(($result_o.added=1) && ($icons_c.length=2); "a later drop of the same name should merge, with 2 icons but there are "+String($icons_c.length))
	Fnd_Test_Assert($lock_o.sizeText="16, 24, 48, 256"; "Lock should now have 16, 24, 48, 256 but has "+String($lock_o.sizeText))
End if

// Hand-made dark pictures belong to the icon of the same name
$darkIcons_c:=New collection
$result_o:=Fnd_Gen_CfgIconGroup(Fnd_Gen_CfgIconFiles(New collection($scratchRoot_d.folder("dark").platformPath)); $darkIcons_c)
Fnd_Test_Assert($result_o.added=6; "6 dark-test pictures should be taken but "+String($result_o.added)+" were")
Fnd_Test_Assert($darkIcons_c.length=2; "the dark pictures should not make icons of their own: expected 2 icons but "+JSON Stringify($darkIcons_c.extract("key")))
$darkIcon_o:=$darkIcons_c.query("key = :1"; "x").first()
Fnd_Test_Assert($darkIcon_o#Null; "X should be an icon")

If ($darkIcon_o#Null)
	$entry_o:=$darkIcon_o.sizes["32"]
	Fnd_Test_Assert((String($entry_o.normal)#"") && (String($entry_o.pressed)#"") && (String($entry_o.darkNormal)#"") && (String($entry_o.darkPressed)#""); "X should have all four pictures at 32")
	Fnd_Test_Assert($darkIcon_o.sizeText="32, dark 32"; "X's sizes should read 32, dark 32 but read "+String($darkIcon_o.sizeText))
	Fnd_Test_Assert($darkIcon_o.warnText="Enlarged 1.5×; needs a 48 px source"; "X should warn about enlarging but warnText is "+String($darkIcon_o.warnText))
End if

$darkIcon_o:=$darkIcons_c.query("key = :1"; "z").first()
If ($darkIcon_o#Null)
	Fnd_Test_Assert((String($darkIcon_o.sizes["32"].darkNormal)#"") && (String($darkIcon_o.sizes["32"].darkPressed)=""); "a bare _dark picture should be the dark normal one")
End if

//MARK:- Fnd_Tlbr_IconConvert with pictures by size
If ($lock_o#Null)
	$count_i:=Fnd_Tlbr_IconConvert(Null; "MyLock"; $target_d; $lock_o.sizes)
	Fnd_Test_Assert($count_i=12; "converting an icon from its sizes should write 12 files but wrote "+String($count_i))

	$count_i:=0
	For each ($file_f; $target_d.files(fk ignore invisible))
		If (($file_f.extension=".png") && ($file_f.name="@MyLock@"))
			$count_i+=1
		End if
	End for each
	Fnd_Test_Assert($count_i=12; "there should be 12 MyLock files in the target but there are "+String($count_i))

	$sizes_o:=New object("Round_MyLock@2x.png"; New collection(64; 256); "MyLock.png"; New collection(24; 96); "16_MyLock_dark.png"; New collection(16; 64); "MyLock@2x_dark.png"; New collection(48; 192))
	For each ($key_t; $sizes_o)
		$picture_pic:=$blank_pic
		READ PICTURE FILE($target_d.file($key_t).platformPath; $picture_pic)
		PICTURE PROPERTIES($picture_pic; $width_r; $height_r)
		Fnd_Test_Assert($width_r=$sizes_o[$key_t][0]; $key_t+" should be "+String($sizes_o[$key_t][0])+" wide but is "+String($width_r))
		Fnd_Test_Assert($height_r=$sizes_o[$key_t][1]; $key_t+" should be "+String($sizes_o[$key_t][1])+" high but is "+String($height_r))
	End for each

	// One small picture still makes every strip
	$count_i:=Fnd_Tlbr_IconConvert(Null; "Tiny"; $target_d; New object("16"; $lock_o.sizes["16"]))
	Fnd_Test_Assert($count_i=12; "an icon with a 16 pixel picture only should still write 12 files but wrote "+String($count_i))
	$count_i:=Fnd_Tlbr_IconConvert(Null; "Nothing"; $target_d; New object)
	Fnd_Test_Assert($count_i=0; "an icon with no pictures should write nothing but wrote "+String($count_i))

	//MARK:- Fnd_Gen_CfgIconExists and Fnd_Gen_CfgIconCheck
	Fnd_Test_Assert(Fnd_Gen_CfgIconExists("MyLock"; $target_d); "the files of MyLock should be found")
	Fnd_Test_Assert(Not(Fnd_Gen_CfgIconExists("Nobody"; $target_d)); "the files of Nobody should not be found")
	Fnd_Test_Assert(Not(Fnd_Gen_CfgIconExists(""; $target_d)); "an empty name should not be found")
	$picture_pic:=$blank_pic
	READ PICTURE FILE($target_d.file("MyLock.png").platformPath; $picture_pic)
	WRITE PICTURE FILE($target_d.file("16_Zed@2x_dark.png").platformPath; $picture_pic; ".png")
	Fnd_Test_Assert(Fnd_Gen_CfgIconExists("Zed"; $target_d); "a single file of the twelve should be enough")

	$case_o:=New object("name"; " a/b:c "; "base"; "Add v2")
	Fnd_Gen_CfgIconCheck($case_o; $target_d)
	Fnd_Test_Assert(($case_o.name="abc") && (Not(Bool($case_o.exists))) && (String($case_o.existsText)=""); "the marks should be taken out of a name, giving abc, not found, but it is "+JSON Stringify($case_o))
	$case_o:=New object("name"; "MyLock"; "base"; "Lock")
	Fnd_Gen_CfgIconCheck($case_o; $target_d)
	Fnd_Test_Assert(Bool($case_o.exists) && (Position("exists"; String($case_o.existsText))>0); "a name with files should be flagged but it is "+JSON Stringify($case_o))
	$case_o:=New object("name"; "  "; "base"; "Add v2")
	Fnd_Gen_CfgIconCheck($case_o; $target_d)
	Fnd_Test_Assert($case_o.name="AddV2"; "an empty name should go back to the default AddV2 but is "+String($case_o.name))

	//MARK:- Fnd_Gen_CfgIconPreview
	Fnd_Gen_CfgIconPreview($lock_o)
	$sizes_o:=New object("pRoundLight"; 64; "pRoundDark"; 64; "pPlainLight"; 48; "pPlainDark"; 48)
	For each ($key_t; $sizes_o)
		$picture_pic:=$blank_pic
		$picture_pic:=$lock_o[$key_t]
		PICTURE PROPERTIES($picture_pic; $width_r; $height_r)
		Fnd_Test_Assert(($width_r=$sizes_o[$key_t]) && ($height_r=$sizes_o[$key_t]); $key_t+" should be "+String($sizes_o[$key_t])+" pixels square but is "+String($width_r)+" by "+String($height_r))
	End for each

	//MARK:- Fnd_Gen_CfgIconRun
	Fnd_Gen_CfgIconPreview($add_o)
	$add_o.convert:=False
	$result_o:=Fnd_Gen_CfgIconRun($icons_c; $target2_d; True)
	Fnd_Test_Assert(($result_o.converted=1) && ($result_o.files=12) && ($result_o.skipped=0) && ($result_o.failed=0); "only the ticked icon should be written but the result is "+JSON Stringify($result_o))
	Fnd_Test_Assert(Fnd_Gen_CfgIconExists("Lock"; $target2_d) && (Not(Fnd_Gen_CfgIconExists("AddV2"; $target2_d))); "Lock should be written and AddV2 not")

	$lock_o.replace:=False
	$add_o.convert:=True
	$result_o:=Fnd_Gen_CfgIconRun($icons_c; $target2_d; True)
	Fnd_Test_Assert(($result_o.converted=1) && ($result_o.skipped=1); "an existing icon without Replace should be skipped and AddV2 written but the result is "+JSON Stringify($result_o))

	$lock_o.replace:=True
	$result_o:=Fnd_Gen_CfgIconRun($icons_c; $target2_d; True)
	Fnd_Test_Assert(($result_o.converted=2) && ($result_o.skipped=0) && ($result_o.files=24); "with Replace both should be written but the result is "+JSON Stringify($result_o))

	//MARK:- Fnd_Gen_CfgIconHostSet and the fromHost mark
	$target3_d:=$scratchRoot_d.folder("target3")
	$host_d:=$scratchRoot_d.folder("hostpics")
	$host_d.create()
	$scratchRoot_d.file("png/16x16/Lock.png").copyTo($host_d; "Lock_a.png")
	$scratchRoot_d.file("png/16x16/Lock.png").copyTo($host_d; "Lock_b.png")
	$scratchRoot_d.file("png/16x16/Lock.png").copyTo($host_d; "Lock_c.png")
	$scratchRoot_d.file("png/16x16/Lock.png").copyTo($host_d; "Add v2_a.png")
	$scratchRoot_d.file("png/16x16/Lock.png").copyTo($host_d; "Fnd_Bttn_Home_a.png")
	$scratchRoot_d.file("png/16x16/Lock.png").copyTo($host_d; "Fnd_Bttn_Home_b.png")
	$scratchRoot_d.file("png/16x16/Lock.png").copyTo($host_d; "Only_b.png")
	$scratchRoot_d.file("png/16x16/Lock.png").copyTo($host_d; "Lock_dark_a.png")
	$scratchRoot_d.file("png/16x16/Lock.png").copyTo($host_d; "Lock_dark_b.png")
	$scratchRoot_d.file("png/16x16/Lock.png").copyTo($host_d; "Add v2_dark.png")
	$host_d.file("readme.txt").setText("not a picture")
	Fnd_Tlbr_IconConvert(Null; "Lock"; $target3_d; $lock_o.sizes)

	$oldPath_t:=Fnd_Bttn_AlternativePicturePath
	Fnd_Bttn_AlternativePicturePath($host_d.platformPath)
	$result_o:=Fnd_Gen_CfgIconHostSet($target3_d)
	Fnd_Test_Assert(($result_o.icons=2) && ($result_o.converted=1); "the host set should have 2 icons, 1 converted, but is "+JSON Stringify($result_o))
	Fnd_Test_Assert(($result_o.files.length=6) && ($result_o.names.indexOf("Lock")>=0) && ($result_o.names.indexOf("AddV2")>=0) && ($result_o.names.length=2); "the host set should list Lock_a, Lock_b, Add v2_a and their dark pictures, named Lock and AddV2, but is "+JSON Stringify($result_o))
	Fnd_Test_Assert(($result_o.path=$host_d.platformPath) && ($result_o.relative=Substring($host_d.platformPath; 1; Length($host_d.platformPath)-1)); "a folder outside Resources should be shown in full without its closing separator but is "+String($result_o.relative))
	$result_o:=Fnd_Gen_CfgIconHostSet($target2_d)
	Fnd_Test_Assert(($result_o.icons=2) && ($result_o.converted=2); "with the other target both should be converted but is "+JSON Stringify($result_o))

	Fnd_Bttn_AlternativePicturePath(Folder("/RESOURCES/Fnd_Dev_Configurator"; *).platformPath)
	$result_o:=Fnd_Gen_CfgIconHostSet($target3_d)
	Fnd_Test_Assert(($result_o.icons=0) && ($result_o.relative="Resources/Fnd_Dev_Configurator"); "a folder in Resources should be shown relative to it but is "+JSON Stringify($result_o))

	Fnd_Bttn_AlternativePicturePath($scratchRoot_d.folder("nowhere").platformPath)
	$result_o:=Fnd_Gen_CfgIconHostSet($target3_d)
	Fnd_Test_Assert(($result_o.path="") && ($result_o.icons=0); "a missing folder should give nothing but is "+JSON Stringify($result_o))
	Fnd_Bttn_AlternativePicturePath("")
	$result_o:=Fnd_Gen_CfgIconHostSet($target3_d)
	Fnd_Test_Assert(($result_o.path="") && ($result_o.icons=0) && ($result_o.converted=0); "no folder set should give nothing but is "+JSON Stringify($result_o))

	// The page line
	Fnd_Bttn_AlternativePicturePath($host_d.platformPath)
	$html_t:=Fnd_Gen_CfgPageHtml($items_c.query("id = :1"; "iconConverter").first())
	Fnd_Test_Assert((Position("has its own toolbar pictures in"; $html_t)>0) && (Position("2 icons"; $html_t)>0) && (Position("{{"; $html_t)=0); "the converter page should mention the host's pictures")
	Fnd_Bttn_AlternativePicturePath("")
	$html_t:=Fnd_Gen_CfgPageHtml($items_c.query("id = :1"; "iconConverter").first())
	Fnd_Test_Assert(Position("has its own toolbar pictures in"; $html_t)=0; "the converter page should say nothing when no folder is set")
	Fnd_Bttn_AlternativePicturePath($oldPath_t)

	// Check: a host row says Already converted, a dropped row says exists
	$case_o:=New object("name"; "MyLock"; "base"; "Lock"; "fromHost"; True)
	Fnd_Gen_CfgIconCheck($case_o; $target_d)
	Fnd_Test_Assert(Bool($case_o.exists) && (Position("Already converted"; String($case_o.existsText))>0); "a host row with files should say Already converted but is "+JSON Stringify($case_o))
	$case_o:=New object("name"; "MyLock"; "base"; "Lock")
	Fnd_Gen_CfgIconCheck($case_o; $target_d)
	Fnd_Test_Assert(Bool($case_o.exists) && (Position("exists"; String($case_o.existsText))>0) && (Position("Already"; String($case_o.existsText))=0); "a dropped row with files should say exists but is "+JSON Stringify($case_o))
	$case_o:=New object("name"; "Nobody"; "base"; "Nobody"; "fromHost"; True)
	Fnd_Gen_CfgIconCheck($case_o; $target_d)
	Fnd_Test_Assert((Not(Bool($case_o.exists))) && (String($case_o.existsText)=""); "a host row without files should say nothing but is "+JSON Stringify($case_o))
End if

$scratchRoot_d.delete(Delete with contents)

//MARK:- done

Fnd_Test_End
