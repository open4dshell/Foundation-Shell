//%attributes = {"shared":true,"folder":"Fnd_Dev","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dev_SchedStart

// Starts the compile-check watcher in your database. The watcher polls
//   <Resources>/schedulerRequest.json in your database's Resources folder every
//   5 seconds, runs the action it names (a compile check, a test run or a
//   relaunch), and writes the outcome to <Resources>/schedulerResult.json. Your
//   project is the one checked.

// Call it once from On Startup.

// A developer tool, driven by the developer and by AI working alongside them.

// Interpreted mode only. In compiled mode this is a no-op.

// Stop the watcher with Fnd_Dev_SchedStop.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-25
// ----------------------------------------------------

Fnd_FCS_SchedStart
