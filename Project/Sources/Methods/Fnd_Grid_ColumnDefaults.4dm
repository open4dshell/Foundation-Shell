//%attributes = {"invisible":true,"folder":"Fnd_Grid","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Grid_ColumnDefaults ($fieldType_i : Integer; $format_t : Text) --> $defaults_o : Object

// The default width, alignment and format for a column of the given field type,
//   as Fnd_Out and Fnd_Incl both apply them. alignment is Null where the type does
//   not set one. The format passed in is kept when there is one; otherwise a real
//   gets its number format. A date, time or picture format is a format constant as
//   text: it may be passed as a number ("1"), as String(constant), or as
//   Char(constant), and comes back as number text. An unsupported type raises a bug
//   alert and gives width 0.

// Access: Private

// Parameters:
//   $fieldType_i : Integer : The field type (Is text, Is date and so on)
//   $format_t : Text : The format already chosen, or ""

// Returns:
//   $defaults_o : Object : width (Integer), alignment (Integer or Null), format (Text)

// Created by Wayne Stewart (Claude) on 2026-11-29
// Wayne Stewart (Claude), 2026-12-15 - Moved from Fnd_Out_ColumnDefaults
// ----------------------------------------------------

#DECLARE($fieldType_i : Integer; $format_t : Text)->$defaults_o : Object

$defaults_o:=New object("width"; 0; "alignment"; Null; "format"; $format_t)

If (($fieldType_i=Is date) | ($fieldType_i=Is time) | ($fieldType_i=Is picture))
	// Char(constant) is one character, and Num of it is 0: the constant is the character's code
	If ((Length($format_t)=1) && (Num($format_t)=0) && ($format_t#"0"))
		$defaults_o.format:=String(Character code($format_t))
	End if
End if

Case of
	: ($fieldType_i=Is alpha field) | ($fieldType_i=Is text)
		$defaults_o.width:=100

	: (($fieldType_i=Is integer) | ($fieldType_i=Is longint))
		$defaults_o.width:=65
		$defaults_o.alignment:=Align right

	: ($fieldType_i=Is real)
		$defaults_o.width:=65
		$defaults_o.alignment:=Align right
		If (Length($format_t)=0)  // Not ="": a control character such as Char(5) equals ""
			$defaults_o.format:="###,###,###,##0.00"
		End if

	: ($fieldType_i=Is boolean)
		$defaults_o.width:=19

	: ($fieldType_i=Is date)
		If (Length($format_t)=0)
			$defaults_o.format:=String(System date short)
		End if
		$defaults_o.width:=65

	: ($fieldType_i=Is time)
		If (Length($format_t)=0)
			$defaults_o.format:=String(HH MM AM PM)
		End if
		$defaults_o.width:=65

	: ($fieldType_i=Is picture)
		$defaults_o.width:=64
		If (Length($format_t)=0)
			$defaults_o.format:=String(Scaled to fit proportional)
		End if

	Else
		Fnd_Gen_BugAlert("Fnd_Grid_ColumnDefaults"; "Unable to handle field type "+String($fieldType_i)+".")
End case
