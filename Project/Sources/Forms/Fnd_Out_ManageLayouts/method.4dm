// ----------------------------------------------------
// Form Method: Fnd_Out_ManageLayouts

// On Load setup only. Everything else lives on the objects, and the shared
//   machinery (menu bar, close box as Cancel, close-all and quit) is
//   Fnd_Gen_FormMethod's.

// State is the Form object:
//   Form.rows     the list box's rows, built by Fnd_Out_ManageGather
//   Form.changes  changed:Collection and reset:Collection of table numbers, filled in
//                 by Fnd_Out_ManageDelete and read back by Fnd_Out_ManageLayouts

// Created by Wayne Stewart (Claude) on 2026-10-16
// ----------------------------------------------------

Case of

	: (Form event code=On Load)

		OBJECT SET TITLE(*; "btn_delete"; "Delete…")
		OBJECT SET TITLE(*; "btn_done"; "Done")

		Fnd_Out_ManageRefresh

End case

Fnd_Gen_FormMethod
