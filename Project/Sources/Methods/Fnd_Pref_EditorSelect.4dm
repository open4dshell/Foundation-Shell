//%attributes = {"invisible":true,"folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_EditorSelect

// Reacts to the editor's list box selection: flips to the editor page for the
//   selected row's type, loads its value into that page's bound variable, and
//   enables the delete button. No selection shows the neutral page.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-16
// ----------------------------------------------------

var $row_o : Object
var $hint_t : Text
var $strings_c : Collection

$row_o:=Form.currentPreference

If ($row_o=Null)
	FORM GOTO PAGE(1)
	OBJECT SET ENABLED(*; "btn_delete"; False)
	
Else 
	OBJECT SET ENABLED(*; "btn_delete"; True)
	
	Case of 
			
		: (Num($row_o.type)=Is boolean)
			Form.editBool:=(String($row_o.value)="true")
			FORM GOTO PAGE(3)
			
		: (Num($row_o.type)=Is object)
			Form.editObject:=String($row_o.value)
			FORM GOTO PAGE(4)
			
		: (Num($row_o.type)=-1)
			Form.editValue:=String($row_o.value)

			// Stored as "left, top, right, bottom" - Num ignores the leading
			//   space on each part after the comma.
			$strings_c:=Split string(Form.editValue; ",")
			Form.windowLeft:=Num($strings_c[0])
			Form.windowTop:=Num($strings_c[1])
			Form.windowRight:=Num($strings_c[2])
			Form.windowBottom:=Num($strings_c[3])
			FORM GOTO PAGE(5)
			
		Else 
			// Text, both numbers and a window's -1 share the text page; the
			//   hint line says what the field has to survive converting back to.
			Form.editValue:=String($row_o.value)
			
			Case of 
					
				: (Num($row_o.type)=Is longint)
					$hint_t:="A whole number."
				: (Num($row_o.type)=Is real)
					$hint_t:="A number."
				Else 
					$hint_t:="Text."
			End case 
			
			OBJECT SET TITLE(*; "label_valueHint"; $hint_t)
			FORM GOTO PAGE(2)
			
	End case 
	
End if 
