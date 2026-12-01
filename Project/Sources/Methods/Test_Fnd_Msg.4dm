//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Msg

// Unit tests for Fnd_Msg: the parameter packing (formerly Fnd_Test_PackParameters,
//   FND-34) and the message queue on Storage.Fnd.Msg (FND-35). Messages are sent
//   to this process and read back, so nothing else sees them; the background
//   process the first Send starts is stopped at the end.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-09
// ----------------------------------------------------

var $result_t; $delimiter_t; $text_t : Text
var $blob_x; $received_x : Blob
var $before_i : Integer

Fnd_Msg_Init
$delimiter_t:=Storage.Fnd.Msg.paramDelimiter

//MARK:- Fnd_Msg_PackParameters: no optional parameters at all
// The loop runs from 2 to Count parameters, so with one argument it must not
//   run at all. This is where an off-by-one between the two declaration forms
//   would show, and it compiles cleanly either way.
$result_t:=Fnd_Msg_PackParameters("message")
Fnd_Test_Assert($result_t="message"; "one argument should come back unchanged but gave \""+$result_t+"\"")

//MARK:- one optional parameter
$result_t:=Fnd_Msg_PackParameters("message"; "one")
Fnd_Test_Assert($result_t=("message"+$delimiter_t+"one"); "two arguments should be joined by the delimiter but gave \""+$result_t+"\"")

//MARK:- several optional parameters
$result_t:=Fnd_Msg_PackParameters("message"; "one"; "two"; "three")
Fnd_Test_Assert($result_t=("message"+$delimiter_t+"one"+$delimiter_t+"two"+$delimiter_t+"three"); "four arguments should be joined in order but gave \""+$result_t+"\"")

//MARK:- empty strings are still parameters
$result_t:=Fnd_Msg_PackParameters(""; "")
Fnd_Test_Assert($result_t=$delimiter_t; "two empty arguments should give just the delimiter but gave \""+$result_t+"\"")

//MARK:- round trip through the reader
// Fnd_Msg_GetParameter counts segments from the message, so segment 1 is the
//   message itself and the optional parameters follow it.
$result_t:=Fnd_Msg_PackParameters("message"; "one"; "two")
Fnd_Test_Assert(Fnd_Msg_GetParameter($result_t; 1)="message"; "segment 1 should be the message")
Fnd_Test_Assert(Fnd_Msg_GetParameter($result_t; 2)="one"; "segment 2 should read back as \"one\"")
Fnd_Test_Assert(Fnd_Msg_GetParameter($result_t; 3)="two"; "segment 3 should read back as \"two\"")

//MARK:- Storage.Fnd.Msg is built
Fnd_Test_Assert(Storage.Fnd.Msg#Null; "Storage.Fnd.Msg should exist after Fnd_Msg_Init")
Fnd_Test_Assert(Storage.Fnd.Msg.messages#Null; "Storage.Fnd.Msg.messages should be a collection")
Fnd_Test_Assert(Storage.Fnd.Msg.timeOutTicks=1800; "timeOutTicks should be 1800 but is "+String(Storage.Fnd.Msg.timeOutTicks))

//MARK:- send a text message to this process and read it back
$before_i:=Storage.Fnd.Msg.messages.length
Fnd_Msg_Send(Current process; "first")
Fnd_Msg_Send(Current process; "second")
Fnd_Test_Assert(Storage.Fnd.Msg.messages.length=($before_i+2); "two sends should add two messages to the queue")
$result_t:=Fnd_Msg_Get
Fnd_Test_Assert($result_t="first"; "the first message read should be \"first\" but is \""+$result_t+"\"")
$result_t:=Fnd_Msg_Get
Fnd_Test_Assert($result_t="second"; "the second message read should be \"second\" but is \""+$result_t+"\"")
$result_t:=Fnd_Msg_Get
Fnd_Test_Assert($result_t=""; "an empty queue should read back as \"\" but gave \""+$result_t+"\"")
Fnd_Test_Assert(Storage.Fnd.Msg.messages.length=$before_i; "a read message should leave the queue")

//MARK:- a blob travels with its message
$text_t:="blob payload, with a non-ASCII character: é"
TEXT TO BLOB($text_t; $blob_x; UTF8 text without length)
Fnd_Msg_Send(Current process; "with blob"; ->$blob_x)
SET BLOB SIZE($received_x; 3)  // Something to be overwritten
$result_t:=Fnd_Msg_Get(->$received_x)
Fnd_Test_Assert($result_t="with blob"; "the message with a blob should read back its text but gave \""+$result_t+"\"")
Fnd_Test_Assert(BLOB to text($received_x; UTF8 text without length)=$text_t; "the blob should round-trip through Base64 unchanged")

//MARK:- a message without a blob empties the caller's blob
Fnd_Msg_Send(Current process; "no blob")
$result_t:=Fnd_Msg_Get(->$received_x)
Fnd_Test_Assert(BLOB size($received_x)=0; "a message without a blob should leave an empty blob but left "+String(BLOB size($received_x))+" bytes")

//MARK:- a message to a dead process is not sent
Fnd_Msg_Send(0; "nowhere")
Fnd_Test_Assert(Storage.Fnd.Msg.messages.length=$before_i; "a message to process 0 should not be queued")

//MARK:- done
Fnd_Msg_QuitBackgroundProcess  // Stops the loop the first Send started and clears the queue
Fnd_Test_Assert(Storage.Fnd.Msg.messages.length=0; "the queue should be empty after Fnd_Msg_QuitBackgroundProcess")
Fnd_Test_End
