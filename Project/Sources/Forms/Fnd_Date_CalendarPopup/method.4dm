// ----------------------------------------------------
// Form Method: Fnd_Date_CalendarPopup

// Created by Tom Dillon's Date Entry component.
// Modified by Dave Batton on Mar 27, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $dow_i : Integer

Case of 
		
	: (Form event code=On Load)
		
		// The starting date is handed in by Fnd_Date_Calendar rather than read
		//   back through an interprocess pointer to the caller's field.
		If (Form.date=Null)
			Form.date:=Current date
		End if 
		
		Fnd_Date_CalendarSetDate("date"; "var")
		
		If (Is Windows)
			OBJECT SET RGB COLORS(*; "Fnd_Date_CalendarDOW@"; 0x00FFFFFF; Background color)
			OBJECT SET VISIBLE(*; "@Mac"; False)
			
		Else 
			OBJECT SET VISIBLE(*; "@Win"; False)
			
		End if 
		
		// Dark mode: the form's colours are fixed in its JSON, so they are replaced here.
		//   Fnd_Date_CalendarSetDate sets the day cells' colours (text #F2F2F7) on every redraw.
		If (FORM Get color scheme="dark")
			OBJECT SET RGB COLORS(*; "Background"; ""; "#1E1E1E")
			OBJECT SET RGB COLORS(*; "Fnd_Date_BackgroundColor@"; ""; "#3A3A3C")
			OBJECT SET RGB COLORS(*; "Fnd_Date_MonthYear_t"; "#F2F2F7")
			OBJECT SET RGB COLORS(*; "Line@"; "#48484A")
			OBJECT SET RGB COLORS(*; "Fnd_Date_CalendarHighlightMac"; ""; "#0A4A8F")
			
			If (Not(Is Windows))
				OBJECT SET RGB COLORS(*; "Fnd_Date_CalendarDOW@"; "#F2F2F7")
			End if 
			
		End if 
		
		// Day one of the week is Sunday, whose short name is the seventh entry.
		Form.dow1:=Substring(Fnd_Gen_GetString("Fnd_Date"; "ShortDOW07"); 1; 1)
		
		For ($dow_i; Monday; Saturday)
			Form["dow"+String($dow_i)]:=Substring(Fnd_Gen_GetString("Fnd_Date"; "ShortDOW0"+String($dow_i-1)); 1; 1)
		End for 
		
	: (Form event code=On Timer)
		ACCEPT
		
	: (Form event code=On Close Box)
		CANCEL
		
	: (Form event code=On Outside Call)
		CANCEL
		
End case 
