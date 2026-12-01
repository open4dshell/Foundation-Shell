//%attributes = {"invisible":true,"folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_EditorApply

// Applies the current editor page's value to the selected row, after checking
//   it still fits the type it is stored as. The row is the working copy: the
//   store is only written when Fnd_Pref_EditorSave runs.

// A window rectangle is the case worth the care: it is four coordinates in one
//   string, and a rectangle that is not four numbers would leave a window
//   unopenable at the size it is asked for next.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-15
// ----------------------------------------------------

var $row_o : Object
var $value_t; $complaint_t : Text
var $type_i : Integer
var $parts_c : Collection
var $part_v : Variant

$row_o:=Form.currentPreference

If ($row_o#Null)

	$type_i:=Num($row_o.type)
	$complaint_t:=""

	//MARK:- collect the page's value and check it against the stored type

	Case of

		: ($type_i=Is boolean)
			// A checkbox cannot be invalid, which is why Booleans get one.
			$value_t:=(Bool(Form.editBool)) ? "true" : "false"

		: ($type_i=Is object)
			$value_t:=String(Form.editObject)

			// Shape only. JSON Parse would say for certain, but it raises on bad
			//   input; a malformed body is left for the module to reject.
			If (Not(($value_t="{@}") || ($value_t="[@]")))
				$complaint_t:="This preference holds an object, written as JSON."
			End if

		: ($type_i=-1)
			$value_t:=String(Form.editValue)

			// "left, top, right, bottom", and nothing else.
			$parts_c:=Split string($value_t; ",")

			If ($parts_c.length#4)
				$complaint_t:="A window needs four coordinates: left, top, right, bottom."

			Else

				For each ($part_v; $parts_c)

					// Num answers 0 for anything unreadable, so a part that is
					//   not a number has to be caught by looking at it.
					If (Not(Fnd_Pref_EditorIsNumber(String($part_v))))
						$complaint_t:="Each window coordinate has to be a number."
					End if

				End for each

			End if

		: ($type_i=Is longint)
			$value_t:=String(Form.editValue)

			If (Not(Fnd_Pref_EditorIsNumber($value_t)))
				$complaint_t:="This preference holds a whole number."
			End if

		: ($type_i=Is real)
			$value_t:=String(Form.editValue)

			If (Not(Fnd_Pref_EditorIsNumber($value_t)))
				$complaint_t:="This preference holds a number."
			End if

		Else
			$value_t:=String(Form.editValue)

	End case

	//MARK:- write it to the row, or put the editor back to what the row holds

	If ($complaint_t="")

		$row_o.value:=$value_t
		$row_o.edited:=True

		// The list box draws Form.preferences. Changing a property of an element
		//   already inside that collection is not a change to the collection
		//   itself, so nothing invalidates the draw. Assigning the collection to
		//   itself is what makes the list box repaint - the same idiom
		//   Fnd_Out_Update uses on Form.listData for the same reason.
		Form.preferences:=Form.preferences

	Else

		Fnd_Gen_BugAlert("Fnd_Pref_EditorApply"; $complaint_t+" \""+$value_t+"\" was not saved.")

		// The edit is discarded by rereading the row, which still holds what
		//   was there before.
		Fnd_Pref_EditorSelect

	End if

End if
