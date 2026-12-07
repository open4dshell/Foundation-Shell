//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_LoadLocalPrefs

// Loads the preferences stored in the local external preference file into the preference arrays.
// Called from Fnd_Pref_LoadPrefs, which handles the semaphore.

// Reads the JSON file written by Fnd_Pref_SaveLocalPrefs. When there is none,
// reads the property list earlier versions wrote and repairs the doubled
// characters it holds, so an installation converts itself the first time it
// runs and nobody migrates anything by hand. The legacy file is left where it
// is; the next save writes JSON alongside it and the JSON wins from then on.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Feb 6, 2006
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Gen_Trace()


var $path_t; $name_t; $value_t; $currentOnErrMethod_t; $key_t : Text
var $contents_o; $entry_o; $seen_o; $seenEntry_o : Object
var $type_i : Integer
var $replace_b : Boolean

// Don't call Fnd_Pref_Init here.  This method gets called by it.
// But make sure it has been called.
If (Bool(Storage.Fnd.Pref.Initialized))
	
	// The semaphore belongs to the caller, as the header has always said and as
	//   Fnd_Pref_LoadServerPrefs alongside has always done.
	$path_t:=Fnd_Pref_Path
	
	If (Test path name($path_t)=Is a document)
		
		// The old reader wrapped its parse in an error handler so a damaged
		//   preferences file could not put 4D's own error dialog in front of a
		//   user at startup. JSON Parse raises the same way, so it gets the same
		//   protection; a file that will not parse leaves $contents_o Null and
		//   the preferences simply start out empty.
		//   Try...Catch...End try would read better here, but it arrived in
		//   20 R5 and this component still builds on 20.x LTS, so the handler is
		//   installed the old way and restored on the next line.
		$contents_o:=Null
		$currentOnErrMethod_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")
		$contents_o:=JSON Parse(Document to text($path_t; "UTF-8"))
		ON ERR CALL($currentOnErrMethod_t)
		
		If ($contents_o=Null)
			// Named rather than Current method name, which Fnd_Gen_BugAlert's
			//   header warns does not survive being run as a component.
			Fnd_Log_AddEntry("Fnd_Pref_LoadLocalPrefs"; "the preferences file could not be parsed"; $path_t)
			
		End if 
		
		If (($contents_o#Null) && ($contents_o.preferences#Null))
			
			// What this pass has seen, keyed on the lower-cased name. The shared
			//   object is not asked, because a server preference of the same name
			//   is meant to be overridden by a local one.
			$seen_o:=New object
			
			For each ($name_t; $contents_o.preferences)
				
				$entry_o:=$contents_o.preferences[$name_t]
				$type_i:=Num($entry_o.type)
				$key_t:=Lowercase($name_t)
				$replace_b:=True
				
				// Back into the text the arrays hold. Fnd_Pref_SaveLocalPrefs
				//   is the other half of this.
				Case of 
					: ($type_i=Is boolean)
						$value_t:=(Bool($entry_o.value)) ? "true" : "false"
						
					: ($type_i=Is object)
						// A null or missing value is what JSON Stringify refuses
						//   ("expecting an expression"); treat it as an empty object.
						If ($entry_o.value=Null)
							$value_t:="{}"
						Else 
							$value_t:=JSON Stringify($entry_o.value; *)
						End if 
						
					: (($type_i=Is longint) | ($type_i=Is real))
						$value_t:=String($entry_o.value)
						
					Else   // Is text, and a window's -1
						$value_t:=String($entry_o.value)
				End case 
				
				// A file that picked up two spellings of one name holds one
				//   preference: a non-empty value beats an empty one, otherwise
				//   the first in the file stays. Judged on the text form, since
				//   the value in the file can be an object or a number.
				If ($seen_o[$key_t]#Null)
					$seenEntry_o:=$seen_o[$key_t]
					$replace_b:=((Length($seenEntry_o.value)=0) && (Length($value_t)>0))
					Fnd_Log_AddEntry("Fnd_Pref_LoadLocalPrefs"; "two spellings of one preference name; kept "+(($replace_b) ? $name_t : String($seenEntry_o.name)); $path_t)
				End if 
				
				If ($replace_b)
					$seen_o[$key_t]:=New object("name"; $name_t; "value"; $value_t)
					Fnd_Pref_SetValue($name_t; $type_i; $value_t; Fnd_Pref_Local)
				End if 
				
			End for each 
			
		End if 
		
	Else 
		Fnd_Pref_LoadLegacyPrefs
	End if 
	
Else 
	Fnd_Gen_BugAlert(Current method name; "This method should not be called directly.")
End if 
