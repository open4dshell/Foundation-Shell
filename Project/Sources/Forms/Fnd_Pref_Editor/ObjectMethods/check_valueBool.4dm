// ----------------------------------------------------
// Object Method: Fnd_Pref_Editor.check_valueBool

// The Boolean editor: a checkbox cannot hold an invalid value, which is the
//   point of giving Booleans their own page.

// Subscribed to both On Clicked and On Data Change, and neither is tested:
//   applying the same checkbox state twice writes the same row value twice.
//   On Data Change alone was not putting the click through to the row.

// Created by Wayne Stewart (Claude) on 2026-08-16
// ----------------------------------------------------

Fnd_Pref_EditorApply
