// ----------------------------------------------------
// Object Method: dropdown_vAlign (Vertical alignment popup)

// The layout-wide vertical alignment of the cells: Top, Center or Bottom,
//   which is the index plus 2 (Align top is 2, Align center 3, Align bottom 4).
//   A column's own choice in the Column Options panel outranks it.

// Created by Wayne Stewart (Claude) on 2026-10-18
// ----------------------------------------------------

Fnd_Out_ViewOptionsSend("apply"; New object("vAlign"; Form.vAlignChoice.index+2))
