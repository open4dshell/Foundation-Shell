// ----------------------------------------------------
// Object Method: dropdown_spareWidth (Spare width popup)

// Where the width left over in the window goes: the index is 0 for Leave empty
//   ("none"), 1 for Last column ("last") and 2 for Widest text column ("text").

// Created by Wayne Stewart on 2026-12-10
// ----------------------------------------------------

var $values_c : Collection

$values_c:=New collection("none"; "last"; "text")
Fnd_Out_ViewOptionsSend("apply"; New object("spareWidth"; $values_c[Form.spareWidthChoice.index]))
