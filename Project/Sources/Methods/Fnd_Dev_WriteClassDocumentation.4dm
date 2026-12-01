//%attributes = {"shared":true,"folder":"Fnd_Dev","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dev_WriteClassDocumentation

// Writes Documentation/Classes/<class>.md in your database for every class in
//   your project, so a class has a page in the Explorer's preview area the way
//   a method does.

// The page is built from what is already in the class file: the block comment
//   at the top becomes the description; each Function line becomes a heading
//   and a prototype; the comment lines immediately under a Function line become
//   that function's description. Functions whose names begin with an underscore
//   are left out. A class with no live code has no page, and any page it had is
//   removed.

// Takes no parameters and shows no alert, so it is safe to drive headlessly.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-25
// ----------------------------------------------------

Fnd_FCS_WriteClassDocumentation
