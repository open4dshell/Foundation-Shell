// ----------------------------------------------------

// Object Method: [Fnd_SqNo].Fnd_SqNo_EditGroup.Fnd_SqNo_DeleteNumButton_i


// Created by Dave Batton on Mar 25, 2004

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


var $row_i : Integer

Case of
	: (Form event code=On Clicked)
		If (Form.ReusePos>0)
			$row_i:=Form.ReusePos  // 1-based, as the list box reports it.
			Form.Reuse.remove($row_i-1)
			Form.Reuse:=Form.Reuse  // The list box does not refresh when a collection is changed in place.
			If ($row_i>Form.Reuse.length)
				$row_i:=Form.Reuse.length
			End if
			If ($row_i>0)
				LISTBOX SELECT ROW(*; "Fnd_SqNo_DisableList"; $row_i; lk replace selection)
			End if
			Form.ReusePos:=$row_i
		End if
End case