// Form method - Fnd_Out_Search
// The list's search box, shown in the host's Fnd_Out form as a subform. It holds
//   a Mac set of objects (_mac) and a Windows set (_win); On Load hides the
//   other platform's. Keystrokes restart a short timer (Fnd_Out_SearchInput);
//   when it fires the search runs in the list's own form through CALL FORM,
//   because Form here is the subform's, not the list's.

var $suffix_t; $hint_t; $tooltip_t : Text

Case of 
	: (Form event code=On Load)
		$suffix_t:=Choose(Is macOS; "mac"; "win")
		Fnd.out.searchText:=""  // Not Form: a container with no data source gives the subform no Form object
		OBJECT SET VISIBLE(*; Choose(Is macOS; "@_win"; "@_mac"); False)
		
		$hint_t:=String(Fnd.out.searchHint)
		If ($hint_t="")
			$hint_t:=Fnd_Out_SearchHelp(20)  // About what the box shows at its usual width
		End if 
		$tooltip_t:=String(Fnd.out.searchTooltip)
		If ($tooltip_t="")
			$tooltip_t:=Fnd_Out_SearchHelp
		End if 
		OBJECT SET PLACEHOLDER(*; "input_"+$suffix_t; $hint_t)
		OBJECT SET HELP TIP(*; "input_"+$suffix_t; $tooltip_t)
		OBJECT SET HELP TIP(*; "icon_"+$suffix_t; $tooltip_t)
		
	: (Form event code=On Timer)
		SET TIMER(0)
		CALL FORM(Current form window; "Fnd_Out_SearchRun"; Fnd.out.searchText)
End case 
