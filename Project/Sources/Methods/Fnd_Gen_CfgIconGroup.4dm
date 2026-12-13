//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconGroup (paths; icons) --> Object

// Sorts picture files into icons for the icon converter, and adds them to the list of icons. Files are
//   grouped by name, whatever folder they are in, so Lock.png in 16x16, 24x24 and 256x256 folders is
//   one icon, Lock, with three sizes. Each picture's size is read from the picture, never from its
//   folder's name. A name ending _a is the normal picture and one ending _b the pressed one, and the
//   two together are one icon; a picture with neither is used for both. A file ending _c is not used.
//   Hand-made dark pictures are named _dark_a (normal) and _dark_b (pressed), or _dark alone for the
//   normal one, and belong to the icon of the same name without _dark; they are never icons of their
//   own. Only .png files count. A name already in the list gains the new sizes, or has a size replaced.
// Each icon is an object with key (the lower case name, which groups), base, name (Fnd_Gen_CfgIconName
//   of base, for the user to edit), convert and replace (both True), sizes (see Fnd_Tlbr_IconConvert),
//   sizeText (the sizes, "16, 24, 256", then "dark" and the sizes that have a dark picture), warnText
//   (Fnd_Gen_CfgIconWarnings) and exists (False until checked). Each size in sizes is {normal; pressed;
//   darkNormal; darkPressed}. Its preview pictures are not made here.

// Access: Private

// Parameters:
//   $paths_c : Collection : The platform paths of the files (see Fnd_Gen_CfgIconFiles)
//   $icons_c : Collection : The icons so far, added to in place

// Returns:
//   $result_o : Object : {added; skipped; unreadable; unused; rows}, the pictures taken, the files that
//     were not PNG, the PNG files that could not be read, the _c files, and the icons added to or
//     made, as a collection

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($paths_c : Collection; $icons_c : Collection)->$result_o : Object

var $path_t; $name_t; $lower_t; $lightText_t; $darkText_t; $base_t; $tail_t; $key_t; $sizeKey_t; $oldHandler_t : Text
var $size_i; $cut_i : Integer
var $width_r; $height_r : Real
var $isPressed_b; $isDark_b : Boolean
var $touched_c; $sizes_c; $darkSizes_c; $touchedKeys_c : Collection
var $icon_o; $row_o; $entry_o : Object
var $picture_pic : Picture
var $blank_pic : Picture
var $file_f : 4D.File

$result_o:=New object("added"; 0; "skipped"; 0; "unreadable"; 0; "unused"; 0; "rows"; New collection)
$touched_c:=$result_o.rows
$touchedKeys_c:=New collection

If (($paths_c#Null) && ($icons_c#Null))
	For each ($path_t; $paths_c)
		$file_f:=File($path_t; fk platform path)
		
		If ($file_f.extension#".png")
			$result_o.skipped+=1
		Else 
			$name_t:=$file_f.name
			$tail_t:=""
			
			If (Length($name_t)>2)
				$tail_t:=Substring($name_t; Length($name_t)-1)
			End if 
			
			If ($tail_t="_c")
				$result_o.unused+=1
			Else 
				$isPressed_b:=($tail_t="_b")
				$isDark_b:=False
				$cut_i:=0
				$base_t:=$name_t
				$lower_t:=Lowercase($name_t)
				
				Case of 
					: ((Length($name_t)>7) && (Substring($lower_t; Length($name_t)-6)="_dark_a"))
						$isDark_b:=True
						$isPressed_b:=False
						$cut_i:=7
					: ((Length($name_t)>7) && (Substring($lower_t; Length($name_t)-6)="_dark_b"))
						$isDark_b:=True
						$isPressed_b:=True
						$cut_i:=7
					: ((Length($name_t)>5) && (Substring($lower_t; Length($name_t)-4)="_dark"))
						$isDark_b:=True
						$isPressed_b:=False
						$cut_i:=5
					: (($tail_t="_a") | ($tail_t="_b"))
						$cut_i:=2
				End case 
				
				If ($cut_i>0)
					$base_t:=Substring($name_t; 1; Length($name_t)-$cut_i)
				End if 
				
				// Fresh state, then the picture's own size
				$picture_pic:=$blank_pic
				$oldHandler_t:=Method called on error
				ON ERR CALL("Fnd_Gen_SilentError")
				READ PICTURE FILE($file_f.platformPath; $picture_pic)
				ON ERR CALL($oldHandler_t)
				
				$size_i:=0
				If (Picture size($picture_pic)>0)
					PICTURE PROPERTIES($picture_pic; $width_r; $height_r)
					$size_i:=Int(Choose($width_r>$height_r; $width_r; $height_r))
				End if 
				
				If ($size_i<=0)
					$result_o.unreadable+=1
				Else 
					$key_t:=Lowercase($base_t)
					$icon_o:=Null
					For each ($row_o; $icons_c)
						If (Compare strings($row_o.key; $key_t; sk char codes)=0)
							$icon_o:=$row_o
						End if 
					End for each 
					
					If ($icon_o=Null)
						$icon_o:=New object("key"; $key_t; "base"; $base_t; "name"; Fnd_Gen_CfgIconName($base_t); "convert"; True; "replace"; True; "sizes"; New object; "sizeText"; ""; "warnText"; ""; "exists"; False; "existsText"; "")
						$icons_c.push($icon_o)
					End if 
					
					$sizeKey_t:=String($size_i)
					If ($icon_o.sizes[$sizeKey_t]=Null)
						$icon_o.sizes[$sizeKey_t]:=New object("normal"; ""; "pressed"; ""; "darkNormal"; ""; "darkPressed"; "")
					End if 
					$entry_o:=$icon_o.sizes[$sizeKey_t]
					
					Case of 
						: ($isDark_b & $isPressed_b)
							$entry_o.darkPressed:=$file_f.platformPath
						: ($isDark_b)
							$entry_o.darkNormal:=$file_f.platformPath
						: ($isPressed_b)
							$entry_o.pressed:=$file_f.platformPath
						Else 
							$entry_o.normal:=$file_f.platformPath
					End case 
					
					If ($touchedKeys_c.indexOf($key_t)<0)
						$touchedKeys_c.push($key_t)
						$touched_c.push($icon_o)
					End if 
					$result_o.added+=1
				End if 
			End if 
		End if 
	End for each 
	
	// A size with only a pressed picture uses it as the normal one; the sizes are listed smallest first
	For each ($icon_o; $touched_c)
		$sizes_c:=New collection
		$darkSizes_c:=New collection
		
		For each ($sizeKey_t; $icon_o.sizes)
			$entry_o:=$icon_o.sizes[$sizeKey_t]
			If (String($entry_o.normal)="")
				$entry_o.normal:=$entry_o.pressed
				$entry_o.pressed:=""
			End if 
			If (String($entry_o.darkNormal)="")
				$entry_o.darkNormal:=$entry_o.darkPressed
				$entry_o.darkPressed:=""
			End if 
			
			If (String($entry_o.normal)#"")
				$sizes_c.push(Num($sizeKey_t))
			End if 
			If (String($entry_o.darkNormal)#"")
				$darkSizes_c.push(Num($sizeKey_t))
			End if 
		End for each 
		
		$lightText_t:=$sizes_c.sort().join(", ")
		$darkText_t:=""
		If ($darkSizes_c.length>0)
			$darkText_t:="dark "+$darkSizes_c.sort().join(", ")
		End if 
		
		If (($lightText_t#"") & ($darkText_t#""))
			$icon_o.sizeText:=($lightText_t+", "+$darkText_t)
		Else 
			$icon_o.sizeText:=($lightText_t+$darkText_t)
		End if 
		
		$icon_o.warnText:=Fnd_Gen_CfgIconWarnings($icon_o)
	End for each 
End if 
