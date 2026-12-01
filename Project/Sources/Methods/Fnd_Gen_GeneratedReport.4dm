//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_GeneratedReport ({$methodName_t : Text; $note_t : Text})

// Collects what the Fnd_Gen_Required... methods changed or found wrong in
//   the host's generated methods, and reports it all at once.
// With parameters, records the method and a note about it. Without, shows
//   one alert listing everything recorded, opens each of those methods in
//   the Method editor, and clears the list. Nothing is shown when nothing
//   was recorded.

// Access: Private

// Parameters:
//   $methodName_t : Text : The host method concerned (optional)
//   $note_t : Text : What happened to it (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-10-18
// ----------------------------------------------------

#DECLARE($methodName_t : Text; $note_t : Text)

var $text_t; $oldHandler_t : Text
var $entry_o : Object

Fnd_Init

If (Fnd.generatedReport=Null)
	Fnd.generatedReport:=New collection
End if

If (Count parameters>=2)
	Fnd.generatedReport.push(New object("method"; $methodName_t; "note"; $note_t))
	
Else
	If (Fnd.generatedReport.length>0)
		$text_t:="Foundation has updated or checked these generated methods in this database, and opened them for review:"
		
		For each ($entry_o; Fnd.generatedReport)
			$text_t:=$text_t+Char(Carriage return)+Char(Carriage return)+$entry_o.method+": "+$entry_o.note
		End for each
		
		CALL WORKER(Fnd_Gen_UIWorker; "Alert2"; $text_t)  // Routine news, not a defect: a plain alert, shown without blocking this process
		
		// The Method editor is not available everywhere, so a failure to open one is not an error
		For each ($entry_o; Fnd.generatedReport)
			$oldHandler_t:=Method called on error
			ON ERR CALL("Fnd_Gen_SilentError")
			METHOD OPEN PATH($entry_o.method; *)
			ON ERR CALL($oldHandler_t)
		End for each
		
		Fnd.generatedReport:=New collection
	End if
End if
