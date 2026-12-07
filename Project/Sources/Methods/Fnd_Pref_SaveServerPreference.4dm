//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_SaveServerPreference (owner; pref name; type; value; scope)

// Saves a single preference value in the database.
// A scope of Fnd_Pref_Local deletes the row instead, which is how a preference
//   that is no longer a server or shared one is cleaned up.

// Access: Private

// Parameters:
//   $itemOwner_t : Text : The item's owner name
//   $itemName_t : Text : The name of the preference item
//   $itemType_i : Longint : The variable type
//   $itemValue_t : Text : The value to save as text
//   $itemScope_i : Longint : The scope

// Returns: Nothing

// Created by Dave Batton on Feb 6, 2006
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($itemOwner_t : Text; $itemName_t : Text; $itemType_i : Integer; $itemValue_t : Text; $itemScope_i : Integer)

var $processName_t : Text
var $selection_es : cs.Fnd_PrefSelection
var $entity_e : cs.Fnd_PrefEntity
var $status_o; $idAttribute_o : Object
var $tableNumber_i : Integer
var $table_ptr; $idField_ptr; $ownerField_ptr; $nameField_ptr; $typeField_ptr; $valueField_ptr : Pointer


// We need to be careful not to access the data file if this is a local process.
$processName_t:=Current process name

If (($processName_t#"$@") && (ds["Fnd_Pref"]#Null))
	
	// The type used to be part of this query, so storing a name as text and
	//   then as a long integer left the text row behind and the name had two.
	//   Which one was read back depended on record order.
	$selection_es:=ds.Fnd_Pref.query("Owner = :1 & Name = :2"; $itemOwner_t; $itemName_t)
	
	If ($itemScope_i#Fnd_Pref_Local)
		
		If ($selection_es.length>0)
			
			// An existing row already has its ID, so ORDA is enough.
			$entity_e:=$selection_es.first()
			$entity_e.Type:=$itemType_i
			$entity_e.Value:=$itemValue_t
			
			$status_o:=$entity_e.save()
			
			If (Not($status_o.success))
				Fnd_Log_AddEntry("Fnd_Pref_SaveServerPreference"; "save failed for "+$itemOwner_t+" / "+$itemName_t)
			End if 
			
		Else 
			
			// A new row goes through the classic commands, because the ID has
			//   to be set here and Sequence number needs a current record to
			//   do it. [Fnd_Pref] belongs to the host, and every host measured
			//   (FPS, 4vet, and anything Fnd_Pref_CreateTable builds) declares
			//   ID mandatory with no Autoincrement; only Foundation's own
			//   catalog autoincrements, which is what let the ORDA new() pass
			//   its tests and fail in every host. Called from ORDA, with no
			//   current record, Sequence number reserves a number without
			//   consuming it, so every caller gets the same one and the unique
			//   key rejects the second (measured 2026-09-09). CREATE RECORD
			//   gives it the record, server-side and atomic.
			// The pointers come from ds, which resolves to the host's datastore
			//   at runtime. A component cannot name a host table literally.
			$tableNumber_i:=ds.Fnd_Pref.getInfo().tableNumber
			$table_ptr:=Table($tableNumber_i)
			$idField_ptr:=Field($tableNumber_i; ds.Fnd_Pref.ID.fieldNumber)
			$ownerField_ptr:=Field($tableNumber_i; ds.Fnd_Pref.Owner.fieldNumber)
			$nameField_ptr:=Field($tableNumber_i; ds.Fnd_Pref.Name.fieldNumber)
			$typeField_ptr:=Field($tableNumber_i; ds.Fnd_Pref.Type.fieldNumber)
			$valueField_ptr:=Field($tableNumber_i; ds.Fnd_Pref.Value.fieldNumber)
			
			READ WRITE($table_ptr->)
			CREATE RECORD($table_ptr->)
			
			$idAttribute_o:=ds.Fnd_Pref.ID
			
			If (Not($idAttribute_o.autoFilled))  // the host may fill it itself: Autoincrement, or Auto UUID
				
				Case of 
					: ($idAttribute_o.type="string")  // ID converted to UUID since the 2004 / v11 layout
						$idField_ptr->:=Generate UUID
						
					Else 
						$idField_ptr->:=Sequence number($table_ptr->)
						
				End case 
				
			End if 
			
			$ownerField_ptr->:=$itemOwner_t
			$nameField_ptr->:=$itemName_t
			$typeField_ptr->:=$itemType_i
			$valueField_ptr->:=$itemValue_t
			
			SAVE RECORD($table_ptr->)
			UNLOAD RECORD($table_ptr->)
			
		End if 
		
	Else 
		// It's no longer a server or shared pref. There may be nothing to drop.
		If ($selection_es.length>0)
			$selection_es.drop()
		End if 
	End if 
	
End if 
