// ----------------------------------------------------
// Object Method: lb_rowRules (Row Styles list)

// On Selection Change and On Double Click. Row Styles section of the
//   advanced panel - see Fnd_Out_RowRulePanel.

// Created by Wayne Stewart (Claude) on 2026-10-16
// ----------------------------------------------------

Fnd_Out_RowRulePanel("click")  // The double-clicked row is taken first, so it is the one edited

If (Form event code=On Double Clicked)
	Fnd_Out_RowRulePanel("edit")
End if
