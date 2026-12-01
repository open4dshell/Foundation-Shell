// ----------------------------------------------------
// Object Method: dropdown_font (Font popup)

// A chosen font applies at once. "Default", the first entry, sends "", which
//   the list window takes as its standard font.

// Created by Wayne Stewart (Claude) on 2026-11-06
//     FND-82
// ----------------------------------------------------

Fnd_Out_ViewOptionsSend("apply"; New object("fontName"; Choose(Form.fontChoice.index>0; Form.fontChoice.values[Form.fontChoice.index]; "")))
