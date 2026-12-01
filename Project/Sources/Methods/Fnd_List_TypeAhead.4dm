//%attributes = {"invisible":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_TypeAhead (CharacterTyped)

// Multi-character type-ahead on choice list

// Access: Private

// Parameters: 
//   $charactertyped_t : Text : The character just typed

// Created by Wayne Stewart (2019-11-12)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($charactertyped_t : Text)

Fnd_List_Init


var $ArrayPosition_i; $asciiValue_i; $SortColumn_i; $TypeOfSortedArray_i : Integer
var $SortedArray_Ptr; $Header_Ptr : Pointer
var $Character_t : Text
ARRAY TEXT($choices_at; 0)


If (Fnd.List.useTypeAhead)
	
	If (Form.TypeAheadString=Null)
		Form.TypeAheadString:=""
	End if 
	
	Form.TypeAheadString:=Form.TypeAheadString+$charactertyped_t  // Add this character to the existing type-ahead buffer.
	COLLECTION TO ARRAY(Form.Choices; $choices_at)
	$Character_t:=Uppercase(Form.TypeAheadString)  //  Makes no sense for searching but when I am decrementing ascii values it will be a time saver
	
	Repeat 
		$ArrayPosition_i:=Find in array($choices_at; $Character_t+"@")
		If (Length($Character_t)=1)  // DB060319 - Added
			$asciiValue_i:=Character code($Character_t)-1
			$Character_t:=Char($asciiValue_i)
		Else 
			$asciiValue_i:=49  // Not used, but tested below.
			$Character_t:=Substring($Character_t; 1; Length($Character_t)-1)  // Try just the first letter if we couldn't match all letters.
		End if 
	Until (($ArrayPosition_i>0) | ($asciiValue_i<48))  //  i.e. 0
	
	If ($ArrayPosition_i>0)
		LISTBOX SELECT ROW(*; "Fnd_List_ListBox"; $ArrayPosition_i; lk replace selection)  // DB060319 - Added
		OBJECT SET SCROLL POSITION(*; "Fnd_List_ListBox"; $ArrayPosition_i)  // DB060319 - Added
	End if 
	
	SET TIMER(60)  // Clears the type-ahead buffer after one second of inactivity. See SLCT_FormMethod.
	
	
End if 
