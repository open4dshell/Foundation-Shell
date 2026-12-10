//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_LayoutPublish ($inName_t : Text) --> $status_o : Object

// Publishes the current table's live column choices as a shared layout, seen
//   by every machine using the same shared preferences. Replaces a shared
//   layout of the same name, keeping its default flag; a new one is not the
//   default. The layout in force becomes the shared one. Refused when the user
//   may not publish (Fnd_Out_PublishAllowed), and for a name that is Standard
//   or already a built-in or user layout.

// Access: Private

// Parameters:
//   $inName_t : Text : The name to publish the layout under

// Returns:
//   $status_o : Object : success:Boolean, error:Text

// Created by Wayne Stewart (Claude) on 2026-10-15
// Wayne Stewart, 2026-12-10 - publishes spareWidth
// ----------------------------------------------------

#DECLARE($inName_t : Text)->$status_o : Object

var $layouts_c : Collection
var $existing_o; $state_o; $newLayout_o; $shared_o; $previous_o : Object
var $index_i : Integer

$status_o:=New object("success"; False; "error"; "")

Case of

	: (Not(Fnd_Out_PublishAllowed()))
		$status_o.error:="You are not permitted to publish shared layouts."

	: ($inName_t="") | ($inName_t="Standard")
		$status_o.error:="\"" + $inName_t + "\" is a reserved layout name."

	Else

		$layouts_c:=Fnd_Out_LayoutList()
		$existing_o:=$layouts_c.query("name = :1 and kind # :2"; $inName_t; "shared").first()

		If ($existing_o#Null)

			$status_o.error:="A "+$existing_o.kind+" layout named \"" + $inName_t + "\" already exists."

		Else

			$state_o:=Fnd_Out_ViewOptionsLoad()

			$newLayout_o:=New object
			$newLayout_o.name:=$inName_t
			$newLayout_o.visibleColumns:=$state_o.visibleColumns
			$newLayout_o.columns:=$state_o.columns
			$newLayout_o.fontName:=$state_o.fontName
			$newLayout_o.textSize:=$state_o.textSize
			$newLayout_o.rowHeight:=$state_o.rowHeight
			$newLayout_o.rowPixels:=$state_o.rowPixels
			$newLayout_o.vAlign:=$state_o.vAlign
			$newLayout_o.spareWidth:=$state_o.spareWidth
			$newLayout_o.fillColor:=$state_o.fillColor
			$newLayout_o.altFillColor:=$state_o.altFillColor
			$newLayout_o.columnOverrides:=OB Copy($state_o.columnOverrides)
			$newLayout_o.rowStyle:=$state_o.rowStyle.copy()

			// Read afresh, just before the write: other machines share it
			$shared_o:=Fnd_Out_SharedLayoutsRead()
			$index_i:=$shared_o.layouts.extract("name").indexOf($inName_t)

			If ($index_i<0)
				$newLayout_o.default:=False
				$shared_o.layouts.push($newLayout_o)

			Else
				$previous_o:=$shared_o.layouts[$index_i]
				$newLayout_o.default:=Bool($previous_o.default)
				$shared_o.layouts[$index_i]:=$newLayout_o

			End if

			Fnd_Pref_SetObject(Fnd_Out_SharedPrefName(); $shared_o; Fnd_Pref_Shared)

			$state_o.layout:=$inName_t
			$state_o.edited:=False
			Fnd_Out_ViewOptionsSave($state_o)

			$status_o.success:=True

		End if

End case
