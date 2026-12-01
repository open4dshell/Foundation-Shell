/*  Fnd_Pref
 Created by: Wayne Stewart, Created: 2026-04-28
 ------------------
 DataClass extension for [Fnd_Pref].

 Provides a typed, thread-safe getter and setter for the preferences held in
 the data file. Replaces the pointer-based v4_FndPrefGetSharedValue reader and
 the classic-record v4_FndPrefSaveServerPreference writer.

 The Owner column is the namespace. Three conventions live in it: the string
 Fnd_Pref_SharedName for preferences everyone shares, a user name for the ones
 that follow a user between machines, and any other label the caller chooses.
 getNamed and setNamed take the owner; getShared and setShared are those two
 with Fnd_Pref_SharedName filled in.

 Numeric type matching: Is longint and Is real are treated as a single
 numeric bucket so that an integer-stored value and a real default (or vice
 versa) do not silently fall back to default. The classic reader
 Fnd_Pref_GetSharedValue matches the two types exactly, so it is stricter than
 this is; that difference is deliberate and stays.
*/

Class extends DataClass

//mark:  --- shared preference accessors

exposed Function getShared($name : Text; $default : Variant) : Variant
/* The shared preference value for $name. See getNamed, which this is. */
	
	return This.getNamed(Fnd_Pref_SharedName; $name; $default)
	
	
exposed Function setShared($name : Text; $value : Variant)
/* Writes the shared preference value for $name. See setNamed, which this is. */
	
	This.setNamed(Fnd_Pref_SharedName; $name; $value)
	
	
	//mark:  --- labelled preference accessors
	
exposed Function getNamed($owner : Text; $name : Text; $default : Variant) : Variant
/* Returns the preference value for $name within the $owner namespace, decoded
   from (Type, Value).
   If the row exists and no default was supplied (Undefined), the stored value
   is returned as-is — matching the behaviour of Fnd_Pref_GetText with no
   default, which returns the stored value unconditionally when found.
   If a default IS supplied, type-matching applies: returns $default when the
   stored Type does not match the type of $default, or when no row exists. */
	
	var $es : cs.Fnd_PrefSelection
	var $e : cs.Fnd_PrefEntity
	var $defaultType_i : Integer
	var $storedType_i : Integer
	var $result_v : Variant
	
	$es:=This._row($owner; $name)
	
	If ($es.length=0)
		$result_v:=$default
	Else 
		$e:=$es.first()
		$defaultType_i:=Value type($default)
		If ($defaultType_i=Is undefined)
			// No default supplied — return stored value unconditionally
			$result_v:=$e.typedValue()
		Else 
			$storedType_i:=$e.Type
			If (This._typesMatch($storedType_i; $defaultType_i))
				$result_v:=$e.typedValue()
			Else 
				$result_v:=$default
			End if 
		End if 
	End if 
	
	return $result_v
	
	
exposed Function setNamed($owner : Text; $name : Text; $value : Variant)
/* Writes the value for $name within the $owner namespace. Find-or-create on
   (Owner, Name); Type and Value columns are encoded by
   Fnd_PrefEntity.setTypedValue. */
	
	var $es : cs.Fnd_PrefSelection
	var $e : cs.Fnd_PrefEntity
	var $status_o : Object
	
	$es:=This._row($owner; $name)
	
	If ($es.length=0)
		$e:=ds.Fnd_Pref.new()
		If ($e.ID=0)
			$e.ID:=Sequence number([Fnd_Pref])  // This may be unnecessary; the Host may create via trigger or autoincrement.
			// However, this is a "just in case" check.
		End if 
		$e.Owner:=$owner
		$e.Name:=$name
	Else 
		$e:=$es.first()
	End if 
	
	$e.setTypedValue($value)
	$status_o:=$e.save()
	
	If (Not($status_o.success))
		//  2026-04-30 : ASSERT gated to dev-only; production logs + continues.
		If (Not(Is compiled mode))
			ASSERT(False; "Fnd_Pref.setNamed: save failed for "+$owner+" / "+$name)
		End if 
		Fnd_Log_AddEntry("Fnd_Pref.setNamed"; "save failed for "+$owner+" / "+$name)
	End if 
	
	
exposed Function removeNamed($owner : Text; $name : Text) : Boolean
/* Drops the preference $name from the $owner namespace. True if there was one
   to drop. */
	
	var $es : cs.Fnd_PrefSelection
	var $status_o : Object
	
	$es:=This._row($owner; $name)
	
	If ($es.length=0)
		return False
	End if 
	
	$status_o:=$es.drop()
	
	return $status_o.length=0
	
	
exposed Function namesFor($owner : Text) : Collection
/* The preference names held in the $owner namespace, sorted. */
	
	return This.query("Owner = :1"; $owner).orderBy("Name asc").toCollection("Name").extract("Name")
	
	
exposed Function owners() : Collection
/* Every namespace present in the table, sorted. The shared name and the user
   names are in here alongside the labels; the table does not distinguish
   them. */
	
	return This.all().toCollection("Owner").extract("Owner").distinct()
	
	
	//mark:  --- helpers
	
Function _row($owner : Text; $name : Text) : cs.Fnd_PrefSelection
/* The single row for a namespace and a name, or an empty selection.
	
   Both accessors go through this, so the one query cannot drift from the
   other. In this project's copy it had: getShared and setShared each queried
   Owner against Fnd_Pref_Shared, the scope constant 2, where the write side
   uses Fnd_Pref_SharedName. Measured here, getShared could not read what
   setShared had written.
	
   That was this copy alone. This class is a DataClass extension for the host's
   [Fnd_Pref] table, so every host carries its own; the ones in 4vet, 4dtoday
   and TFT are identical to each other and have always had Fnd_Pref_SharedName
   in both places. This file is the template they were copied from and it had
   fallen behind them. Checked 2026-08-14. */
	
	return This.query("Owner = :1 & Name = :2"; $owner; $name)
	
	
Function _typesMatch($storedType_i : Integer; $defaultType_i : Integer) : Boolean
/* True if the stored type is compatible with the caller's default type.
   Is longint and Is real are interchangeable. */
	
	var $isStoredNumeric_b : Boolean
	var $isDefaultNumeric_b : Boolean
	var $matches_b : Boolean
	
	$isStoredNumeric_b:=($storedType_i=Is longint) | ($storedType_i=Is real)
	$isDefaultNumeric_b:=($defaultType_i=Is longint) | ($defaultType_i=Is real)
	
	If ($isStoredNumeric_b & $isDefaultNumeric_b)
		$matches_b:=True
	Else 
		$matches_b:=($storedType_i=$defaultType_i)
	End if 
	
	return $matches_b
	