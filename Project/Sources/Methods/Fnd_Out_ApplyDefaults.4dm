//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ApplyDefaults ($inTableNumber_i : Integer)

// Lays the programmed defaults (Fnd_Out_Default) and then the table's developer
//   file "appearance" over what Fnd.out holds, which is taken to be the form's
//   own: columnFontName, columnFontSize, columnRowHeight, columnRowPixels,
//   columnVAlign, columnSpareWidth, fillColor, altFillColor and maxColumns. Nothing set leaves a value alone. Also
//   seeds Fnd.out.allowCustom from the application default and the table's
//   allowCustomColumns, unless the list's own Fnd_Out_AllowCustomColumns call has set it.

// Access: Private

// Parameters:
//   $inTableNumber_i : Integer : The table whose developer file to read

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-10-14
// Wayne Stewart, 2026-12-10 - applies spareWidth
// ----------------------------------------------------

#DECLARE($inTableNumber_i : Integer)

var $formOwn_o; $programmed_o; $merged_o; $devConfig_o : Object

$programmed_o:=OB Copy(Storage.Fnd.Out.defaults)
$devConfig_o:=Fnd_Out_DevConfigForTable($inTableNumber_i)

$formOwn_o:=New object(\
	"fontName"; Fnd.out.columnFontName; \
	"textSize"; Fnd.out.columnFontSize; \
	"rowHeight"; Fnd.out.columnRowHeight; \
	"rowPixels"; Fnd.out.columnRowPixels; \
	"vAlign"; Fnd.out.columnVAlign; \
	"spareWidth"; Fnd.out.columnSpareWidth; \
	"fill"; Fnd.out.fillColor; \
	"altFill"; Fnd.out.altFillColor)

$merged_o:=Fnd_Out_AppearanceMerge($formOwn_o; $programmed_o; $devConfig_o.appearance; Null; Null)

Fnd.out.columnFontName:=$merged_o.fontName
Fnd.out.columnFontSize:=$merged_o.textSize
Fnd.out.columnRowHeight:=$merged_o.rowHeight
Fnd.out.columnRowPixels:=$merged_o.rowPixels
Fnd.out.columnVAlign:=Choose($merged_o.vAlign#Null; $merged_o.vAlign; Align center)
Fnd.out.columnSpareWidth:=Choose($merged_o.spareWidth#Null; $merged_o.spareWidth; "none")
Fnd.out.fillColor:=$merged_o.fill
Fnd.out.altFillColor:=$merged_o.altFill

If (Value type($programmed_o.maxColumns)=Is real)
	Fnd.out.maxColumns:=$programmed_o.maxColumns
End if

If (Not(Bool(Fnd.out.allowCustomSet)))  // The list's own choice stands
	Fnd.out.allowCustom:=Fnd_Out_CustomAllowed()
End if
