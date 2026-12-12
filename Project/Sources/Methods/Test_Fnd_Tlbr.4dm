//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Tlbr

// Characterises the toolbar's button stack as it stands, before anything is
//   changed. What it asserts is what the module does today.

// The stack only: Object_Draw, Redraw, UpdateButtons, UpdateBackground and
//   FormMethod all want a form and a window, and none of them can be reached
//   from a process that has neither. What can be reached is the eight parallel
//   process arrays behind Button_Add and its family, which is also the part a
//   modernisation would replace.

// The toolbar belongs to the process, so this builds its own and clears it
//   again at the end. Nothing outside this process sees any of it.

// Access: Private

// Created by Wayne Stewart (Claude) on 2026-08-15
// ----------------------------------------------------

var $result_t; $name_t; $developer_t; $other_t : Text
var $saved_o : Object
var $picture_pic; $blank_pic : Picture
var $count_i; $left_i; $top_i; $right_i; $bottom_i; $object_i; $drawn_i : Integer
var $svg_t; $ref_t; $scratch_t; $file_t : Text
var $source_d; $target_d; $scratchRoot_d : 4D.Folder
var $file_f : 4D.File
var $sizes_o : Object
var $width_i; $height_i; $written_i : Integer

Fnd_Tlbr_Init

//MARK:- Fnd_Tlbr_Info

$result_t:=Fnd_Tlbr_Info("version")
Fnd_Test_Assert($result_t="6.1"; "version should be 6.1 but is "+$result_t)

$result_t:=Fnd_Tlbr_Info("name")
Fnd_Test_Assert($result_t#""; "name should answer something but is empty")

$result_t:=Fnd_Tlbr_Info("something else")
Fnd_Test_Assert($result_t="Fnd_LabelNotRecognized"; "an unknown label should answer Fnd_LabelNotRecognized but answers "+$result_t)

//MARK:- an empty toolbar

Fnd_Tlbr_Clear

$count_i:=Fnd_Tlbr_Button_Count
Fnd_Test_Assert($count_i=0; "a cleared toolbar should hold nothing but holds "+String($count_i))

//MARK:- adding buttons

Fnd_Tlbr_Button_Add("btn_first"; "First"; "Fnd_Bttn_Address"; "SomeMethod")

$count_i:=Fnd_Tlbr_Button_Count
Fnd_Test_Assert($count_i=1; "one button should have been added but the count is "+String($count_i))

$name_t:=Fnd_Tlbr_Button_Name(1)
Fnd_Test_Assert($name_t="btn_first"; "the first button should be btn_first but is "+$name_t)

Fnd_Tlbr_Button_Add("btn_second"; "Second"; "Fnd_Bttn_Address"; "SomeMethod"; "S")

$count_i:=Fnd_Tlbr_Button_Count
Fnd_Test_Assert($count_i=2; "two buttons should be there but the count is "+String($count_i))

$name_t:=Fnd_Tlbr_Button_Name(2)
Fnd_Test_Assert($name_t="btn_second"; "the second button should be btn_second but is "+$name_t)

//MARK:- reading back what was set

$result_t:=Fnd_Tlbr_Button_Label("btn_first")
Fnd_Test_Assert($result_t="First"; "the label should be First but is "+$result_t)

$result_t:=Fnd_Tlbr_Button_Icon("btn_first")
Fnd_Test_Assert($result_t="Fnd_Bttn_Address"; "the icon should be Fnd_Bttn_Address but is "+$result_t)

$result_t:=Fnd_Tlbr_Button_Method("btn_first")
Fnd_Test_Assert($result_t="SomeMethod"; "the method should be SomeMethod but is "+$result_t)

//MARK:- changing them

$result_t:=Fnd_Tlbr_Button_Label("btn_first"; "Changed")
Fnd_Test_Assert($result_t="Changed"; "setting the label should answer Changed but answers "+$result_t)

$result_t:=Fnd_Tlbr_Button_Label("btn_first")
Fnd_Test_Assert($result_t="Changed"; "the label should have stayed Changed but is "+$result_t)

$result_t:=Fnd_Tlbr_Button_Icon("btn_first"; "Fnd_Bttn_Alarm")
Fnd_Test_Assert($result_t="Fnd_Bttn_Alarm"; "setting the icon should answer Fnd_Bttn_Alarm but answers "+$result_t)

$result_t:=Fnd_Tlbr_Button_Icon("btn_first"; "Fnd_Bttn_Alarm"; Fnd_Tlbr_IconsClassic)
$name_t:=Fnd.Tlbr.IconSets_c[Fnd_Tlbr_Object_GetNumber("btn_first")-1]
Fnd_Test_Assert($name_t="Classic"; "the button's own icon set should be Classic but is "+$name_t)

$result_t:=Fnd_Tlbr_Button_Method("btn_first"; "AnotherMethod")
Fnd_Test_Assert($result_t="AnotherMethod"; "setting the method should answer AnotherMethod but answers "+$result_t)

// A name that was never added.
$result_t:=Fnd_Tlbr_Button_Label("btn_never_added")
Fnd_Test_Assert($result_t=""; "an unknown button should answer an empty label but answers "+$result_t)

//MARK:- inserting before an existing button

Fnd_Tlbr_Button_Insert("btn_second"; "btn_middle"; "Middle"; "Fnd_Bttn_Address"; "SomeMethod")

$count_i:=Fnd_Tlbr_Button_Count
Fnd_Test_Assert($count_i=3; "three buttons should be there but the count is "+String($count_i))

$name_t:=Fnd_Tlbr_Button_Name(2)
Fnd_Test_Assert($name_t="btn_middle"; "the inserted button should be second but position two holds "+$name_t)

$name_t:=Fnd_Tlbr_Button_Name(3)
Fnd_Test_Assert($name_t="btn_second"; "btn_second should have moved to third but position three holds "+$name_t)

//MARK:- dividers take a place in the stack

Fnd_Tlbr_Divider_Add

$count_i:=Fnd_Tlbr_Button_Count
Fnd_Test_Assert($count_i=4; "a divider should occupy a place, making four, but the count is "+String($count_i))

//MARK:- the current button

$result_t:=Fnd_Tlbr_CurrentButton("btn_middle")
Fnd_Test_Assert($result_t="btn_middle"; "setting the current button should answer btn_middle but answers "+$result_t)

$result_t:=Fnd_Tlbr_CurrentButton
Fnd_Test_Assert($result_t="btn_middle"; "reading it back should give btn_middle but gives "+$result_t)

//MARK:- the pictures the redraw composes

// Setting the current button redraws, and the redraw composes one picture for each
//   object into Fnd.Tlbr.ButtonImages_c. They were 20 separate variables, found
//   with Get pointer by name, until FND-103.
$count_i:=Fnd.Tlbr.ButtonImages_c.length
Fnd_Test_Assert($count_i=20; "the picture collection should have 20 elements but has "+String($count_i))

$drawn_i:=0
For ($object_i; 1; $count_i)
	$picture_pic:=Fnd.Tlbr.ButtonImages_c[$object_i-1]
	If (Picture size($picture_pic)>0)
		$drawn_i+=1
	End if 
End for 
Fnd_Test_Assert($drawn_i>0; "at least one object should have a composed picture but "+String($drawn_i)+" have")

//MARK:- position, which has nothing drawn to measure

// Answered through pointers rather than returned. Nothing has been drawn, so
//   what matters here is that it fills them in rather than what with.
$left_i:=-1
$top_i:=-1
$right_i:=-1
$bottom_i:=-1

Fnd_Tlbr_Button_Position("btn_first"; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)

Fnd_Test_Assert($left_i#-1; "the left coordinate should have been written but is still "+String($left_i))

//MARK:- removing

Fnd_Tlbr_Button_Remove("btn_middle")

$count_i:=Fnd_Tlbr_Button_Count
Fnd_Test_Assert($count_i=3; "removing one should leave three but the count is "+String($count_i))

$result_t:=Fnd_Tlbr_Button_Label("btn_middle")
Fnd_Test_Assert($result_t=""; "the removed button should be gone but its label is "+$result_t)

$name_t:=Fnd_Tlbr_Button_Name(2)
Fnd_Test_Assert($name_t="btn_second"; "btn_second should have moved back to second but position two holds "+$name_t)

//MARK:- shortcut key names

$result_t:=Fnd_Tlbr_ShortcutKeyName_Get("S")
Fnd_Test_Assert($result_t#""; "a shortcut key should have a name but the answer is empty")

//MARK:- Fnd_Tlbr_StatusMessage with no form (the form object is set by name; here there is none)

$result_t:=Fnd_Tlbr_StatusMessage("3 of 9 records")
Fnd_Test_Assert($result_t="3 of 9 records"; "the status text should be '3 of 9 records' but is '"+$result_t+"'")
$result_t:=Fnd_Tlbr_StatusMessage
Fnd_Test_Assert($result_t="3 of 9 records"; "reading the status again should give '3 of 9 records' but gives '"+$result_t+"'")
$result_t:=Fnd_Tlbr_StatusMessage("")
Fnd_Test_Assert($result_t=""; "the status text should be cleared but is '"+$result_t+"'")

//MARK:- Fnd_Tlbr_Appearance

$name_t:=Fnd_Tlbr_Appearance(Fnd_Tlbr_Background)
$result_t:=Fnd_Tlbr_Appearance("background"; "DARKER")
Fnd_Test_Assert(Compare strings($result_t; "Darker"; sk char codes)=0; "the background should be Darker, in our spelling, but is "+$result_t)
$result_t:=Fnd_Tlbr_Appearance(Fnd_Tlbr_Background; $name_t)
Fnd_Test_Assert($result_t=$name_t; "the background should be back to "+$name_t+" but is "+$result_t)

$name_t:=Fnd_Tlbr_Appearance("Buttons")
$result_t:=Fnd_Tlbr_Appearance("Buttons"; "Round")
Fnd_Test_Assert($result_t="Round"; "the buttons should be Round but are "+$result_t)
$result_t:=Fnd_Tlbr_Appearance("Buttons"; $name_t)

$name_t:=Fnd_Tlbr_Appearance(Fnd_Tlbr_Icons)
Fnd_Test_Assert(($name_t="Lucide") | ($name_t="Phosphor"); "the icon set should be Lucide or Phosphor but is "+$name_t)
$result_t:=Fnd_Tlbr_Appearance(Fnd_Tlbr_Icons; Fnd_Tlbr_IconsPhosphor)
Fnd_Test_Assert($result_t="Phosphor"; "the icon set should be Phosphor but is "+$result_t)
$result_t:=Fnd_Tlbr_Appearance(Fnd_Tlbr_Icons; Fnd_Tlbr_IconsClassic)
Fnd_Test_Assert($result_t="Classic"; "the icon set should be Classic but is "+$result_t)
$result_t:=Fnd_Tlbr_Appearance(Fnd_Tlbr_Icons; $name_t)

//MARK:- Fnd_Tlbr_IconStem

For each ($name_t; New collection("Fess"; "Fnd_Bttn_Fess"; "Fnd_Bttn_24_Fess"; "Fnd_Bttn_16_Fess@2x"; "Fnd_Bttn_Round_Fess_dark"; "Fnd_Bttn_24_Fess@2x_dark"))
	$result_t:=Fnd_Tlbr_IconStem($name_t)
	Fnd_Test_Assert(Compare strings($result_t; "fess"; sk char codes)=0; $name_t+" should give fess but gives "+$result_t)
End for each 
$result_t:=Fnd_Tlbr_IconStem("Fnd_Bttn_24_DocMag")
Fnd_Test_Assert(Compare strings($result_t; "docmag"; sk char codes)=0; "Fnd_Bttn_24_DocMag should give docmag but gives "+$result_t)

//MARK:- the icon sets inside Foundation

Fnd_Test_Assert(File("/RESOURCES/Foundation/Toolbar/Classic/Fnd_Bttn_24_Star@2x.png").exists; "Classic should have Star")
Fnd_Test_Assert(File("/RESOURCES/Foundation/Toolbar/Classic/Fnd_Bttn_Round_Fess@2x_dark.png").exists; "Classic should have a dark Fess")

For each ($name_t; New collection("Lucide"; "Phosphor"))
	$count_i:=Folder("/RESOURCES/Foundation/Toolbar/"+$name_t+"/Tinted").files().length
	Fnd_Test_Assert($count_i=Folder("/RESOURCES/Foundation/Toolbar/"+$name_t+"/Single").files().length; $name_t+" should have as many Tinted pictures as Single ones")
	Fnd_Test_Assert(File("/RESOURCES/Foundation/Toolbar/"+$name_t+"/Single/Fnd_Bttn_24_Fess@2x_dark.png").exists; $name_t+" should have Fess")
	Fnd_Test_Assert(File("/RESOURCES/Foundation/Toolbar/"+$name_t+"/LICENSE.txt").exists; $name_t+" should ship its licence")
End for each 

//MARK:- the user's own appearance overrides the developer's
$saved_o:=Fnd_Pref_GetObject("Fnd_Tlbr: Appearance")  // Put back at the end
$developer_t:=Fnd_Tlbr_Appearance(Fnd_Tlbr_Buttons)
$other_t:=Choose($developer_t="Round"; "Plain"; "Round")
Fnd_Tlbr_UserAppearance(Fnd_Tlbr_Buttons; $other_t)
Fnd_Test_Assert(Fnd_Tlbr_Appearance(Fnd_Tlbr_Buttons)=$other_t; "the user's buttons should win, "+$other_t+", but got "+Fnd_Tlbr_Appearance(Fnd_Tlbr_Buttons))
Fnd_Test_Assert(Fnd_Pref_GetObject("Fnd_Tlbr: Appearance").buttons=$other_t; "the user's choice should be saved in their preferences")
Fnd_Tlbr_UserAppearance(Fnd_Tlbr_Buttons; "")
Fnd_Test_Assert(Fnd_Tlbr_Appearance(Fnd_Tlbr_Buttons)=$developer_t; "removing the user's choice should give the developer's back")
Fnd_Tlbr_UserAppearance(Fnd_Tlbr_Icons; "Nonsense")
Fnd_Test_Assert(Fnd_Tlbr_Appearance(Fnd_Tlbr_Icons)#"Nonsense"; "a user value that is not a choice should be ignored")
Fnd_Tlbr_UserAppearance(""; "")
Fnd_Test_Assert(Fnd_Tlbr_UserAppearance(Fnd_Tlbr_Icons)=""; "an empty setting should remove every user choice")
For each ($name_t; $saved_o)
	Fnd_Tlbr_UserAppearance($name_t; String($saved_o[$name_t]))
End for each 

//MARK:- Fnd_Tlbr_IconConvert

$scratch_t:="FndTlbrIconTest_"+String(Random)+"_"+String(Milliseconds)
$scratchRoot_d:=Folder(Temporary folder; fk platform path).folder($scratch_t)
$source_d:=$scratchRoot_d.folder("source")
$target_d:=$scratchRoot_d.folder("target")
$source_d.create()

$svg_t:="<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"32\" height=\"32\" viewBox=\"0 0 32 32\"><rect x=\"4\" y=\"4\" width=\"24\" height=\"24\" fill=\"#CC3300\"/></svg>"
$ref_t:=DOM Parse XML variable($svg_t)
SVG EXPORT TO PICTURE($ref_t; $picture_pic; Copy XML data source)
DOM CLOSE XML($ref_t)
CONVERT PICTURE($picture_pic; ".png")
WRITE PICTURE FILE($source_d.file("Probe_a.png").platformPath; $picture_pic; ".png")  // No _b, to use the fallback

$count_i:=Fnd_Tlbr_IconConvert($source_d; "Probe"; $target_d)
Fnd_Test_Assert($count_i=12; "converting an icon should write 12 files but wrote "+String($count_i))

$written_i:=0
For each ($file_f; $target_d.files(fk ignore invisible))
	If ($file_f.extension=".png")
		$written_i+=1
	End if 
End for each 
Fnd_Test_Assert($written_i=12; "there should be 12 png files in the target but there are "+String($written_i))

$sizes_o:=New object("Round_Probe@2x.png"; New collection(64; 256); "Probe.png"; New collection(24; 96); "16_Probe_dark.png"; New collection(16; 64))
For each ($file_t; $sizes_o)
	$picture_pic:=$blank_pic  // Fresh state
	READ PICTURE FILE($target_d.file($file_t).platformPath; $picture_pic)
	PICTURE PROPERTIES($picture_pic; $width_i; $height_i)
	Fnd_Test_Assert($width_i=$sizes_o[$file_t][0]; $file_t+" should be "+String($sizes_o[$file_t][0])+" wide but is "+String($width_i))
	Fnd_Test_Assert($height_i=$sizes_o[$file_t][1]; $file_t+" should be "+String($sizes_o[$file_t][1])+" high but is "+String($height_i))
End for each 

$count_i:=Fnd_Tlbr_IconConvert($source_d; "NoSuchIcon"; $target_d)
Fnd_Test_Assert($count_i=0; "a missing icon should write nothing but wrote "+String($count_i))

$scratchRoot_d.delete(Delete with contents)

//MARK:- leave the process as it was found

Fnd_Tlbr_Clear

$count_i:=Fnd_Tlbr_Button_Count
Fnd_Test_Assert($count_i=0; "the toolbar should have been cleared but holds "+String($count_i))

//MARK:- done

Fnd_Test_End
