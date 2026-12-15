//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Dialog ($form_o : Object)

// Opens the Select window, a sheet on macOS and a movable dialog on Windows unless the
//   host has set a window type or position of its own, and shows the form in it. The
//   window is sized from the columns and the number of records (Fnd_Slct_WindowSize),
//   unless the host passed a rectangle to Fnd_Slct_WindowGeometry, whose width and height
//   are used instead. The rectangle the window has when it closes is kept for
//   Fnd_Slct_WindowGeometry to return, but does not size the next window. A list with a
//   picture column has rows 64 high, so the pictures can be seen. The form object is the
//   dialog's Form.

// The width is remembered for each chooser, that is for each table and set of columns, in
//   a local preference: the user's own if they resize the window, or else the width the
//   fitted columns needed (Fnd_Slct_WidthToKeep). So only the first use on a machine goes
//   by the declared widths. The height always follows the number of records.
//   Column widths are remembered with it once the user drags a column or presses
//   Cmd-Option-R, and are then used instead of fitting the columns. Cmd-Option-R also
//   hands a window the user resized back to the automatic width.

// Access: Private

// Parameters:
//   $form_o : Object : The dialog's Form: tableNum, allRecords, records, allowSearch, allowNew

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// Wayne Stewart (Claude), 2026-12-15 - Sized from its columns and records; the closing rectangle no longer sizes the next window
// Wayne Stewart, 2026-12-15 - The list is revealed once its columns have been fitted
// Wayne Stewart (Claude), 2026-12-15 - Remembers the width for each chooser in a local preference
// ----------------------------------------------------

#DECLARE($form_o : Object)

var $width_i; $height_i; $window_i; $left_i; $top_i; $right_i; $bottom_i; $columnsWidth_i; $rowCount_i; $rowHeight_i; $needWidth_i : Integer
var $table_ptr : Pointer
var $size_o; $spec_o; $column_o; $saved_o; $keep_o : Object
var $columns_c; $paths_c : Collection
var $savedColumns_o : Object
var $prefName_t : Text
var $hostSized_b : Boolean

Fnd_Slct_Init

// A rectangle the host asked for wins
$hostSized_b:=False
If (Fnd.Slct.geometry#Null)
	If ((Num(Fnd.Slct.geometry.windowRight)>Num(Fnd.Slct.geometry.windowLeft)) && (Num(Fnd.Slct.geometry.windowBottom)>Num(Fnd.Slct.geometry.windowTop)))
		$width_i:=Num(Fnd.Slct.geometry.windowRight)-Num(Fnd.Slct.geometry.windowLeft)
		$height_i:=Num(Fnd.Slct.geometry.windowBottom)-Num(Fnd.Slct.geometry.windowTop)
		$hostSized_b:=True
	End if 
End if 

// The columns' widths as Fnd_Slct_OnLoad will build them, and whether one is a picture
$table_ptr:=Table($form_o.tableNum)
$columns_c:=Fnd_Slct_Fields($table_ptr)
$columnsWidth_i:=0
$paths_c:=New collection
$rowHeight_i:=0  // The list's own
For each ($spec_o; $columns_c)
	$column_o:=Fnd_Grid_ColumnDef($form_o.tableNum; $spec_o.field; $spec_o.given)
	If ($column_o#Null)
		$columnsWidth_i:=$columnsWidth_i+$column_o.fo_width
		$paths_c.push(String($column_o.fo_field))
		If ($column_o.fo_type=Is picture)
			$rowHeight_i:=64  // As wide as a picture column is by default
		End if 
	End if 
End for each 
$form_o.rowHeight:=$rowHeight_i  // For Fnd_Slct_OnLoad

$prefName_t:="Fnd_Slct: Width ["+Table name($table_ptr)+"] "+$paths_c.join(",")
$saved_o:=Fnd_Pref_GetObject($prefName_t; Null; Fnd_Pref_Local)
$savedColumns_o:=Null
If ($saved_o#Null)
	$savedColumns_o:=$saved_o.columns
End if
$form_o.savedColumns:=$savedColumns_o  // For Fnd_Slct_ResizeAndShow

If (Not($hostSized_b))
	If ($saved_o#Null)
		$columnsWidth_i:=Num($saved_o.width)-60  // Fnd_Slct_WindowSize adds the 60 back
	End if
	
	$rowCount_i:=0
	If ($form_o.records#Null)
		$rowCount_i:=$form_o.records.length
	End if 
	
	$size_o:=Fnd_Slct_WindowSize($columnsWidth_i; $rowCount_i; Screen width; (Screen height-Menu bar height); $rowHeight_i)
	$width_i:=$size_o.width
	$height_i:=$size_o.height
End if 

If (Fnd_Wnd_Type=-1)  // The host has not chosen
	If (Is Windows)
		Fnd_Wnd_Type(Movable dialog box)
	Else 
		Fnd_Wnd_Type(Resizable sheet window)
	End if 
End if 

If (Fnd_Wnd_Position=-1)
	If (Fnd_Wnd_Type#Resizable sheet window)  // A resizable sheet already sits as a sheet
		Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)
	End if 
End if 

$window_i:=Fnd_Wnd_OpenWindow($width_i; $height_i)

$form_o.windowID:=$window_i

CALL FORM($window_i; "Fnd_Slct_ResizeAndShow")

DIALOG("Fnd_Slct"; $form_o)

GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; $window_i)
Fnd.Slct.lastGeometry:=New object("windowLeft"; $left_i; "windowTop"; $top_i; "windowRight"; $right_i; "windowBottom"; $bottom_i)

CLOSE WINDOW($window_i)

// The width for next time, unless the host chose it or the dialog closed before its columns were fitted
If (Not($hostSized_b) & Bool($form_o.fitted))
	$needWidth_i:=60+$form_o.columns.sum("fo_width")  // Their own widths: the last may be stretched on screen
	If ($needWidth_i<(304+$form_o.headingWidth))  // The heading, between the icon and the search box
		$needWidth_i:=304+$form_o.headingWidth
	End if
	If ($needWidth_i<440)  // The narrowest the window can be
		$needWidth_i:=440
	End if

	$keep_o:=Fnd_Slct_WidthToKeep($saved_o; $form_o.openWidth; ($right_i-$left_i); $needWidth_i; Bool($form_o.userResized); Bool($form_o.refitted))

	If (Bool($form_o.keepColumns))
		$savedColumns_o:=New object
		For each ($column_o; $form_o.columns)
			$savedColumns_o[$column_o.fo_field]:=$column_o.fo_width
		End for each
		If ($keep_o=Null)  // The window's width stays as it is
			$keep_o:=$saved_o
			If ($keep_o=Null)
				$keep_o:=New object("width"; $form_o.openWidth; "byUser"; False)
			End if
		End if
	End if

	If ($keep_o#Null)
		If ($savedColumns_o#Null)
			$keep_o.columns:=$savedColumns_o
		End if
		Fnd_Pref_SetObject($prefName_t; $keep_o; Fnd_Pref_Local)
	End if
End if
