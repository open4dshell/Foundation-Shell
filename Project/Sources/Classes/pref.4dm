/*  pref
 Created by: Wayne Stewart (Claude Opus 5) (2026-08-14)
 ------------------
The Fnd_Pref module as a class, so a host can reach it through the class store
instead of the method names.

Status: a first step, not a complete API. This class covers part of the
Fnd_Pref module and shows the direction Foundation's code is taking; the
Fnd_Pref_ methods remain the complete, supported interface, and more
functions will follow in later releases.

 In a host:         cs.fnd.pref.new().getText("Report: Last Folder"; "")
 Inside Foundation: cs.pref.new().getText("Report: Last Folder"; "")

The namespace is the "Component namespace in the class store" setting, which is
"fnd" here. It governs how the host sees these classes; inside the component
they are plain cs.<name>.

Not to be confused with cs.Fnd_Pref, which is the DataClass extension for the
[Fnd_Pref] table and belongs to the host that owns the table. This one is the
module's API and belongs to the component.

Design decisions and assumptions:
- Every function delegates to the Fnd_Pref_ method of the same behaviour. The
  methods remain the implementation, so the class cannot drift from them and
  adds no behavioural risk.
- Stateless, so new() is cheap and instances are interchangeable. Module state
  lives in Storage.Fnd.Pref, shared by both routes.
- getWindow is the one place the shape changes rather than passing through. The
  method writes through four pointers, which is not something to publish on a
  modern API, so this returns {left; top; right; bottom} - or Null when nothing
  is stored, which the pointer form signals by leaving the caller's variables
  alone.
- The scope argument is a constant or a label, the same Variant the methods
  take. On a getter it only says where to store a default it has to create; on
  remove it says where to delete from. See the method headers.
- 4D 20 LTS has no singletons, so a host instantiates: cs.fnd.pref.new(). From
  21 a shared singleton would allow cs.fnd.pref.me, and the functions below
  would not change.
*/

property version_t : Text
property name_t : Text

Class constructor
	This.version_t:="7.0"
	This.name_t:="Foundation Preferences"

	//MARK:- module

Function info($infoRequested_t : Text)->$result_t : Text
	// The module's own labels — "name" and "version".
	$result_t:=Fnd_Pref_Info($infoRequested_t)

Function path()->$result_t : Text
	// Where the local preferences file is, or would be.
	$result_t:=Fnd_Pref_Path

Function userName($name_t : Text)->$result_t : Text
	// The name the server preferences are owned by. Setting it reloads.
	If (Count parameters>=1)
		$result_t:=Fnd_Pref_UserName($name_t)

	Else
		$result_t:=Fnd_Pref_UserName

	End if

Function save()
	// Writes the local file and the user's server preferences. Called on quit.
	Fnd_Pref_SavePrefs

	//MARK:- reading

Function getText($name_t : Text; $default_t : Text; $scope_v : Variant)->$result_t : Text
	// The stored text, or the default. Passing a default stores it when the
	//   preference does not exist yet; the scope says where.
	Case of
		: (Count parameters>=3)
			$result_t:=Fnd_Pref_GetText($name_t; $default_t; $scope_v)

		: (Count parameters>=2)
			$result_t:=Fnd_Pref_GetText($name_t; $default_t)

		Else
			$result_t:=Fnd_Pref_GetText($name_t)

	End case

Function getBoolean($name_t : Text; $default_b : Boolean; $scope_v : Variant)->$result_b : Boolean
	// As getText, for a Boolean.
	Case of
		: (Count parameters>=3)
			$result_b:=Fnd_Pref_GetBoolean($name_t; $default_b; $scope_v)

		: (Count parameters>=2)
			$result_b:=Fnd_Pref_GetBoolean($name_t; $default_b)

		Else
			$result_b:=Fnd_Pref_GetBoolean($name_t)

	End case

Function getLongInt($name_t : Text; $default_i : Integer; $scope_v : Variant)->$result_i : Integer
	// As getText, for an Integer.
	Case of
		: (Count parameters>=3)
			$result_i:=Fnd_Pref_GetLongInt($name_t; $default_i; $scope_v)

		: (Count parameters>=2)
			$result_i:=Fnd_Pref_GetLongInt($name_t; $default_i)

		Else
			$result_i:=Fnd_Pref_GetLongInt($name_t)

	End case

Function getReal($name_t : Text; $default_r : Real; $scope_v : Variant)->$result_r : Real
	// As getText, for a Real.
	Case of
		: (Count parameters>=3)
			$result_r:=Fnd_Pref_GetReal($name_t; $default_r; $scope_v)

		: (Count parameters>=2)
			$result_r:=Fnd_Pref_GetReal($name_t; $default_r)

		Else
			$result_r:=Fnd_Pref_GetReal($name_t)

	End case

Function getObject($name_t : Text; $default_o : Object; $scope_v : Variant)->$result_o : Object
	// As getText, for an Object.
	Case of
		: (Count parameters>=3)
			$result_o:=Fnd_Pref_GetObject($name_t; $default_o; $scope_v)

		: (Count parameters>=2)
			$result_o:=Fnd_Pref_GetObject($name_t; $default_o)

		Else
			$result_o:=Fnd_Pref_GetObject($name_t)

	End case

Function getWindow($name_t : Text)->$result_o : Object
	/* The stored rectangle as {left; top; right; bottom}, or Null when there is
	   none. Fnd_Pref_GetWindow signals that by leaving the caller's variables
	   untouched, so the four are seeded with something no window could hold and
	   the result is Null if the seed survived. */

	var $left_i; $top_i; $right_i; $bottom_i; $noCoordinate_i : Integer

	// A local rather than a constant: it is meaningful to this one function, and
	//   a new Foundation constant costs a rebuild and two restarts to publish.
	$noCoordinate_i:=-999999

	$left_i:=$noCoordinate_i
	$top_i:=$noCoordinate_i
	$right_i:=$noCoordinate_i
	$bottom_i:=$noCoordinate_i

	Fnd_Pref_GetWindow($name_t; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)

	If ($left_i=$noCoordinate_i)
		$result_o:=Null

	Else
		$result_o:=New object("left"; $left_i; "top"; $top_i; "right"; $right_i; "bottom"; $bottom_i)

	End if

	//MARK:- writing

Function setText($name_t : Text; $value_t : Text; $scope_v : Variant)
	// Stores the value. The scope decides local or server; the default is the
	//   module's, see the method header.
	If (Count parameters>=3)
		Fnd_Pref_SetText($name_t; $value_t; $scope_v)

	Else
		Fnd_Pref_SetText($name_t; $value_t)

	End if

Function setBoolean($name_t : Text; $value_b : Boolean; $scope_v : Variant)
	// As setText, for a Boolean.
	If (Count parameters>=3)
		Fnd_Pref_SetBoolean($name_t; $value_b; $scope_v)

	Else
		Fnd_Pref_SetBoolean($name_t; $value_b)

	End if

Function setLongInt($name_t : Text; $value_i : Integer; $scope_v : Variant)
	// As setText, for an Integer.
	If (Count parameters>=3)
		Fnd_Pref_SetLongInt($name_t; $value_i; $scope_v)

	Else
		Fnd_Pref_SetLongInt($name_t; $value_i)

	End if

Function setReal($name_t : Text; $value_r : Real; $scope_v : Variant)
	// As setText, for a Real.
	If (Count parameters>=3)
		Fnd_Pref_SetReal($name_t; $value_r; $scope_v)

	Else
		Fnd_Pref_SetReal($name_t; $value_r)

	End if

Function setObject($name_t : Text; $value_o : Object; $scope_v : Variant)
	// As setText, for an Object.
	If (Count parameters>=3)
		Fnd_Pref_SetObject($name_t; $value_o; $scope_v)

	Else
		Fnd_Pref_SetObject($name_t; $value_o)

	End if

Function setWindow($name_t : Text; $rect_o : Object)
	// Pass {left; top; right; bottom}, or nothing for the frontmost window of
	//   the current process.
	If (Count parameters>=2)
		Fnd_Pref_SetWindow($name_t; Num($rect_o.left); Num($rect_o.top); Num($rect_o.right); Num($rect_o.bottom))

	Else
		Fnd_Pref_SetWindow($name_t)

	End if

	//MARK:- deleting

Function remove($name_t : Text; $scope_v : Variant)->$result_b : Boolean
	// True if there was one to delete. The scope says where to delete from.
	If (Count parameters>=2)
		$result_b:=Fnd_Pref_Remove($name_t; $scope_v)

	Else
		$result_b:=Fnd_Pref_Remove($name_t)

	End if
