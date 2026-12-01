//%attributes = {"invisible":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_Dataclass --> $dataclass_o : Object

// The host's [Fnd_List] dataclass, or Null when the host has no such table, or
//   when Fnd_List_CreateTable made it this session and 4D has not restarted.
//   Callers do nothing in the Null case; Fnd_List_Init has already reported it.

// Access: Private

// Parameters: None

// Returns:
//   $dataclass_o : Object : ds.Fnd_List, or Null

// Created by Wayne Stewart (Claude) (2026-11-09)
//     FND-35: replaces the four interprocess structure pointers
// ----------------------------------------------------

#DECLARE->$dataclass_o : Object

$dataclass_o:=ds["Fnd_List"]
