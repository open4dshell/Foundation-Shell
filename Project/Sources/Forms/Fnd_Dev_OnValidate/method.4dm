// ----------------------------------------------------
// Form Method: Fnd_Dev_OnValidate

// On Load and On Resize only; the buttons have their own methods, and the shared machinery
//   (menu bar, close box as Cancel, close-all and quit) is Fnd_Gen_FormMethod's.
//   State is the Form object Fnd_FCS_ConvertOnValidate builds.

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

Case of
	: (Form event code=On Load)
		Fnd_FCS_OnValAction("load")

	: (Form event code=On Resize)
		Fnd_FCS_OnValAction("resize")
End case

Fnd_Gen_FormMethod
