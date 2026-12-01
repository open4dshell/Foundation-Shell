//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_AddSearchField (->field | path | searchObject {; operator {; title}})

// Declares one field the output list's search box looks in. Call it once for
//   each field, from Fnd_Hook_Out_SearchFields. A table with no declared fields
//   gets no search box.

// The first parameter is one of:

// 1. A field pointer: ->[Contacts]LastName
// 2. A text attribute path, for a field reached through relations:
//    "contact.LastName"
// 3. An object, for the tech-savvy: fo_field is the path, fo_operator the
//    operator and fo_title the title. Each outranks the matching parameter.

// The title is the field's name in the search box's grey hint and its help tip.
//   It defaults to the field's virtual field name, as Fnd_VS_SetFieldTitle
//   gives it; a path with no virtual field name shows its last segment. An
//   operator of "" means begins.

// ```
//   Fnd_Out_AddSearchField(->[Contacts]LastName)
//   Fnd_Out_AddSearchField(->[Contacts]Company; "contains")
//   Fnd_Out_AddSearchField("contact.LastName")
//   Fnd_Out_AddSearchField(New object(fo_field; "contact.LastName"; fo_operator; "keyword"))
//   Fnd_Out_AddSearchField(->[Invoices]InvoiceNumber; ""; "Inv. #")
//   Fnd_Out_AddSearchField("contact.LastName"; "contains"; "Customer")
//   Fnd_Out_AddSearchField(New object(fo_field; "contact.LastName"; fo_title; "Customer"))
// ```

// Operators, for a text field. A number field is searched only when the search
//   text is a number, and a date field only when it is a date; other types are
//   ignored.

// ```
//   begins    The text starts with the search text. The default.
//   contains  The search text appears anywhere in the text.
//   keyword   The search text is a whole word in the text (4D's % operator).
//   exact     The text is the search text, with @ taken literally.
// ```

// Access: Shared

// Parameters:
//   $inField_v : Variant : A field pointer, a text attribute path, or a search object
//   $inOperator_t : Text : begins, contains, keyword or exact (optional; default begins)
//   $inTitle_t : Text : The name shown in the hint and help tip (optional; default the virtual field name)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-04
// ----------------------------------------------------

#DECLARE($inField_v : Variant; $inOperator_t : Text; $inTitle_t : Text)

var $path_t; $operator_t; $title_t : Text
var $field_ptr : Pointer
var $dataClass_o : Object

Fnd_Out_Init

$operator_t:=$inOperator_t
$title_t:=$inTitle_t

Case of 
	: (Value type($inField_v)=Is pointer)
		$path_t:=Field name($inField_v)
		$field_ptr:=$inField_v
		
	: (Value type($inField_v)=Is text)
		$path_t:=$inField_v
		
	: (Value type($inField_v)=Is object)
		$path_t:=String($inField_v.fo_field)
		If ($inField_v.fo_operator#Null)
			$operator_t:=String($inField_v.fo_operator)
		End if 
		If ($inField_v.fo_title#Null)
			$title_t:=String($inField_v.fo_title)
		End if 
End case 

If ($path_t#"")
	If ($title_t="")
		If (Value type($inField_v)#Is pointer)
			// A path is resolved from the list's own dataclass, when there is one
			If (Is table number valid(Fnd.out.currentTable))
				$dataClass_o:=ds[Table name(Fnd.out.currentTable)]
			End if 
			$field_ptr:=Fnd_Out_SearchFieldPointer($dataClass_o; $path_t)
		End if 
		
		If (Is nil pointer($field_ptr))
			$title_t:=Fnd_Out_fieldName($path_t)
		Else 
			$title_t:=Fnd_VS_FieldName($field_ptr)
		End if 
	End if 
	
	$operator_t:=Lowercase($operator_t)
	If (Position(" "+$operator_t+" "; " begins contains keyword exact ")=0)
		$operator_t:="begins"
	End if 
	
	Fnd.out.searchFields.push(New object("path"; $path_t; "operator"; $operator_t; "title"; $title_t))
End if 
