// ----------------------------------------------------
// Object Method: input_rowPixels (Row height in pixels)

// A row height in pixels - 128 for picture thumbnails, say. Above zero it
//   outranks the lines popup beside it; zero or blank hands control back to
//   the popup. Held to 0-512.

// Created by Wayne Stewart (Claude) on 2026-09-18
// ----------------------------------------------------

Case of
	: (Form.rowPixels<0)
		Form.rowPixels:=0
	: (Form.rowPixels>512)
		Form.rowPixels:=512
End case

Fnd_Out_ViewOptionsSend("apply"; New object("rowPixels"; Form.rowPixels))
