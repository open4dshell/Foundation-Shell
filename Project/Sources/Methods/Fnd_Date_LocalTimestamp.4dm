//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_LocalTimestamp --> Text

// Returns the current local date and time as an ISO 8601 style stamp with
//   milliseconds: YYYY-MM-DDThh:mm:ss.mmm

// 4D's Timestamp command returns the same instant in UTC, with a trailing Z.
//   This returns local wall-clock time instead, which is what a developer
//   reading a log or a result file expects to see.

// Note there is deliberately no offset suffix, so the result is not a complete
//   ISO 8601 instant. Stamps produced by this method are comparable with each
//   other, not with a UTC stamp. Do not mix the two in one payload.

// Access: Shared

// Parameters: None

// Returns:
//   $localTimestamp_t : Text : Local timestamp, YYYY-MM-DDThh:mm:ss.mmm

// Created by Wayne Stewart on 2026-08-07
// Based on code by Arnaud de Montard, shared on
//   https://discuss.4d.com/t/local-timestamp-including-milliseconds/24156/4
// ----------------------------------------------------

#DECLARE()->$localTimestamp_t : Text

var $UTCtimestamp_t : Text
var $local_d : Date
var $local_h : Time

$UTCtimestamp_t:=Timestamp  // YYYY-MM-DDThh:mm:ss.mmmZ, always 24 characters

// Date and Time both convert the UTC stamp to the machine's local time.
$local_d:=Date($UTCtimestamp_t)
$local_h:=Time($UTCtimestamp_t)

// String() stops at whole seconds, so carry the milliseconds across from the
//   original stamp: characters 20 to 23 are ".mmm", dropping the trailing Z.
$localTimestamp_t:=String($local_d; ISO date; $local_h)+Substring($UTCtimestamp_t; 20; 4)
