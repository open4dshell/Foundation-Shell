//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Bttn

// Characterises Fnd_Bttn as it stands, before anything is changed. What it
//   asserts is what the module does today, not what it ought to do; where the
//   behaviour is a quirk it is pinned deliberately and noted at the assertion.

// The invalid-input branches end in Fnd_Gen_BugAlert, which since 2026-08-14
//   reports without blocking its caller. They are therefore characterised here,
//   at the cost of two dialogs shown by process 1 during a run — the alert still
//   happens, it just no longer stops the process that raised it.

// State is restored: the style, the platform, the alternative picture path and
//   the cache maximum are read before the run and put back at the end.

// Access: Private

// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------

var $originalStyle_t; $originalPlatform_t; $originalPath_t : Text
var $result_t; $cacheName_t; $picturePath_t : Text
var $originalCacheMaximum_i; $result_i; $width_i; $height_i; $noteWidth_i; $overrideWidth_i : Integer
var $originalIconName_t : Text
var $picture_pic; $cached_pic : Picture
var $pictureFile_file; $overrideFile_file : 4D.File
var $altFolder_folder : 4D.Folder
var $expected_o : Object
var $parts_c : Collection
var $case_t : Text
var $iconWidth_i; $iconHeight_i : Integer
var $picture_x : Blob

Fnd_Bttn_Init

// Read before anything touches them, so the module is left as it was found.
$originalStyle_t:=Fnd_Bttn_Style
$originalPlatform_t:=Fnd_Bttn_Platform
$originalPath_t:=Fnd_Bttn_AlternativePicturePath
$originalCacheMaximum_i:=Fnd_Bttn_CacheMaximumSize

//MARK:- Storage.Fnd.Bttn and Fnd.Bttn
Fnd_Test_Assert(Storage.Fnd.Bttn#Null; "Storage.Fnd.Bttn should exist after Fnd_Bttn_Init")
Fnd_Test_Assert(Bool(Storage.Fnd.Bttn.Initialized); "Storage.Fnd.Bttn.Initialized should be True")
$result_t:=String(Storage.Fnd.Bttn.picturePath)
Fnd_Test_Assert(Position("Fnd_Bttn_Pictures"+Folder separator; $result_t)>0; "the picture path should end in Fnd_Bttn_Pictures but is "+$result_t)
Fnd_Test_Assert(Value type(Fnd.Bttn.cache)=Is collection; "Fnd.Bttn.cache should be this process's picture cache")

//MARK:- Fnd_Bttn_Info

$result_t:=Fnd_Bttn_Info("version")
Fnd_Test_Assert($result_t="6.0"; "version should be 6.0 but is "+$result_t)

$result_t:=Fnd_Bttn_Info("name")
Fnd_Test_Assert($result_t="Foundation Buttons"; "name should be Foundation Buttons but is "+$result_t)

$result_t:=Fnd_Bttn_Info("something else")
Fnd_Test_Assert($result_t="Fnd_LabelNotRecognized"; "an unknown label should answer Fnd_LabelNotRecognized but answers "+$result_t)

//MARK:- Fnd_Bttn_ColorToString

$result_t:=Fnd_Bttn_ColorToString(0x00FF0000)
Fnd_Test_Assert($result_t="#ff0000"; "red should be #ff0000 but is "+$result_t)

$result_t:=Fnd_Bttn_ColorToString(0x0000FF00)
Fnd_Test_Assert($result_t="#00ff00"; "green should be #00ff00 but is "+$result_t)

$result_t:=Fnd_Bttn_ColorToString(0x000000FF)
Fnd_Test_Assert($result_t="#0000ff"; "blue should be #0000ff but is "+$result_t)

$result_t:=Fnd_Bttn_ColorToString(0)
Fnd_Test_Assert($result_t="#000000"; "black should be #000000 but is "+$result_t)

$result_t:=Fnd_Bttn_ColorToString(0x00FFFFFF)
Fnd_Test_Assert($result_t="#ffffff"; "white should be #ffffff but is "+$result_t)

// The length cases the method carries: a short value is padded to six, and an
//   eight character result has its first two dropped.
$result_t:=Fnd_Bttn_ColorToString(0x00000001)
Fnd_Test_Assert(Length($result_t)=7; "every colour should render as seven characters but this one is "+String(Length($result_t))+" ("+$result_t+")")

//MARK:- Fnd_Bttn_Style, valid values only

$result_t:=Fnd_Bttn_Style("Large")
Fnd_Test_Assert($result_t="Large"; "the style should be Large but is "+$result_t)

$result_t:=Fnd_Bttn_Style
Fnd_Test_Assert($result_t="Large"; "reading it back should give Large but gives "+$result_t)

$result_t:=Fnd_Bttn_Style("Small1")
Fnd_Test_Assert($result_t="Small1"; "the style should be Small1 but is "+$result_t)

$result_t:=Fnd_Bttn_Style("Small2")
Fnd_Test_Assert($result_t="Small2"; "the style should be Small2 but is "+$result_t)

$result_t:=Fnd_Bttn_Style("Prefs")
Fnd_Test_Assert($result_t="Prefs"; "the style should be Prefs but is "+$result_t)

//MARK:- Fnd_Bttn_Platform, valid values only

$result_t:=Fnd_Bttn_Platform("Mac")
Fnd_Test_Assert($result_t="Mac"; "the platform should be Mac but is "+$result_t)

$result_t:=Fnd_Bttn_Platform("Win")
Fnd_Test_Assert($result_t="Win"; "the platform should be Win but is "+$result_t)

// "Auto" resolves to the machine, and only ever answers Mac or Win.
$result_t:=Fnd_Bttn_Platform("Auto")
Fnd_Test_Assert(($result_t="Mac") || ($result_t="Win"); "Auto should resolve to Mac or Win but gives "+$result_t)

Fnd_Test_Assert($result_t=(Is Windows ? "Win" : "Mac"); "Auto should follow the machine but gives "+$result_t)

//MARK:- invalid input leaves the setting alone

// Both setters report through Fnd_Gen_BugAlert and fall through without
//   assigning, so the previous value survives. Each of these raises one dialog.
$result_t:=Fnd_Bttn_Style("Nonsense")
Fnd_Test_Assert($result_t="Prefs"; "an invalid style should leave Prefs in place but gives "+$result_t)

$result_t:=Fnd_Bttn_Style
Fnd_Test_Assert($result_t="Prefs"; "reading back after an invalid style should still give Prefs but gives "+$result_t)

Fnd_Bttn_Platform("Mac")
$result_t:=Fnd_Bttn_Platform("Nonsense")
Fnd_Test_Assert($result_t="Mac"; "an invalid platform should leave Mac in place but gives "+$result_t)

//MARK:- Fnd_Bttn_GetSizedIconName

// A name that is not ours is returned untouched, whatever the style.
Fnd_Bttn_Style("Large")
$result_t:=Fnd_Bttn_GetSizedIconName("SomeoneElses_Icon")
Fnd_Test_Assert($result_t="SomeoneElses_Icon"; "a foreign name should pass through but became "+$result_t)

// A name that already carries its size is returned untouched too.
$result_t:=Fnd_Bttn_GetSizedIconName("Fnd_Bttn_16_Address")
Fnd_Test_Assert($result_t="Fnd_Bttn_16_Address"; "an already sized name should pass through but became "+$result_t)

$result_t:=Fnd_Bttn_GetSizedIconName("Fnd_Bttn_32_Address")
Fnd_Test_Assert($result_t="Fnd_Bttn_32_Address"; "an already sized name should pass through but became "+$result_t)

// Small styles take 16 whatever the platform.
Fnd_Bttn_Style("Small1")
Fnd_Bttn_Platform("Mac")
$result_t:=Fnd_Bttn_GetSizedIconName("Fnd_Bttn_Address")
Fnd_Test_Assert($result_t="Fnd_Bttn_16_Address"; "Small1 on Mac should give the 16 name but gives "+$result_t)

Fnd_Bttn_Platform("Win")
$result_t:=Fnd_Bttn_GetSizedIconName("Fnd_Bttn_Address")
Fnd_Test_Assert($result_t="Fnd_Bttn_16_Address"; "Small1 on Win should give the 16 name but gives "+$result_t)

Fnd_Bttn_Style("Small2")
$result_t:=Fnd_Bttn_GetSizedIconName("Fnd_Bttn_Address")
Fnd_Test_Assert($result_t="Fnd_Bttn_16_Address"; "Small2 should give the 16 name but gives "+$result_t)

// Large and Prefs differ by platform: 24 on Windows, 32 on Mac.
Fnd_Bttn_Style("Large")
Fnd_Bttn_Platform("Win")
$result_t:=Fnd_Bttn_GetSizedIconName("Fnd_Bttn_Address")
Fnd_Test_Assert($result_t="Fnd_Bttn_24_Address"; "Large on Win should give the 24 name but gives "+$result_t)

Fnd_Bttn_Platform("Mac")
$result_t:=Fnd_Bttn_GetSizedIconName("Fnd_Bttn_Address")
Fnd_Test_Assert($result_t="Fnd_Bttn_32_Address"; "Large on Mac should give the 32 name but gives "+$result_t)

Fnd_Bttn_Style("Prefs")
Fnd_Bttn_Platform("Win")
$result_t:=Fnd_Bttn_GetSizedIconName("Fnd_Bttn_Address")
Fnd_Test_Assert($result_t="Fnd_Bttn_24_Address"; "Prefs on Win should give the 24 name but gives "+$result_t)

Fnd_Bttn_Platform("Mac")
$result_t:=Fnd_Bttn_GetSizedIconName("Fnd_Bttn_Address")
Fnd_Test_Assert($result_t="Fnd_Bttn_32_Address"; "Prefs on Mac should give the 32 name but gives "+$result_t)

//MARK:- Fnd_Bttn_GetPictureName

// The composite name is the cache key: style, platform, icon, label, variation,
//   separated by slashes. The variation is empty when it is not passed.
Fnd_Bttn_Style("Large")
Fnd_Bttn_Platform("Mac")

$result_t:=Fnd_Bttn_GetPictureName("Fnd_Bttn_Address"; "Contacts")
Fnd_Test_Assert($result_t="Large/Mac/Fnd_Bttn_Address/Contacts/"; "the composite name should end with an empty variation but is "+$result_t)

$result_t:=Fnd_Bttn_GetPictureName("Fnd_Bttn_Address"; "Contacts"; "rollover")
Fnd_Test_Assert($result_t="Large/Mac/Fnd_Bttn_Address/Contacts/rollover"; "the composite name should carry the variation but is "+$result_t)

// The name follows the style and platform, which is what makes it safe as a key.
Fnd_Bttn_Style("Small1")
$result_t:=Fnd_Bttn_GetPictureName("Fnd_Bttn_Address"; "Contacts")
Fnd_Test_Assert($result_t="Small1/Mac/Fnd_Bttn_Address/Contacts/"; "the composite name should follow the style but is "+$result_t)

//MARK:- Fnd_Bttn_AlternativePicturePath

$result_t:=Fnd_Bttn_AlternativePicturePath("/SOMEWHERE/Pictures/")
Fnd_Test_Assert($result_t="/SOMEWHERE/Pictures/"; "the path should be what was set but is "+$result_t)

$result_t:=Fnd_Bttn_AlternativePicturePath
Fnd_Test_Assert($result_t="/SOMEWHERE/Pictures/"; "reading it back should give the same path but gives "+$result_t)

// It takes anything, including an empty string, and does not test the path.
$result_t:=Fnd_Bttn_AlternativePicturePath("")
Fnd_Test_Assert($result_t=""; "an empty path should be accepted but gives "+$result_t)

//MARK:- Fnd_Bttn_CacheMaximumSize

// The quirk: the setter only accepts a value above 2 MB, so the cache cannot be
//   made smaller than that and a smaller request is ignored without a word.
$result_i:=Fnd_Bttn_CacheMaximumSize(4096*1024)
Fnd_Test_Assert($result_i=(4096*1024); "the maximum should be 4 MB but is "+String($result_i))

$result_i:=Fnd_Bttn_CacheMaximumSize(1024*1024)
Fnd_Test_Assert($result_i=(4096*1024); "a request below 2 MB should be ignored, leaving 4 MB, but gives "+String($result_i))

$result_i:=Fnd_Bttn_CacheMaximumSize(0)
Fnd_Test_Assert($result_i=(4096*1024); "a request of zero should be ignored, leaving 4 MB, but gives "+String($result_i))

$result_i:=Fnd_Bttn_CacheMaximumSize
Fnd_Test_Assert($result_i=(4096*1024); "reading it back should give 4 MB but gives "+String($result_i))

//MARK:- the picture cache, add and get and delete

$pictureFile_file:=Folder("/RESOURCES/Fnd_Bttn_Pictures").file("Fnd_Bttn_16_Address_a.png")
Fnd_Test_Assert($pictureFile_file.exists; "the test picture should exist at "+$pictureFile_file.path)

If ($pictureFile_file.exists)

	BLOB TO PICTURE($pictureFile_file.getContent(); $picture_pic)
	PICTURE PROPERTIES($picture_pic; $width_i; $height_i)
	Fnd_Test_Assert($width_i>0; "the test picture should have a width but is "+String($width_i))

	// The key has to be the one the module would build for itself, because
	//   Fnd_Bttn_GetPictureWidth takes the icon, the label and the variation and
	//   composes the name internally. An already sized icon name is used so that
	//   Fnd_Bttn_GetSizedIconName passes it through and the two agree whatever
	//   the style.
	$cacheName_t:=Fnd_Bttn_GetPictureName("Fnd_Bttn_16_Address"; "characterisation")

	$result_i:=Fnd.Bttn.cacheTotalMisses
	Fnd_Bttn_Cache_Image_Add($cacheName_t; $picture_pic)
	Fnd_Test_Assert(Fnd.Bttn.cache.query("name = :1"; $cacheName_t).length=1; "the cache should hold the added picture once")
	Fnd_Test_Assert(Fnd.Bttn.cacheTotalMisses=($result_i+1); "adding should count one miss")
	Fnd_Test_Assert(Fnd.Bttn.cacheTotalSize>0; "the cache total should include the added picture but is "+String(Fnd.Bttn.cacheTotalSize))

	$cached_pic:=Fnd_Bttn_Cache_Image_Get($cacheName_t)
	PICTURE PROPERTIES($cached_pic; $width_i; $height_i)
	Fnd_Test_Assert($width_i>0; "the cached picture should come back with a width but has "+String($width_i))

	// A cache hit answers the stored width. A miss would draw the button instead,
	//   which works headlessly but is not what this assertion is about.
	$result_i:=Fnd_Bttn_GetPictureWidth("Fnd_Bttn_16_Address"; "characterisation")
	Fnd_Test_Assert($result_i=$width_i; "a cache hit should answer the stored width "+String($width_i)+" but answers "+String($result_i))

	// A name that was never added answers with an empty picture rather than an
	//   error, which is what lets the callers treat a miss as "make it now".
	$cached_pic:=Fnd_Bttn_Cache_Image_Get("Test_Fnd_Bttn/never/added")
	PICTURE PROPERTIES($cached_pic; $width_i; $height_i)
	Fnd_Test_Assert($width_i=0; "a miss should answer an empty picture but answers one "+String($width_i)+" wide")

	Fnd_Bttn_Cache_Image_Delete($cacheName_t)

	$cached_pic:=Fnd_Bttn_Cache_Image_Get($cacheName_t)
	PICTURE PROPERTIES($cached_pic; $width_i; $height_i)
	Fnd_Test_Assert($width_i=0; "after deleting, the name should miss but answers a picture "+String($width_i)+" wide")

End if

//MARK:- Fnd_Dlg_LoadIcon and the alternative picture path

// FND-101: an alternative folder that lacks the icon must fall back to the
//   component's folder, while a PNG of the same name in it still wins.
Fnd_Dlg_Init
$originalIconName_t:=Fnd.Dlg.IconPictureName_t

$altFolder_folder:=Folder(Temporary folder; fk platform path).folder("Fnd_Bttn_Test_AltPictures")
If ($altFolder_folder.exists)
	$altFolder_folder.delete(Delete with contents)
End if
$altFolder_folder.create()
Fnd_Bttn_AlternativePicturePath($altFolder_folder.platformPath)

$pictureFile_file:=Folder("/RESOURCES/Fnd_Bttn_Pictures").file("Fnd_Dlg_OSX_NoteIcon.png")
BLOB TO PICTURE($pictureFile_file.getContent(); $picture_pic)
PICTURE PROPERTIES($picture_pic; $noteWidth_i; $height_i)

Fnd.Dlg.IconPictureName_t:="Fnd_Dlg_OSX_NoteIcon"
Fnd_Dlg_LoadIcon
PICTURE PROPERTIES(Fnd.Dlg.IconPicture; $width_i; $height_i)
Fnd_Test_Assert($width_i=$noteWidth_i; "an alternative folder without the note icon should fall back to the component's, "+String($noteWidth_i)+" wide, but gives "+String($width_i))

// The 16 px address icon stands in as an override; its width differs from the note icon's.
$overrideFile_file:=Folder("/RESOURCES/Fnd_Bttn_Pictures").file("Fnd_Bttn_16_Address_a.png")
BLOB TO PICTURE($overrideFile_file.getContent(); $picture_pic)
PICTURE PROPERTIES($picture_pic; $overrideWidth_i; $height_i)
Fnd_Test_Assert($overrideWidth_i#$noteWidth_i; "the override picture should differ in width from the note icon, both are "+String($noteWidth_i))

$overrideFile_file.copyTo($altFolder_folder; "Fnd_Dlg_OSX_NoteIcon.png")
Fnd_Dlg_LoadIcon
PICTURE PROPERTIES(Fnd.Dlg.IconPicture; $width_i; $height_i)
Fnd_Test_Assert($width_i=$overrideWidth_i; "a note icon in the alternative folder should override the component's, "+String($overrideWidth_i)+" wide, but gives "+String($width_i))

$overrideFile_file.copyTo($altFolder_folder; "Test_Fnd_Bttn_AltOnly.png")
Fnd.Dlg.IconPictureName_t:="Test_Fnd_Bttn_AltOnly"
Fnd_Dlg_LoadIcon
PICTURE PROPERTIES(Fnd.Dlg.IconPicture; $width_i; $height_i)
Fnd_Test_Assert($width_i=$overrideWidth_i; "a name found only in the alternative folder should load, "+String($overrideWidth_i)+" wide, but gives "+String($width_i))

Fnd.Dlg.IconPictureName_t:=$pictureFile_file.platformPath
Fnd_Dlg_LoadIcon
PICTURE PROPERTIES(Fnd.Dlg.IconPicture; $width_i; $height_i)
Fnd_Test_Assert($width_i=$noteWidth_i; "a full path should load, "+String($noteWidth_i)+" wide, but gives "+String($width_i))

$overrideFile_file.copyTo($altFolder_folder; "Test_Fnd_Bttn_Posix.png")
Fnd.Dlg.IconPictureName_t:=Convert path system to POSIX($altFolder_folder.file("Test_Fnd_Bttn_Posix.png").platformPath)
Fnd_Dlg_LoadIcon
PICTURE PROPERTIES(Fnd.Dlg.IconPicture; $width_i; $height_i)
Fnd_Test_Assert($width_i=$overrideWidth_i; "a full path in POSIX form should load, "+String($overrideWidth_i)+" wide, but gives "+String($width_i)+" from "+Fnd.Dlg.IconPictureName_t)

Fnd.Dlg.IconPictureName_t:=$originalIconName_t
$altFolder_folder.delete(Delete with contents)

//MARK:- composed buttons, every style on both platforms

// An icon-only button's size comes from the PNGs and the offsets in
//   Fnd_Bttn_SetVariables, so it is pinned. A label's width depends on the fonts
//   installed, so a labelled button is only compared with its icon-only twin.
//   The digest in each message is there to compare two runs on one machine.

$expected_o:=New object
$expected_o["Large/Mac/"]:="30x224"
$expected_o["Large/Mac/menu"]:="39x224"
$expected_o["Large/Win/"]:="67x208"
$expected_o["Large/Win/menu"]:="67x208"
$expected_o["Prefs/Mac/"]:="42x224"
$expected_o["Prefs/Mac/menu"]:="55x224"
$expected_o["Prefs/Mac/current"]:="42x224"
$expected_o["Prefs/Win/"]:="67x208"
$expected_o["Prefs/Win/menu"]:="67x208"
$expected_o["Prefs/Win/current"]:="67x208"
$expected_o["Small1/Mac/"]:="24x88"
$expected_o["Small1/Mac/menu"]:="34x88"
$expected_o["Small1/Win/"]:="24x88"
$expected_o["Small1/Win/menu"]:="34x88"
$expected_o["Small2/Mac/"]:="24x88"
$expected_o["Small2/Mac/menu"]:="34x88"
$expected_o["Small2/Win/"]:="24x88"
$expected_o["Small2/Win/menu"]:="34x88"

For each ($case_t; $expected_o)
	$parts_c:=Split string($case_t; "/")
	Fnd_Bttn_Style($parts_c[0])
	Fnd_Bttn_Platform($parts_c[1])
	
	$picture_pic:=Fnd_Bttn_GetPicture("Fnd_Bttn_Address"; ""; $parts_c[2])
	PICTURE PROPERTIES($picture_pic; $iconWidth_i; $iconHeight_i)
	PICTURE TO BLOB($picture_pic; $picture_x; ".png")
	$result_t:=String($iconWidth_i)+"x"+String($iconHeight_i)
	Fnd_Test_Assert($result_t=$expected_o[$case_t]; $case_t+" icon only should be "+$expected_o[$case_t]+" but is "+$result_t+" ("+Generate digest($picture_x; MD5 digest)+")")
	
	$picture_pic:=Fnd_Bttn_GetPicture("Fnd_Bttn_Address"; "Characterisation"; $parts_c[2])
	PICTURE PROPERTIES($picture_pic; $width_i; $height_i)
	PICTURE TO BLOB($picture_pic; $picture_x; ".png")
	$result_t:=String($width_i)+"x"+String($height_i)
	Fnd_Test_Assert(($width_i>=$iconWidth_i) & ($height_i=$iconHeight_i); $case_t+" with a label should be at least "+String($iconWidth_i)+" wide and "+String($iconHeight_i)+" high but is "+$result_t+" ("+Generate digest($picture_x; MD5 digest)+")")
End for each 

//MARK:- put the module back as it was found

Fnd_Bttn_Style($originalStyle_t)
Fnd_Bttn_Platform($originalPlatform_t)
Fnd_Bttn_AlternativePicturePath($originalPath_t)
Fnd_Bttn_CacheMaximumSize($originalCacheMaximum_i)

Fnd_Test_Assert(Fnd_Bttn_Style=$originalStyle_t; "the style should have been restored to "+$originalStyle_t+" but is "+Fnd_Bttn_Style)
Fnd_Test_Assert(Fnd_Bttn_Platform=$originalPlatform_t; "the platform should have been restored to "+$originalPlatform_t+" but is "+Fnd_Bttn_Platform)

//MARK:- done

Fnd_Test_End
