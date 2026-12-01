//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_TestAssert ($ok_b : Boolean; $message_t : Text)
//
// Record logging test assertions without changing the file or buffers under test.
//
// Access: Private
//
// Parameters:
//   $ok_b : Boolean : The condition being asserted
//   $message_t : Text : What was expected, and what was found
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($ok_b : Boolean; $message_t : Text)
Use (Storage.test)
    If ($ok_b)
        Storage.test.passed:=Storage.test.passed+1
    Else
        Storage.test.failed:=Storage.test.failed+1
        Storage.test.assertions.push(New shared object("ok"; False; "message"; $message_t))
    End if
End use
