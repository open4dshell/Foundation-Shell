// ----------------------------------------------------

// Object Method: btn_copy


// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------


// Does not call Fnd_Pswd_GeneratorRefresh — copying must not regenerate the
//   password that is about to go on the clipboard.
SET TEXT TO PASTEBOARD(String(Form.password))
