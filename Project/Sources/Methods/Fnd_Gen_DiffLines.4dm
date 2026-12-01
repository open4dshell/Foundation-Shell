//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffLines ($a_c : Collection; $b_c : Collection) --> $hunks_c : Collection

// Compares two collections of text lines and returns the differences as hunks, in order. Lines
//   are compared exactly, by character codes. Each hunk is {startA; deletedA; startB; insertedB}:
//   at line startA of A (0-based), deletedA lines were removed and replaced by insertedB lines
//   starting at line startB of B (0-based). For a pure insertion deletedA is 0 and startA is the
//   A line that follows the inserted text. Identical inputs give an empty collection.

// Access: Private

// Parameters:
//   $a_c : Collection : The original lines (text)
//   $b_c : Collection : The changed lines (text)

// Returns:
//   $hunks_c : Collection : Hunk objects {startA; deletedA; startB; insertedB}

// Created by Dani Beaubien (and David Dancy)
// Adapted by Wayne Stewart (Claude) on 2026-11-23

// An implementation of Matthias Hertel's diff (Myers' O(ND) algorithm,
//   http://xmailserver.org/diff2.pdf), from github.com/dbeaubien/CodeAnalysis.

// Diff algorithm Copyright (c) 2005-2007 by Matthias Hertel, http://www.mathertel.de/,
//   under the BSD licence in Resources/Third-Party Licences.txt

// ----------------------------------------------------

#DECLARE($a_c : Collection; $b_c : Collection) -> $hunks_c : Collection

$hunks_c:=Fnd_Gen_DiffKeyed($a_c; $b_c)
