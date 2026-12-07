//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_GetSharedValue (pref name; ->value{; owner}) --> Boolean

// Returns a shared preference value from the database.
// With an owner, reads that owner's namespace instead of the shared one, which
//   is how a labelled preference is read.
// The value is only written through the pointer when the stored type matches
//   the type of the variable pointed at, so a caller's default survives a
//   mismatch. The same is true when the stored type is object but the stored
//   text isn't valid JSON - the row is treated as not-found rather than
//   raising out of this method.

// Access: Private

// Parameters:
//   $itemName_t : Text : The preference name
//   $itemValue_ptr : Pointer : Where to put the value if found
//   $inItemOwner_t : Text : The owner to read, defaulting to Fnd_Pref_SharedName (optional)

// Returns:
//   $found_b : Boolean : True if found

// Created by Dave Batton on Feb 6, 2006
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($itemName_t : Text; $itemValue_ptr : Pointer; $inItemOwner_t : Text)->$found_b : Boolean

var $processName_t; $itemOwner_t; $oldErrorHandler_t : Text
var $selection_es : cs.Fnd_PrefSelection
var $entity_e : cs.Fnd_PrefEntity
var $storedType_i : Integer
var $parsedValue_o : Object


$found_b:=False

If (Count parameters>=3)
	$itemOwner_t:=$inItemOwner_t
Else 
	$itemOwner_t:=Fnd_Pref_SharedName
End if 

// We need to be careful not to access the data file if this is a local process.
$processName_t:=Current process name

If (($processName_t#"$@") && (ds["Fnd_Pref"]#Null))
	
	$selection_es:=ds.Fnd_Pref.query("Owner = :1 & Name = :2"; $itemOwner_t; $itemName_t)
	
	If ($selection_es.length>0)
		$entity_e:=$selection_es.first()
		$storedType_i:=Num($entity_e.Type)
		
		If (Type($itemValue_ptr->)=$storedType_i)  // Bad to stuff it in the variable if the types don't match.
			Case of 
				: ($storedType_i=Is text)
					$itemValue_ptr->:=$entity_e.Value
					$found_b:=True
				: (($storedType_i=Is longint) | ($storedType_i=Is real))
					$itemValue_ptr->:=Num($entity_e.Value)
					$found_b:=True
				: ($storedType_i=Is boolean)
					$itemValue_ptr->:=($entity_e.Value="true")
					$found_b:=True
				: ($storedType_i=Is object)
					// The stored text can be something JSON Parse rejects (seen in
					//   practice as the literal "undefined"). Guard the parse alone,
					//   so a bad row is treated as not-found rather than raising out
					//   of this method - the caller's default survives, same as a
					//   type mismatch above.
					$oldErrorHandler_t:=Method called on error
					ON ERR CALL("Fnd_Gen_SilentError")
					$parsedValue_o:=Null
					$parsedValue_o:=JSON Parse($entity_e.Value)
					ON ERR CALL($oldErrorHandler_t)
					If ($parsedValue_o#Null)
						$itemValue_ptr->:=$parsedValue_o
						$found_b:=True
					End if 
				Else 
					Fnd_Gen_BugAlert(Current method name; "Unexpected data type.")
			End case 
		End if 
	End if 
	
End if 
