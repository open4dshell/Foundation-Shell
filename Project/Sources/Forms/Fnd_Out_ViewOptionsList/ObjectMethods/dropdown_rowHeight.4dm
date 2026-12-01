// ----------------------------------------------------
// Object Method: dropdown_rowHeight (Row height popup, in lines)

// Picking a number of lines also clears any pixel height (input_rowPixels),
//   since a pixel height above zero outranks lines.

// Created by Wayne Stewart (Claude) on 2026-09-15
//     FND-72 Phase B2
// ----------------------------------------------------

Fnd_Out_ViewOptionsSend("apply"; New object("rowHeight"; Form.rowHeightChoice.index+1; "rowPixels"; 0))
