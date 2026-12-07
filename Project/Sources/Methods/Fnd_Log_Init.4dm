//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_Init

// Initializes both the process and interprocess variables used by
//   the logging routines.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on May 25, 2004
// Mod by Wayne Stewart, (2021-04-05) - Discarded the platform stuff
// Mod by Wayne Stewart, (2021-04-15) - Implement new log system
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-07 - Safe when preemptive processes arrive together; read the database name before locking Storage.Fnd
// ----------------------------------------------------

var $databaseName_t : Text

Fnd_Init

// Shared defaults for this application instance; client and server have their own.
// The * requests the host's Logs folder rather than the component's folder.

If (Storage.Fnd.Log=Null)
	// Before the lock: the first call in a session may start Fnd_Gen_Load in another
	//   process and wait for it, and that process needs Storage.Fnd.
	$databaseName_t:=Fnd_Gen_GetDatabaseInfo("DatabaseName")
	
	Use (Storage.Fnd)
		
		If (Storage.Fnd.Log=Null)  // Re-tested inside each lock here, as in Fnd_Init
			Storage.Fnd.Log:=New shared object(\
				"tab"; Char(Tab); \
				"return"; Char(Carriage return)+Char(Line feed); \
				"logsFolder"; Get 4D folder(Logs folder; *); \
				"maxLogSize"; 0; \
				"extension"; ".txt"; \
				"defaultLog"; $databaseName_t+" log.txt")
		End if 
	End use 
End if 

// Also supports a source reload during an existing application run.
If (Storage.Fnd.Log.extension=Null)
	Use (Storage.Fnd.Log)
		Storage.Fnd.Log.extension:=".txt"
	End use 
End if 

// Named logs, which Fnd_Log_DeclareLog files here. Held separately from
//   Storage.Fnd.Log so that adding one does not disturb the settings.
If (Storage.Fnd.Logs=Null)
	Use (Storage.Fnd)
		If (Storage.Fnd.Logs=Null)
			Storage.Fnd.Logs:=New shared object
		End if 
	End use 
End if 

// Each calling process keeps its own enable flag and selected output target.
// Repeated calls preserve that selection; Storage holds the shared defaults.
If (Fnd.Log=Null)
	
	Fnd.Log:=New object
	Fnd.Log.Enabled:=False
	Fnd.Log.file:=Storage.Fnd.Log.defaultLog
	Fnd.Log.folder:=Storage.Fnd.Log.logsFolder
	Fnd.Log.paths:=New collection  // The log files this process holds open, and their document references (Time values come back as numbers: assign one to a Time variable before use), in step.
	Fnd.Log.docRefs:=New collection
	
End if 

// These separate guards also fill missing fields after an interpreted source reload,
// without replacing existing configuration, selections or pending buffers.
// config holds application defaults for new logs. Named logs retain their settings.
If (Storage.Fnd.Log.config=Null)
	Use (Storage.Fnd.Log)
		If (Storage.Fnd.Log.config=Null)
			Storage.Fnd.Log.overrideLevel:=-1  // No application severity override.
			// owners maps a physical-path digest to its writer name, so aliases share a writer.
			Storage.Fnd.Log.owners:=New shared object
			// workers maps writer names to active flags; the timer visits active writers.
			Storage.Fnd.Log.workers:=New shared object
			// WorkerFor starts the timer lazily. QueueEntry/Timer consult stopping before work.
			Storage.Fnd.Log.timerActive:=False
			Storage.Fnd.Log.stopping:=False
			// Last, because it is what the test above looks for
			Storage.Fnd.Log.config:=OB Copy(Fnd_Log_Settings(Null); ck shared; Storage.Fnd.Log)
		End if 
	End use 
End if 
If (Fnd.Log.logLabel=Null)
	Fnd.Log.logLabel:=""
	Fnd.Log.overrideLevel:=-2  // Inherit the application severity override.
	Fnd.Log.dedicated:=False  // Use the common writer unless the selected log requests its own.
End if 
If (Fnd.Log.buffers=Null)
	// Pending batches belong to the writer process, not to shared Storage.
	Fnd.Log.buffers:=New object
End if 

// tickPending[workerName] means a timed flush check is queued or still running.
// Fnd_Log_Timer sets it before CALL WORKER; Fnd_Log_FlushBuffers clears it when
// the check finishes. A slow/stalled writer therefore gets at most one pending
// timer check, rather than another queued request every half second.
// This is queue throttling, not confirmation that entries were written.
If (Storage.Fnd.Log.tickPending=Null)
	Use (Storage.Fnd.Log)
		If (Storage.Fnd.Log.tickPending=Null)
			// Each timer start gets a new token; an old timer exits when its token differs.
			Storage.Fnd.Log.timerToken:=""
			Storage.Fnd.Log.tickPending:=New shared object
		End if 
	End use 
End if 

