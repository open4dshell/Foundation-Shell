//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_LoadLegacyPrefs

// Reads the Apple property list that versions before the JSON file wrote, and
// puts what it holds into the preference arrays. Called by
// Fnd_Pref_LoadLocalPrefs when there is no JSON file yet, so an existing
// installation converts itself the first time it runs.

// Nothing writes this file any more. It is left on disk rather than deleted, so
// a downgrade still finds it; the next save writes JSON and the JSON is read
// from then on.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-14
//     The body was the DOM half of Fnd_Pref_LoadLocalPrefs, unchanged.
// Wayne Stewart (Claude), 2026-12-08 - A damaged file no longer hangs the load
// ----------------------------------------------------

var $element_t; $path_t; $oldErrorHandler_t; $content_t : Text
C_LONGINT(Error; $oldErrorValue_i)
var $xml_blob : Blob
var $xmlStart_i; $jsonStart_i : Integer

$path_t:=Fnd_Pref_LegacyPath

If (Test path name($path_t)=Is a document)
	DOCUMENT TO BLOB($path_t; $xml_blob)

	If (OK=1)

		// A property list is XML, so its first tag character is "<". Sniffed
		//   before the DOM commands see it, because a save from a half-reloaded
		//   project once left a JSON stub at this path, and DOM-parsing that
		//   took down startup inside Fnd_Pref_Init's semaphore hold.
		$content_t:=BLOB to text($xml_blob; UTF8 text without length)
		$xmlStart_i:=Position("<"; $content_t)
		$jsonStart_i:=Position("{"; $content_t)

		If (($xmlStart_i>0) && (($jsonStart_i=0) || ($xmlStart_i<$jsonStart_i)))

			// Install a do-nothing error handler so 4D doesn't display its
			//   error message if there's a problem parsing the XML.
			$oldErrorValue_i:=Error  // DB050130
			$oldErrorHandler_t:=Method called on error
			ON ERR CALL("Fnd_Pref_ErrorHandler")

			Fnd.Pref.XMLElement_t:=""  // Nothing to ask about if the parse fails.
			$element_t:=DOM Parse XML variable($xml_blob)
			
			If ((OK=1) & (Error=0))
				Fnd.Pref.XMLElement_t:=$element_t  // Set this for the Fnd_Pref_ErrorHandler method.
				Fnd_Pref_XmlParse($element_t; New object("lastKey"; ""; "windowPrefName"; ""; "left"; -999; "top"; -999; "right"; -999; "bottom"; -999))
				Fnd.Pref.XMLElement_t:=""
				DOM CLOSE XML($element_t)
			End if 

			// Restore the previous error value and error handler.
			ON ERR CALL($oldErrorHandler_t)
			Error:=$oldErrorValue_i  // DB050130

		Else
			// Named rather than Current method name, which does not survive
			//   being run as a component.
			Fnd_Log_AddEntry("Fnd_Pref_LoadLegacyPrefs"; "the legacy preferences file is not a property list; ignored"; $path_t)
		End if

	End if
End if
