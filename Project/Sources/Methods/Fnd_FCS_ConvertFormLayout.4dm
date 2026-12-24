//%attributes = {"invisible":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_ConvertFormLayout (form; report)

// Second half of Fnd_FCS_ConvertInputForm: makes room for taller fields. Changes the
//   form object it is given.
// - Single-line fields, combo boxes and drop-down lists lose their own height and take it
//   from the Fnd_ThemeHeight style, as do the labels and buttons beside them. Those
//   fields no longer wrap, unless the form says they are multi-line.
// - Objects move down only where a taller field needs the room. Nothing moves
//   sideways or up, and rows stay in step across the whole form.
// - Lists, boxes and multi-line fields stretch if a row beside or inside them moves.

// Access: Private

// Parameters:
//   $form_o : Object : The form, already restyled by Fnd_FCS_ConvertInputForm
//   $report_o : Object : Gets heights (objects now sized by the style) and
//     addedHeight (how much taller the form is, in pixels)

// Created by Wayne Stewart on 2026-12-24
// ----------------------------------------------------

#DECLARE($form_o : Object; $report_o : Object)

var $page_o; $object_o; $item_o; $above_o; $field_o; $event_o : Object
var $items_c; $events_c; $shifts_c; $stretch_c; $lists_c; $buttons_c; $grown_c : Collection
var $name_t; $type_t; $key_t : Text
var $page_i; $shift_i; $need_i; $gap_i; $room_i; $extra_i; $best_i; $distance_i; $minLeft_i : Integer
var $bordered_b : Boolean

$stretch_c:=New collection("rectangle"; "oval"; "line"; "groupBox"; "tab"; "listbox"; "list"; "subform"; "webArea"; "write"; "view"; "plugin")
$lists_c:=New collection("combo"; "dropdown")
$buttons_c:=New collection("button"; "checkbox"; "radio")
$items_c:=New collection
$minLeft_i:=MAXINT

// Every object, with the height the layout must allow for: 24 on the Mac, and 19 drawn as 25 by Fluent UI
$page_i:=-1
For each ($page_o; $form_o.pages)
	$page_i:=$page_i+1
	If (($page_o#Null) && ($page_o.objects#Null))
		For each ($name_t; $page_o.objects)
			$object_o:=$page_o.objects[$name_t]
			$type_t:=String($object_o.type)
			$bordered_b:=(Position("Fnd_ThemeField"; String($object_o.class))>0)
			$item_o:=New object("page"; $page_i; "object"; $object_o; "type"; $type_t; "left"; Num($object_o.left); "right"; Num($object_o.left)+Num($object_o.width); \
				"top"; Num($object_o.top); "bottom"; Num($object_o.top)+Num($object_o.height); "height"; Num($object_o.height); "planned"; Num($object_o.height); \
				"kind"; "fixed"; "bordered"; $bordered_b; "beside"; False; "anchor"; Num($object_o.top))
			
			Case of 
				: (($item_o.height=0) & ($type_t#"line"))
					// No height of its own, so there is nothing to plan
				: ($stretch_c.indexOf($type_t)>=0)
					$item_o.kind:="stretch"
				: ((($type_t="input") | ($type_t="text")) & ($item_o.height>30))
					$item_o.kind:="stretch"
				: (Num($object_o.fontSize)>15)
					// Large type needs the height it has
				: (($item_o.height<=24) & (($bordered_b & (String($object_o.multiline)#"yes")) | ($lists_c.indexOf($type_t)>=0)))
					$item_o.kind:="field"
					$item_o.planned:=24
				: ((($type_t="text") | ($type_t="input")) & ($item_o.height>=11) & ($item_o.height<16))
					$item_o.planned:=16  // small label
			End case 
			
			If (($page_i>0) & ($item_o.left>0))
				$minLeft_i:=Choose($item_o.left<$minLeft_i; $item_o.left; $minLeft_i)
			End if 
			$items_c.push($item_o)
		End for each 
	End if 
End for each 

// A taller combo box in the same row as a field starts level with it, now that they are the same height
For each ($item_o; $items_c.query("kind = :1 and bordered = :2"; "field"; False))
	For each ($field_o; $items_c.query("kind = :1 and bordered = :2 and page = :3"; "field"; True; $item_o.page))
		If (Abs(($field_o.top+$field_o.bottom)-($item_o.top+$item_o.bottom))<=6)
			$item_o.top:=$field_o.top
			$item_o.bottom:=$field_o.bottom
			$item_o.height:=$field_o.height
			$item_o.anchor:=$field_o.top
		End if 
	End for each 
End for each 

// Labels, buttons and icons in the same row as a field move with it
For each ($item_o; $items_c.query("kind = :1 and height > 0 and height <= 24"; "fixed"))
	$best_i:=6000
	For each ($field_o; $items_c.query("kind = :1 and page = :2"; "field"; $item_o.page))
		If (($field_o.left>=($item_o.right-2)) | ($field_o.right<=($item_o.left+2)))
			$gap_i:=Choose($field_o.left>$item_o.left; $field_o.left-$item_o.right; $item_o.left-$field_o.right)
			$distance_i:=Abs(($field_o.top+$field_o.bottom)-($item_o.top+$item_o.bottom))\2
			If (($distance_i<6) & ((($distance_i*1000)+$gap_i)<$best_i))  // the closest row, then the nearest field in it
				$best_i:=($distance_i*1000)+$gap_i
				$item_o.beside:=True
				$item_o.anchor:=$field_o.top
			End if 
		End if 
	End for each 
	
	If ($item_o.beside)
		Case of 
			: (($item_o.type="text") | ($item_o.type="input"))
				$item_o.kind:="sized"
			: (($buttons_c.indexOf($item_o.type)>=0) && ((String($item_o.object.style)="") | (String($item_o.object.style)="regular")))
				$item_o.kind:="sized"
		End case 
		$item_o.planned:=Choose($item_o.kind="sized"; 24; $item_o.height)
	End if 
End for each 

// Work down the form. Each event is a place where something starts, or where something that
// stretches ends; the shift found there applies to everything below it as well.
$events_c:=New collection
For each ($item_o; $items_c)
	If (Not($item_o.beside))
		$events_c.push(New object("at"; $item_o.top; "item"; $item_o; "ends"; False))
		If ($item_o.kind="stretch")
			$events_c.push(New object("at"; $item_o.bottom; "item"; $item_o; "ends"; True))
		End if 
	End if 
End for each 
$events_c:=$events_c.orderBy("at asc")
$grown_c:=$items_c.filter(Formula($1.value.planned>$1.value.height))
$shifts_c:=New collection(New object("at"; -MAXINT; "shift"; 0))
$shift_i:=0

For each ($event_o; $events_c)
	$item_o:=$event_o.item
	For each ($above_o; $grown_c)
		$gap_i:=$event_o.at-$above_o.bottom
		If (($gap_i>=-1) & (($above_o.page=$item_o.page) | ($above_o.page=0) | ($item_o.page=0)) & ($above_o.left<$item_o.right) & ($item_o.left<$above_o.right))
			Case of 
				: ($event_o.ends)
					$room_i:=Choose($gap_i<6; $gap_i; 6)
				: (($item_o.kind="field") | $item_o.bordered | ($item_o.kind="stretch"))
					$room_i:=6
				: ($above_o.kind="field")
					$room_i:=2
				Else 
					$room_i:=Choose($gap_i<2; $gap_i; 2)
			End case 
			
			$need_i:=$above_o.anchor+$shifts_c.query("at <= :1"; $above_o.anchor).last().shift+$above_o.planned+$room_i-$event_o.at
			$shift_i:=Choose($need_i>$shift_i; $need_i; $shift_i)
		End if 
	End for each 
	$shifts_c.push(New object("at"; $event_o.at; "shift"; $shift_i))
End for each 

// Now move and size everything
For each ($item_o; $items_c)
	$object_o:=$item_o.object
	$shift_i:=$shifts_c.query("at <= :1"; $item_o.anchor).last().shift
	
	Case of 
		: (($item_o.kind="field") | ($item_o.kind="sized"))
			$object_o.top:=$item_o.anchor+$shift_i
			OB REMOVE($object_o; "height")  // the form's own height would beat the style sheet
			$object_o.class:=Choose(String($object_o.class)=""; "Fnd_ThemeHeight"; String($object_o.class)+" Fnd_ThemeHeight")
			$report_o.heights:=$report_o.heights+1
			If (($item_o.type="input") & (String($object_o.multiline)#"yes"))
				$object_o.multiline:="no"  // the default wraps, and part of a second line would show in the taller field
			End if 
			
			If (($item_o.type="text") & (String($object_o.textAlign)="right"))
				// Fluent UI text is about a fifth wider, so use any empty space on the left
				$extra_i:=Int(Num($object_o.width)/5)
				For each ($above_o; $items_c)
					If (($above_o.page=$item_o.page) & ($above_o.right<=$item_o.left) & ($above_o.top<$item_o.bottom) & ($item_o.top<$above_o.bottom))
						$extra_i:=Choose(($item_o.left-$above_o.right-8)<$extra_i; $item_o.left-$above_o.right-8; $extra_i)
					End if 
				End for each 
				$extra_i:=Choose(($item_o.left-$minLeft_i)<$extra_i; $item_o.left-$minLeft_i; $extra_i)
				If ($extra_i>0)
					$object_o.left:=$item_o.left-$extra_i
					$object_o.width:=Num($object_o.width)+$extra_i
				End if 
			End if 
			
		: ($item_o.beside)
			$object_o.top:=$item_o.anchor+$shift_i+((22-$item_o.height)\2)  // an icon: near the middle at either height
			
		: ($item_o.kind="stretch")
			$object_o.top:=$item_o.top+$shift_i
			If ($item_o.height>0)
				$object_o.height:=$item_o.bottom+$shifts_c.query("at <= :1"; $item_o.bottom).last().shift-Num($object_o.top)
			End if 
			
		Else 
			If ($shift_i>0)
				$object_o.top:=$item_o.top+$shift_i
			End if 
			If ($item_o.planned>$item_o.height)
				$object_o.height:=$item_o.planned
			End if 
	End case 
End for each 

// The form's own sizes and print markers follow
$shift_i:=$shifts_c.last().shift
$report_o.addedHeight:=$shift_i
For each ($key_t; New collection("height"; "windowMinHeight"; "windowMaxHeight"))
	If (Num($form_o[$key_t])>0)
		$form_o[$key_t]:=Num($form_o[$key_t])+$shift_i
	End if 
End for each 
For each ($key_t; New collection("markerHeader"; "markerBody"; "markerBreak"; "markerFooter"))
	If (Num($form_o[$key_t])>0)
		$form_o[$key_t]:=Num($form_o[$key_t])+$shifts_c.query("at <= :1"; Num($form_o[$key_t])).last().shift
	End if 
End for each 
