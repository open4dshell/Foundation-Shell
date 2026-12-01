// ----------------------------------------------------

// Object Method: [Fnd_Date].Fnd_Date_CalendarPopup.Fnd_Date_CalendarDayCell

// Shared by all 42 day cells. Which day was clicked comes from the cell's own
//   name - "Fnd_Date_CalendarDay17_i" carries its only digits - so one method
//   serves every cell, as the old Fnd_Date_CalendarDayButton helper did before
//   the Form-object rework took Self away.

// Created by Tom Dillon
// Modified by Dave Batton on Mar 26, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release

// ----------------------------------------------------

var $cell_i : Integer
var $day_i : Integer

// Num strips the alphabetic characters, and the cell number is the name's
//   only digit run: "Fnd_Date_CalendarDay17_i" -> 17. The cell's Form
//   property holds the day it is showing, or 0 outside the month.
$cell_i:=Num(OBJECT Get name(Object current))
$day_i:=Num(Form["day"+String($cell_i)])

Fnd_Date_CalendarSetDate("calendar"; String($day_i))

If ($day_i#0)
	SET TIMER(10)  // sLets the highlight draw before the window closes.
End if 
