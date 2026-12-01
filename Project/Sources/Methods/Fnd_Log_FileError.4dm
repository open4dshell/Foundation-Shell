//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_FileError
//
// Report file errors without re-entering logging.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

Fnd.Log.fileError:=True
LOG EVENT(Into system standard outputs; "Foundation logging file write failed: "+String(Error))
