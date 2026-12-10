//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_LayoutSaveAs ($inName_t : Text) --> $status_o : Object

// Saves the current table's live column choices (as last applied through
//   Fnd_Out_ApplyViewOptions / Fnd_Out_LayoutApply) as a new user layout,
//   or replaces an existing user layout of the same name. Refuses a name
//   that collides with Standard, a built-in layout, or a shared layout - a
//   user layout may only ever be replaced by name, never shadow another kind.

// Access: Private

// Parameters:
//   $inName_t : Text : The name to save the layout under

// Returns:
//   $status_o : Object : success:Boolean, error:Text

// Created by Wayne Stewart (Claude) on 2026-09-15
// Wayne Stewart, 2026-12-10 - saves spareWidth
// ----------------------------------------------------

#DECLARE($inName_t : Text)->$status_o : Object

var $layouts_c : Collection
var $existing_o; $state_o; $newLayout_o : Object

$status_o:=New object("success"; False; "error"; "")

If ($inName_t="") | ($inName_t="Standard")

	$status_o.error:="\""+$inName_t+"\" is a reserved layout name."

Else

	$layouts_c:=Fnd_Out_LayoutList()
	$existing_o:=$layouts_c.query("name = :1 and kind # :2"; $inName_t; "user").first()

	If ($existing_o#Null)

		$status_o.error:="A "+$existing_o.kind+" layout named \""+$inName_t+"\" already exists."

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

		$state_o.layouts:=$state_o.layouts.filter(Formula($1.value.name#$inName_t))
		$state_o.layouts.push($newLayout_o)

		$state_o.layout:=$inName_t
		$state_o.edited:=False

		Fnd_Out_ViewOptionsSave($state_o)

		$status_o.success:=True

	End if

End if
