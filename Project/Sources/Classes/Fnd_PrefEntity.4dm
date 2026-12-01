/*  Fnd_PrefEntity
 Created by: Wayne Stewart, Created: 2026-04-28
 ------------------
 Entity extension for the [Fnd_Pref] dataclass.

 Adds typed value access on top of the (Type, Value) column pair.
 Value is stored as text; Type records the original 4D type so it can
 be decoded on read. Supported types: Is text, Is longint, Is real,
 Is boolean, Is object.
*/

Class extends Entity

//mark:  --- typed value access

Function typedValue() : Variant
	
	var $type_i : Integer
	var $valueText_t : Text
	var $result_v : Variant
	
	$type_i:=This.Type
	$valueText_t:=This.Value
	
	Case of 
		: ($type_i=Is text)
			$result_v:=$valueText_t
		: ($type_i=Is longint)
			$result_v:=Num($valueText_t)
		: ($type_i=Is real)
			$result_v:=Num($valueText_t)
		: ($type_i=Is boolean)
			$result_v:=($valueText_t="true")
		: ($type_i=Is object)
			$result_v:=JSON Parse($valueText_t)
		Else 
			//  Unsupported stored type — return raw text rather than error.
			$result_v:=$valueText_t
	End case 
	
	return $result_v
	
	
Function setTypedValue($value : Variant)
/* Encodes $value into (Type, Value) on this entity. Caller saves.
   Numerics stored as plain text. Booleans stored as "true" / "false".
   Objects stored as pretty-printed JSON. */
	
	var $type_i : Integer
	var $encoded_t : Text
	var $jsonObj_o : Object
	var $boolValue_b : Boolean
	var $valid_b : Boolean
	
	$type_i:=Value type($value)
	$valid_b:=True
	
	Case of 
		: ($type_i=Is text)
			$encoded_t:=$value
		: ($type_i=Is longint)
			$encoded_t:=String($value)
		: ($type_i=Is real)
			$encoded_t:=String($value)
		: ($type_i=Is boolean)
			$boolValue_b:=$value
			If ($boolValue_b)
				$encoded_t:="true"
			Else 
				$encoded_t:="false"
			End if 
		: ($type_i=Is object)
			$jsonObj_o:=$value
			$encoded_t:=JSON Stringify($jsonObj_o; *)
		Else 
			//  2026-04-30 : ASSERT gated to dev-only; production logs + bails.
			$valid_b:=False
			If (Not(Is compiled mode))
				ASSERT(False; "Fnd_PrefEntity.setTypedValue: unsupported type "+String($type_i))
			End if 
			Fnd_Log_AddEntry("Fnd_PrefEntity.setTypedValue"; "unsupported type "+String($type_i))
	End case 
	
	If ($valid_b)
		This.Type:=$type_i
		This.Value:=$encoded_t
	End if 
	