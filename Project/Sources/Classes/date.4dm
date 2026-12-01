/*  date
 Created by: Wayne Stewart (Claude Opus 5) (2026-08-14)
 ------------------
The Fnd_Date module as a class, so a host can reach it through the class store
instead of the method names.

Status: a first step, not a complete API. This class covers part of the
Fnd_Date module and shows the direction Foundation's code is taking; the
Fnd_Date_ methods remain the complete, supported interface, and more
functions will follow in later releases.

 In a host:         cs.fnd.date.new().toISO(Current date; Current time)
 Inside Foundation: cs.date.new().toISO(Current date; Current time)

The namespace is the "Component namespace in the class store" setting, which is
"fnd" here. It governs how the host sees these classes; inside the component
they are plain cs.<name>.

Design decisions and assumptions:
- Every function delegates to the Fnd_Date_ method of the same behaviour. The
  methods remain the implementation, so the class cannot drift from them and
  adds no behavioural risk.
- Stateless, so new() is cheap and instances are interchangeable. What little
  module state there is lives in Storage.Fnd.Date and Fnd.Date.
- Named for what they do rather than transcribing the method names, so
  Fnd_Date_DateAndTimeToISO becomes toISO and Fnd_Date_ISOtoDate becomes
  dateFromISO.
- Fnd_Date_Calendar and Fnd_Date_EntryFilter are not here. Both take a pointer
  to a form object and only mean anything inside a running form, which is not
  what a class store instance is for.
*/

property version_t : Text
property name_t : Text

Class constructor
	This.version_t:="7.0"
	This.name_t:="Foundation Date and Time"

	//MARK:- module

Function info($infoRequested_t : Text)->$result_t : Text
	// The module's own labels — "name" and "version".
	$result_t:=Fnd_Date_Info($infoRequested_t)

	//MARK:- ISO 8601

Function toISO($date_d : Date; $time_h : Time)->$result_t : Text
	// A date alone gives YYYY-MM-DD, a date and time the joined form. A null
	//   date with a time gives the time alone; a null date alone gives "".
	If (Count parameters>=2)
		$result_t:=Fnd_Date_DateAndTimeToISO($date_d; $time_h)

	Else
		$result_t:=Fnd_Date_DateAndTimeToISO($date_d)

	End if

Function dateFromISO($isoDate_t : Text)->$result_d : Date
	// Reads YYYY-MM-DD and YYYY-MM-DDThh:mm:ss alike. 4D's own Date() will not
	//   take the first of those, which is why this is not a wrapper over it.
	$result_d:=Fnd_Date_ISOtoDate($isoDate_t)

Function timeFromISO($isoDateTime_t : Text)->$result_h : Time
	// Reads the time out of a stamp, including one carrying milliseconds or a
	//   zone suffix. The suffix is dropped rather than applied, so no silent
	//   conversion from UTC happens.
	$result_h:=Fnd_Date_ISOtoTime($isoDateTime_t)

Function localTimestamp()->$result_t : Text
	// Local wall-clock time, YYYY-MM-DDThh:mm:ss.mmm, with no zone suffix.
	//   Comparable with other stamps from here, not with a UTC one.
	$result_t:=Fnd_Date_LocalTimestamp

	//MARK:- building and reading dates

Function fromParts($year_i : Integer; $month_i : Integer; $day_i : Integer)->$result_d : Date
	// Out of range parts roll over rather than being refused: month 13 is
	//   January of the next year, day 0 the last day of the previous month.
	$result_d:=Fnd_Date_YearMonthDayToDate($year_i; $month_i; $day_i)

Function fromString($theDate_t : Text; $dateFormat_t : Text)->$result_d : Date
	// Unlike fromParts, this refuses a month above 12 or a day above 31, and
	//   gives the null date instead. Pass a format such as "D/M/Y" to read the
	//   string as something other than the machine's own setting.
	If (Count parameters>=2)
		$result_d:=Fnd_Date_StringToDate($theDate_t; $dateFormat_t)

	Else
		$result_d:=Fnd_Date_StringToDate($theDate_t)

	End if

Function toString($theDate_t : Date; $relativeTo_d : Date; $dateFormat_t : Text)->$result_t : Text
	// "Today", "Tomorrow" or "Yesterday" where they apply, localized; the null
	//   date gives "". Everything else is formatted to the given format.
	Case of
		: (Count parameters>=3)
			$result_t:=Fnd_Date_DateToString($theDate_t; $relativeTo_d; $dateFormat_t)

		: (Count parameters>=2)
			$result_t:=Fnd_Date_DateToString($theDate_t; $relativeTo_d)

		Else
			$result_t:=Fnd_Date_DateToString($theDate_t)

	End case

Function endOfMonth($theDate_d : Date)->$result_d : Date
	// The last day of the month the date falls in.
	$result_d:=Fnd_Date_EndOfMonth($theDate_d)

Function monthName($monthNumber_i : Integer)->$result_t : Text
	// Localized. Anything outside 1 to 12 gives "Error".
	$result_t:=Fnd_Date_MonthName($monthNumber_i)

Function systemDateFormat()->$result_t : Text
	// "M/D/Y" or "D/M/Y" and so on, for the machine this is running on.
	$result_t:=Fnd_Date_SystemDateFormat

	//MARK:- rounding

Function roundTime($theTime_h : Time; $option_h : Time)->$result_h : Time
	// No option, or 1, rounds to the nearest quarter hour; 2 rounds down.
	If (Count parameters>=2)
		$result_h:=Fnd_Date_RoundTime($theTime_h; $option_h)

	Else
		$result_h:=Fnd_Date_RoundTime($theTime_h)

	End if

Function roundTimeDown($theTime_h : Time)->$result_h : Time
	// Down to the quarter hour, however close the next one is.
	$result_h:=Fnd_Date_RoundTimeDown($theTime_h)

Function roundTimeNear($theTime_h : Time)->$result_h : Time
	// The quarter is held for ten minutes past it before the next is reached,
	//   and the last five minutes of the day give 23:59 rather than midnight.
	$result_h:=Fnd_Date_RoundTimeNear($theTime_h)
