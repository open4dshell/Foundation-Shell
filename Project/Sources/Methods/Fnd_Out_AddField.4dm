//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_AddField (->field | formula | columnObject {; width{; header{; alignment{; format{; visible}}}}})

// Allows the developer to specify the columns to display in the output list.
//   Call multiple times to display multiple columns.

// The first parameter decides how the column is described, and the method reads
//   its type to tell which of three forms you have used. All three are current
//   and none is deprecated.

// 1. A field pointer. The simplest form, and the original one. The column
//    header defaults to the field's virtual-structure name.
// 2. A formula as text. Use this to display a calculation, or a field reached
//    through relations, which a pointer cannot express. The header defaults to
//    the name derived from the formula.
// 3. An object. Use this when a column needs more than the five trailing
//    parameters can carry — minimum and maximum widths, font style, an explicit
//    field type. Only fo_field is compulsory; every other property has a
//    default, listed below.

// Form 1, by pointer:

// ```
//   Fnd_Out_AddField(->[Invoice]Date; 80; "Invoice date")
// ```

// Form 2, by formula, for a calculation or a field reached through relations:

// ```
//   Fnd_Out_AddField("Invoice.Customer.Name"; 120)
// ```

// Form 3, by object, when the column needs more than the parameters carry:

// ```
//   $column_o:=New object("fo_field"; "Invoice.Total"; "fo_minWidth"; 60; \
//   "fo_maxWidth"; 200; "fo_hAlign"; Align right; "fo_style"; Bold)
//   Fnd_Out_AddField($column_o)
// ```

// Forms 1 and 2 take the column's settings from the trailing parameters. Form 3
//   takes them from the object instead — that is the point of it — so pass the
//   object alone.

// Object properties, with the default applied when the property is absent:

// ```
//   fo_field    Text     COMPULSORY. Field name, or a formula reaching one through relations. A
//               "Formula: " column returning a picture is detected as Is picture; fo_type can force it
//   fo_title    Text     Column header. Defaults to the name derived from fo_field
//   fo_type     Longint  Field type. Defaults to the type deduced from fo_field
//   fo_format   Text     Display format. Defaults to none. For a date, time or picture column it is
//               the format constant, e.g. "fo_format"; Scaled to fit prop centered (a picture
//               defaults to Scaled to fit proportional)
//   fo_hAlign   Longint  Align default | Align left | Align right | Align center. Defaults to Align default
//   fo_vAlign   Longint  Align top | Align center | Align bottom, for this column's cells. Defaults to
//               the list's (Fnd_Out_Default with Fnd_Out_VAlign), which itself defaults to Align center
//   fo_width    Longint  Column width. Defaults to 0, meaning the default width
//   fo_minWidth Longint  Minimum width. Defaults to 10
//   fo_maxWidth Longint  Maximum width. Defaults to 0, meaning no maximum
//   fo_style    Longint  Font style. Defaults to Plain
//   fo_visible  Boolean  Whether the column shows. Defaults to True (the auto-inserted
//               primary-key column 0 is always invisible regardless of this property)
// ```

// In forms 1 and 2 the format parameter takes String(<constant>) for a date, time or picture.

// Widths, in any form: 0 uses the default size, and a negative number auto-sizes
//   the column with that number as its minimum.

// A host method called from a formula must be shared ("Shared by components and host database"):
//   Foundation evaluates the formula in the component, which cannot see a method that is not.

// Access: Shared

// Parameters:
//   $inField_ptr : Variant : A field pointer, a formula as text, or a column object
//   $inWidth_i : Longint : The width for the column (optional, forms 1 and 2)
//   $inHeader_t : Text : The column header (optional, forms 1 and 2)
//   $inAlignment_i : Longint : The column alignment (optional, forms 1 and 2)
//   $inFormat_t : Text : The column display format (optional, forms 1 and 2)
//   $inVisible_b : Boolean : Visible column (optional, forms 1 and 2)

// Returns: Nothing

// Created by Dave Batton on Feb 8, 2005
// Wayne Stewart 2022-04-20: Rewrite for ORDA

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inField_ptr : Variant; $inWidth_i : Integer; $inHeader_t : Text; $inAlignment_i : Integer; $inFormat_t : Text; $inVisible_b : Boolean)

var $field_ptr : Pointer
var $width_i; $estimatedWidth_i; $alignment_i; $fieldType_i; $fieldLength_i; $numberOfColumns_i; $IDfieldType_i; $numberOfParameters_i; $maxWidth_i; $minWidth_i; $style_i : Integer
var $header_t; $fieldName_t; $format_t; $defaultFormat_t; $formula_t : Text
var $columnDefinition_o; $defaults_o : Object
var $visible_b; $visibleSupplied_b : Boolean
var $vAlign_v : Variant

Fnd_Out_Init

$numberOfParameters_i:=Count parameters

// Verify these are set up
If (Fnd.out.lbox=Null)
	Fnd.out.lbox:=New object("columns"; New collection)  // add the object and collection
End if 

If (Fnd.out.currentTable=0) | (Fnd.out.currentTable=Null)
	Fnd.out.currentTable:=Table(Fnd_Gen_CurrentTable)
	
End if 

If (Fnd.out.recordIDField=0) | (Fnd.out.recordIDField=Null)
	Fnd.out.recordIDField:=Fnd_Grid_PrimaryKey(Fnd.out.currentTable)
End if 

$numberOfColumns_i:=Fnd.out.lbox.columns.length  // The number of columns already in the listbox

// Set the defaults
$alignment_i:=Align left  // Default doesn't work like I want, because it centers the header labels.

$maxWidth_i:=32000
$minWidth_i:=10
$style_i:=Plain

If ($numberOfParameters_i>=2)
	If ($inWidth_i#0)
		$width_i:=$inWidth_i
	End if 
	If ($numberOfParameters_i>=3)
		If (Length($inHeader_t)#0)
			$header_t:=$inHeader_t
		End if 
		If ($numberOfParameters_i>=4)
			$alignment_i:=$inAlignment_i
			If ($numberOfParameters_i>=5)
				$format_t:=$inFormat_t
				If ($numberOfParameters_i>=6)
					$visible_b:=$inVisible_b
					$visibleSupplied_b:=True
				End if 
			End if 
		End if 
	End if 
End if 


Case of 
	: (Value type($inField_ptr)=Is pointer)
		$field_ptr:=$inField_ptr
		$formula_t:=Field name($field_ptr)
		$fieldType_i:=Type($field_ptr->)
		If (Length($header_t)=0)
			$header_t:=Fnd_VS_FieldName($field_ptr)
		End if 
		
	: (Value type($inField_ptr)=Is object)
		$formula_t:=$inField_ptr[fo_field]  // This is the only compulsory parameter
		If ($formula_t="Formula:@")
			$formula_t:="Formula: "+Fnd_Text_Trim(Substring($formula_t; 9))
		End if 
		$fieldType_i:=Choose($inField_ptr[fo_type]#Null; $inField_ptr[fo_type]; Fnd_Out_fieldType($formula_t))
		$defaultFormat_t:=Choose($inField_ptr[fo_format]#Null; String($inField_ptr[fo_format]); "")
		$alignment_i:=Choose($inField_ptr[fo_hAlign]#Null; $inField_ptr[fo_hAlign]; Align default)
		$vAlign_v:=$inField_ptr[fo_vAlign]  // Null when not supplied
		
		$maxWidth_i:=Choose($inField_ptr[fo_maxWidth]#Null; $inField_ptr[fo_maxWidth]; $maxWidth_i)
		$minWidth_i:=Choose($inField_ptr[fo_minWidth]#Null; $inField_ptr[fo_minWidth]; 10)
		$width_i:=Choose($inField_ptr[fo_width]#Null; $inField_ptr[fo_width]; 0)
		
		$style_i:=Choose($inField_ptr[fo_style]#Null; $inField_ptr[fo_style]; Plain)
		$header_t:=Choose($inField_ptr[fo_title]#Null; $inField_ptr[fo_title]; Fnd_Grid_FieldName($formula_t; Fnd.out.currentTable))
		If ($inField_ptr[fo_visible]#Null)
			$visible_b:=$inField_ptr[fo_visible]
			$visibleSupplied_b:=True
		End if 
		
	: (Value type($inField_ptr)=Is text)
		$formula_t:=$inField_ptr  // This is the only compulsory parameter
		If ($formula_t="Formula:@")
			$formula_t:="Formula: "+Fnd_Text_Trim(Substring($formula_t; 9))
		End if 
		$fieldType_i:=Fnd_Out_fieldType($formula_t)
		If (Length($header_t)=0)
			$header_t:=Fnd_Grid_FieldName($formula_t; Fnd.out.currentTable)
		End if 
		
End case 


$format_t:=Choose(Length($format_t)=0; $defaultFormat_t; $format_t)
$defaults_o:=Fnd_Grid_ColumnDefaults($fieldType_i; $format_t)  // Shared with Fnd_Incl
$estimatedWidth_i:=$defaults_o.width
If ($defaults_o.alignment#Null)
	$alignment_i:=$defaults_o.alignment
End if
$format_t:=$defaults_o.format  // A date, time or picture format is now number text

$width_i:=Choose(($width_i=0); $estimatedWidth_i; $width_i)

If ($numberOfColumns_i=0)  // No ID field yet in Column 0
	
	$columnDefinition_o:=New object
	$columnDefinition_o[fo_column]:=$numberOfColumns_i
	$field_ptr:=Field(Fnd.out.currentTable; Fnd.out.recordIDField)
	$columnDefinition_o.fo_field:=Field name($field_ptr)
	$IDfieldType_i:=Fnd_Out_fieldType($field_ptr)
	$columnDefinition_o.fo_hAlign:=Align left
	$columnDefinition_o.fo_maxWidth:=32000
	$columnDefinition_o.fo_minWidth:=50
	$columnDefinition_o.fo_title:=$columnDefinition_o.fo_field
	$columnDefinition_o.fo_type:=$IDfieldType_i
	$columnDefinition_o.fo_visible:=False
	$columnDefinition_o.fo_width:=100
	
	Fnd.out.lbox.columns.push($columnDefinition_o)
	
	$numberOfColumns_i:=Fnd.out.lbox.columns.length  // The number of columns already in the listbox
End if 

If (Not($visibleSupplied_b))
	$visible_b:=True  // Every column but the auto-inserted primary key defaults to visible
End if 


$columnDefinition_o:=New object
// Note the constant is exactly the same as the string it represents
$columnDefinition_o[fo_column]:=$numberOfColumns_i
$columnDefinition_o.fo_field:=$formula_t

If ($fieldType_i=Is time) | ($fieldType_i=Is date) | ($fieldType_i=Is picture)
	$columnDefinition_o.fo_format:=Num($format_t)
Else 
	$columnDefinition_o.fo_format:=$format_t
End if 

$columnDefinition_o.fo_hAlign:=$alignment_i
If ($vAlign_v#Null)
	$columnDefinition_o.fo_vAlign:=$vAlign_v
End if 
$columnDefinition_o.fo_maxWidth:=$maxWidth_i
$columnDefinition_o.fo_minWidth:=$minWidth_i
$columnDefinition_o.fo_style:=$style_i
$columnDefinition_o.fo_title:=$header_t
$columnDefinition_o.fo_type:=$fieldType_i
$columnDefinition_o.fo_visible:=$visible_b
$columnDefinition_o.fo_width:=$width_i

Fnd.out.lbox.columns.push($columnDefinition_o)
