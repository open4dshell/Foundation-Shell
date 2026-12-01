//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_Calendar (->date field or variable) -> bOK

// Displays a small calendar window and allows the user to select
//   a date. Modifies the passed parameter.
// returns the bOK variable to 1 if a date is selected.

// Access: Shared

// Parameters:
//   $dateFieldVariable_ptr : Pointer : A date field or variable

// Returns:
//   $dateWasChosen_b : Boolean : True = (OK=1)

// Created by Tom Dillon's Date Entry component.
//   This method originally named DE_DisplayCalendar.
// Modified by Dave Batton on Mar 26, 2005
// Modified by Dave Batton on Dec 26, 2005
//   Added a work-around for a bug with the pop-up window type on Windows.
// Modified by: Walt Nelson (3/4/11) return bOK
// Mod by Wayne Stewart, (2021-08-11) - Correct documentation
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dateFieldVariable_ptr : Pointer)->$dateWasChosen_b : Boolean

var $formData_o : Object
var $objectLeft_i; $objectTop_i; $objectRight_i; $objectBottom_i : Integer
var $windowLeft_i; $windowTop_i; $windowRight_i; $windowBottom_i : Integer
var $calendarLeft_i; $calendarTop_i; $calendarWidth_i; $calendarHeight_i : Integer
var $windowRef_i : Integer

Fnd_Date_Init

OBJECT GET COORDINATES($dateFieldVariable_ptr->; $objectLeft_i; $objectTop_i; $objectRight_i; $objectBottom_i)
GET WINDOW RECT($windowLeft_i; $windowTop_i; $windowRight_i; $windowBottom_i)
FORM GET PROPERTIES("Fnd_Date_CalendarPopup"; $calendarWidth_i; $calendarHeight_i)

$calendarLeft_i:=$windowLeft_i+$objectLeft_i-1
$calendarTop_i:=$windowTop_i+$objectBottom_i+4

// What stood here was a three way branch on Application version: the pop-up
//   window type for 4D 2004 and later, and a modal box or a palette plus an
//   ON EVENT CALL handler for 4D 2003. Application version reads "2000" on 20
//   LTS and "2100" on 21, so every one of those tests has been taking the first
//   branch for twenty years. The other two went, and Fnd_Date_CalendarEventHandler
//   with them — it existed only to close the palette the 2003 branches opened.
$windowRef_i:=Open window($calendarLeft_i; $calendarTop_i; $calendarLeft_i+$calendarWidth_i; $calendarTop_i+$calendarHeight_i; Pop up form window)

// The calendar opens on the date already in the field, or on today when it is
//   empty. Handed over as the form's own object, so nothing is published to
//   another process and the answer comes back on the same object.
$formData_o:=New object("date"; ($dateFieldVariable_ptr->=!00-00-00!) ? Current date : $dateFieldVariable_ptr->)

DIALOG("Fnd_Date_CalendarPopup"; $formData_o)
CLOSE WINDOW($windowRef_i)

$dateWasChosen_b:=(OK=1)  // OK's scope is inside the component. Walt Nelson (3/4/11)

If ($dateWasChosen_b)
	$dateFieldVariable_ptr->:=$formData_o.date
End if 
