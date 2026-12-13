//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgRowAction

// What the Configurator's context button does for the selected item, Form.cur, and what a double
//   click on its row does: an item that installs is ticked, or unticked if it was ticked; a tool
//   is opened at once, in a process of its own, and then marked for the session as a record that
//   it was opened (Install never runs a tool). Does nothing without a row or when the item is
//   not available. Call it from the form's objects only.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

var $none_b : Boolean

$none_b:=False

If ((Form.cur#Null) && Bool(Form.cur.available))

	Case of
		: (Form.cur.kind="install")
			Form.cur.state:=Not(Bool(Form.cur.state))
			Form.cur.mark:=Choose(Bool(Form.cur.state); "✅"; "")

		: (Form.cur.kind="tool")
			If (Form.cur.id="hooks")
				If (Form.cur.hookCount=Null)
					Form.cur.hookCount:=Fnd_Gen_HookStates.query("offer # :1"; "replace").length
				End if
				$none_b:=(Num(Form.cur.hookCount)=0)
			End if
			
			If ($none_b)
				ALERT("No hook method needs review now.")

			Else
				EXECUTE METHOD(String(Form.cur.launch))  // A project method that opens the tool in a process of its own
				Form.cur.state:=True
				Form.cur.mark:="✅"
				Form.cur.recount:=(Form.cur.id="hooks")  // The review may change the count; counted again on return
			End if
	End case

	Fnd_Gen_CfgFormUpdate
End if
