//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_CalendarSetDate (function; operator)

// Sets the date as per the string parameters function and operator, and redraws
// the calendar grid to match. Reads and writes the running form's Form object,
// so it is of no use outside Fnd_Date_CalendarPopup.

// Functions:
//   "date"
//     "var" - Sets the date to the date already on Form.date
//     "today" - Sets the date to today
//     Date String - Sets the date to the date passed as a string
//   "calendar"
//     Pass the day number as a string to set the date
//   "year", "month" & "day"
//     Pass "+n" or "-n" to add or subtract n number of years, months or days

// Access: Shared

// Parameters: 
//   $function_t : Text : The function to perform
//   $operator_t : Text : Additional information

// Returns: Nothing

// Created by Tom Dillon
// Modifed by Dave Batton on Mar 27, 2005
// Modified by Dave Batton on Apr 13, 2005
//   The date modified by the keyboard commands is now based on the displayed date, not the current date.
//   Now supports 'n' for the middle of the moNth.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($function_t : Text; $operator_t : Text)

var $highlightObjectName_t; $cellName_t : Text
var $setDateTo_d; $firstOfTheMonth_d; $endOfTheMonth_d : Date
var $day_i; $month_i; $year_i; $daysInMonth_i; $firstWeekDay_i; $cell_i : Integer
var $left_i; $top_i; $right_i; $bottom_i : Integer


$setDateTo_d:=!00-00-00!

Case of 
	: ($function_t="date")  // Set to a specific date
		Case of 
			: ($operator_t="var")
				$setDateTo_d:=Form.date
			: ($operator_t="today")
				$setDateTo_d:=Current date
			: ($operator_t="m")
				$setDateTo_d:=Fnd_Date_YearMonthDayToDate(Year of(Form.date); Month of(Form.date); 1)
			: ($operator_t="n")
				$setDateTo_d:=Fnd_Date_YearMonthDayToDate(Year of(Form.date); Month of(Form.date); 15)
			: ($operator_t="h")
				$setDateTo_d:=Fnd_Date_EndOfMonth(Form.date)
			: ($operator_t="y")
				$setDateTo_d:=Fnd_Date_YearMonthDayToDate(Year of(Form.date); January; 1)
			: ($operator_t="r")
				$setDateTo_d:=Fnd_Date_YearMonthDayToDate(Year of(Form.date); December; 31)
			: (Date($operator_t)#!00-00-00!)
				$setDateTo_d:=Date($operator_t)
		End case 
		
	: ($function_t="day")  // Add or subtract days
		$setDateTo_d:=Add to date(Form.date; 0; 0; Num($operator_t))
		
	: ($function_t="month")  // Add or subtract months
		$setDateTo_d:=Add to date(Form.date; 0; Num($operator_t); 0)
		
	: ($function_t="year")  // Add or subtract years
		$setDateTo_d:=Add to date(Form.date; Num($operator_t); 0; 0)
		
	: ($function_t="calendar")
		If (Num($operator_t)#0)
			$day_i:=Num($operator_t)
			$month_i:=Month of(Form.date)
			$year_i:=Year of(Form.date)
			$setDateTo_d:=Add to date(!00-00-00!; $year_i; $month_i; $day_i)
		End if 
End case 

If ($setDateTo_d#!00-00-00!)
	Form.date:=$setDateTo_d
	Form.monthYear:=Fnd_Date_MonthName(Month of(Form.date))+" "+String(Year of(Form.date))
	
	
	$firstOfTheMonth_d:=Add to date(Form.date; 0; 0; -Day of(Form.date)+1)
	$endOfTheMonth_d:=Fnd_Date_EndOfMonth(Form.date)
	$firstWeekDay_i:=Day number($firstOfTheMonth_d)  // 1=Sunday
	$daysInMonth_i:=$endOfTheMonth_d-$firstOfTheMonth_d+1
	
	If (FORM Get color scheme="dark")
		// Same text colour as the dark palette in the Fnd_Date_CalendarPopup form method.
		OBJECT SET RGB COLORS(*; "Fnd_Date_CalendarDay@"; "#F2F2F7"; "transparent")
		
	Else 
		OBJECT SET RGB COLORS(*; "Fnd_Date_CalendarDay@"; Foreground color; Background color)
		
	End if 
	
	// Seven days by six rows. A cell outside the month shows zero, which is
	//   also what tells the form method it is not selectable.
	For ($cell_i; 1; 42)
		
		If (($cell_i>=$firstWeekDay_i) & ($cell_i<($firstWeekDay_i+$daysInMonth_i)))
			Form["day"+String($cell_i)]:=$cell_i-$firstWeekDay_i+1
			
		Else 
			Form["day"+String($cell_i)]:=0
			
		End if 
		
	End for 
	
	// Highlight the selected date's cell.
	$cell_i:=$firstWeekDay_i+Day of(Form.date)-1
	$cellName_t:="Fnd_Date_CalendarDay"+String($cell_i)+"_i"
	
	OBJECT GET COORDINATES(*; $cellName_t; $left_i; $top_i; $right_i; $bottom_i)
	
	$highlightObjectName_t:="Fnd_Date_CalendarHighlight"
	
	If (Is Windows)
		$highlightObjectName_t:=$highlightObjectName_t+"Win"
		OBJECT SET RGB COLORS(*; $cellName_t; 0x00FFFFFF; Background color)
		
	Else 
		$highlightObjectName_t:=$highlightObjectName_t+"Mac"
		
	End if 
	OBJECT MOVE(*; $highlightObjectName_t; $left_i-2; $top_i-1; $right_i-1; $bottom_i+1; *)
End if 
