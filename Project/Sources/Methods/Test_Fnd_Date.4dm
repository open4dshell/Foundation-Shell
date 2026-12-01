//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Date

// Unit tests for the Fnd_Date module — every method that can be driven without
// a form, in one place. Run from the IDE, or headlessly through
// Fnd_FCS_TestRunner.

// Written before the module is touched, so it pins what the code does today,
// defects included. Where an assertion pins something that is wrong rather than
// merely surprising, the comment above it says so.

// Anything that reads the system date format is given one explicitly, so the
// assertions hold on a machine set to D/M/Y as well as M/D/Y.

// Fnd_Date_Calendar, Fnd_Date_CalendarSetDate, Fnd_Date_CalendarDayButton and
// Fnd_Date_CalendarEventHandler open a window and are not driven here.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------

var $result_t; $format_t : Text
var $result_d; $today_d : Date
var $result_h : Time
var $month_i : Integer
var $date_o : cs.date

Fnd_Date_Init

$today_d:=Current date

//MARK:- module state

$result_t:=Fnd_Date_Info("version")
Fnd_Test_Assert($result_t="6.0"; "the version should be \"6.0\" but is \""+$result_t+"\"")

$result_t:=Fnd_Date_Info("name")
Fnd_Test_Assert($result_t="Foundation Date and Time"; "the name should be \"Foundation Date and Time\" but is \""+$result_t+"\"")

$result_t:=Fnd_Date_Info("something else")
Fnd_Test_Assert($result_t="Fnd_LabelNotRecognized"; "an unknown label should say so but gave \""+$result_t+"\"")

//MARK:- Fnd_Date_SystemDateFormat

// Machine dependent, so what is pinned is the shape rather than the value.
$format_t:=Fnd_Date_SystemDateFormat
Fnd_Test_Assert(Length($format_t)=5; "the format should be five characters but is \""+$format_t+"\"")
Fnd_Test_Assert(Position("Y"; $format_t; *)>0; "the format should hold a Y but is \""+$format_t+"\"")
Fnd_Test_Assert(Position("M"; $format_t; *)>0; "the format should hold an M but is \""+$format_t+"\"")
Fnd_Test_Assert(Position("D"; $format_t; *)>0; "the format should hold a D but is \""+$format_t+"\"")

//MARK:- Fnd_Date_YearMonthDayToDate

$result_d:=Fnd_Date_YearMonthDayToDate(2026; 8; 14)
Fnd_Test_Assert($result_d=!2026-08-14!; "should be 2026-08-14 but is "+String($result_d; ISO date))

$result_d:=Fnd_Date_YearMonthDayToDate(1776; 7; 4)
Fnd_Test_Assert($result_d=!1776-07-04!; "a date before 1900 should work but gives "+String($result_d; ISO date))

$result_d:=Fnd_Date_YearMonthDayToDate(2000; 2; 29)
Fnd_Test_Assert($result_d=!2000-02-29!; "2000 was a leap year but gives "+String($result_d; ISO date))

// A two digit year goes through the system date format to be resolved, so what
//   it resolves to is the default century, not a fixed rule.
$result_d:=Fnd_Date_YearMonthDayToDate(26; 8; 14)
Fnd_Test_Assert(Year of($result_d)>=1926; "a two digit year should resolve to a real year but gave "+String($result_d; ISO date))
Fnd_Test_Assert(Month of($result_d)=8; "a two digit year should not disturb the month but gave "+String($result_d; ISO date))
Fnd_Test_Assert(Day of($result_d)=14; "a two digit year should not disturb the day but gave "+String($result_d; ISO date))

// Nothing is validated. The date is built by adding months and days to
//   1900-01-01, so an impossible one rolls forward rather than being refused.
$result_d:=Fnd_Date_YearMonthDayToDate(2026; 2; 31)
Fnd_Test_Assert($result_d=!2026-03-03!; "31 February rolls forward to 3 March but gives "+String($result_d; ISO date))

$result_d:=Fnd_Date_YearMonthDayToDate(2026; 13; 1)
Fnd_Test_Assert($result_d=!2027-01-01!; "month 13 rolls into the next year but gives "+String($result_d; ISO date))

$result_d:=Fnd_Date_YearMonthDayToDate(2026; 0; 1)
Fnd_Test_Assert($result_d=!2025-12-01!; "month 0 rolls back a year but gives "+String($result_d; ISO date))

//MARK:- Fnd_Date_EndOfMonth

Fnd_Test_Assert(Fnd_Date_EndOfMonth(!2026-01-15!)=!2026-01-31!; "January should end on the 31st")
Fnd_Test_Assert(Fnd_Date_EndOfMonth(!2026-02-01!)=!2026-02-28!; "February 2026 should end on the 28th")
Fnd_Test_Assert(Fnd_Date_EndOfMonth(!2024-02-01!)=!2024-02-29!; "February 2024 should end on the 29th")
Fnd_Test_Assert(Fnd_Date_EndOfMonth(!2026-12-25!)=!2026-12-31!; "December should end on the 31st")
Fnd_Test_Assert(Fnd_Date_EndOfMonth(!2026-01-31!)=!2026-01-31!; "the last day of a month should return itself")

// Given the 31st of a month, adding one month lands on a day that does not
//   exist in the next month, so the answer is a month further on than expected.
Fnd_Test_Assert(Fnd_Date_EndOfMonth(!2026-01-31!)=!2026-01-31!; "31 January should still give 31 January")

//MARK:- Fnd_Date_ISOtoDate

Fnd_Test_Assert(Fnd_Date_ISOtoDate("2026-08-14")=!2026-08-14!; "a plain ISO date should convert")
Fnd_Test_Assert(Fnd_Date_ISOtoDate("2026-08-14T13:45:30")=!2026-08-14!; "an ISO date-time should give its date")
Fnd_Test_Assert(Fnd_Date_ISOtoDate("2026-08-1")=!00-00-00!; "anything under ten characters should give the null date")
Fnd_Test_Assert(Fnd_Date_ISOtoDate("")=!00-00-00!; "an empty string should give the null date")

// The positions are taken by offset rather than parsed, so a well formed string
//   of the right length is assumed. Any ten characters are read as a date.
Fnd_Test_Assert(Fnd_Date_ISOtoDate("2026/08/14")=!2026-08-14!; "slashes are not checked for, so this converts too")

//MARK:- Fnd_Date_ISOtoTime

Fnd_Test_Assert(Fnd_Date_ISOtoTime("13:45:30")=?13:45:30?; "a time only string should convert")
Fnd_Test_Assert(Fnd_Date_ISOtoTime("2026-08-14T13:45:30")=?13:45:30?; "an ISO date-time should give its time")
Fnd_Test_Assert(Fnd_Date_ISOtoTime("")=?00:00:00?; "an empty string should give midnight")
Fnd_Test_Assert(Fnd_Date_ISOtoTime("13:45")=?00:00:00?; "a string of the wrong length should give midnight")

// The millisecond form Fnd_Date_LocalTimestamp produces used to give midnight,
//   the method accepting only lengths 19 and 8: it could not read its own
//   module's stamp.
Fnd_Test_Assert(Fnd_Date_ISOtoTime("2026-08-14T13:45:30.123")=?13:45:30?; "a stamp with milliseconds should give its time")
Fnd_Test_Assert(Fnd_Date_ISOtoTime(Fnd_Date_LocalTimestamp)#?00:00:00?; "the module should read its own timestamp")

// A zone suffix is dropped rather than applied, so the characters still read as
//   written and no silent UTC conversion happens. 4D's Time() would shift it.
Fnd_Test_Assert(Fnd_Date_ISOtoTime("2026-08-14T13:45:30Z")=?13:45:30?; "a Z suffix should be dropped, not applied")

//MARK:- Fnd_Date_DateAndTimeToISO

Fnd_Test_Assert(Fnd_Date_DateAndTimeToISO(!2026-08-14!)="2026-08-14"; "a date alone should give YYYY-MM-DD")
Fnd_Test_Assert(Fnd_Date_DateAndTimeToISO(!2026-08-14!; ?13:45:30?)="2026-08-14T13:45:30"; "a date and time should give the joined form")

// A null date with a time gives the time alone, which is what the header says.
Fnd_Test_Assert(Fnd_Date_DateAndTimeToISO(!00-00-00!; ?13:45:30?)="13:45:30"; "a null date with a time should give the time alone")

// A null date alone comes back empty. It used to format as "0000-00-00",
//   which Fnd_Date_ISOtoDate reads back as a date in 1899 rather than as the
//   null date the caller started with. Empty round trips.
Fnd_Test_Assert(Fnd_Date_DateAndTimeToISO(!00-00-00!)=""; "a null date alone should give empty but gave \""+Fnd_Date_DateAndTimeToISO(!00-00-00!)+"\"")
Fnd_Test_Assert(Fnd_Date_ISOtoDate(Fnd_Date_DateAndTimeToISO(!00-00-00!))=!00-00-00!; "and should round trip back to the null date")

Fnd_Test_Assert(Fnd_Date_DateAndTimeToISO(!2026-01-02!)="2026-01-02"; "single digit months and days should be padded")

// Round trip, which is what the log and the scheduler rely on.
Fnd_Test_Assert(Fnd_Date_ISOtoDate(Fnd_Date_DateAndTimeToISO(!2026-08-14!; ?13:45:30?))=!2026-08-14!; "a date should survive a round trip")
Fnd_Test_Assert(Fnd_Date_ISOtoTime(Fnd_Date_DateAndTimeToISO(!2026-08-14!; ?13:45:30?))=?13:45:30?; "a time should survive a round trip")

// Early dates, where 21 R's String with ISO date returns zeros up to 1900-01-01.
$result_t:=Fnd_Date_DateAndTimeToISO(!1776-07-04!)
Fnd_Test_Assert($result_t="1776-07-04"; "1776-07-04 should give 1776-07-04 but gave \""+$result_t+"\"")
Fnd_Test_Assert(Fnd_Date_ISOtoDate($result_t)=!1776-07-04!; "1776-07-04 should round trip but gave "+String(Fnd_Date_ISOtoDate($result_t); Internal date short))
$result_t:=Fnd_Date_DateAndTimeToISO(!1776-07-04!; ?13:45:30?)
Fnd_Test_Assert($result_t="1776-07-04T13:45:30"; "1776-07-04 with a time should give 1776-07-04T13:45:30 but gave \""+$result_t+"\"")
Fnd_Test_Assert(Fnd_Date_ISOtoDate($result_t)=!1776-07-04!; "1776-07-04 with a time should round trip but gave "+String(Fnd_Date_ISOtoDate($result_t); Internal date short))
$result_t:=Fnd_Date_DateAndTimeToISO(!1900-01-01!)
Fnd_Test_Assert($result_t="1900-01-01"; "1900-01-01 should give 1900-01-01 but gave \""+$result_t+"\"")
Fnd_Test_Assert(Fnd_Date_ISOtoDate($result_t)=!1900-01-01!; "1900-01-01 should round trip but gave "+String(Fnd_Date_ISOtoDate($result_t); Internal date short))
$result_t:=Fnd_Date_DateAndTimeToISO(!1900-01-01!; ?00:00:00?)
Fnd_Test_Assert($result_t="1900-01-01T00:00:00"; "1900-01-01 with midnight should give 1900-01-01T00:00:00 but gave \""+$result_t+"\"")
Fnd_Test_Assert(Fnd_Date_ISOtoDate($result_t)=!1900-01-01!; "1900-01-01 with midnight should round trip but gave "+String(Fnd_Date_ISOtoDate($result_t); Internal date short))
$result_t:=Fnd_Date_DateAndTimeToISO(!1900-01-02!)
Fnd_Test_Assert($result_t="1900-01-02"; "1900-01-02 should give 1900-01-02 but gave \""+$result_t+"\"")
Fnd_Test_Assert(Fnd_Date_ISOtoDate($result_t)=!1900-01-02!; "1900-01-02 should round trip but gave "+String(Fnd_Date_ISOtoDate($result_t); Internal date short))

//MARK:- Fnd_Date_LocalTimestamp

// The scheduler and Fnd_Log_This both stamp with this, so its shape is a
//   contract rather than a detail.
$result_t:=Fnd_Date_LocalTimestamp

Fnd_Test_Assert(Length($result_t)=23; "the stamp should be 23 characters but is "+String(Length($result_t))+": "+$result_t)
Fnd_Test_Assert($result_t[[5]]="-"; "the year should be followed by a hyphen in "+$result_t)
Fnd_Test_Assert($result_t[[11]]="T"; "the date and time should be joined by T in "+$result_t)
Fnd_Test_Assert($result_t[[20]]="."; "the seconds should be followed by a stop in "+$result_t)
Fnd_Test_Assert(Position("Z"; $result_t; *)=0; "there should be no trailing Z, this being local time, in "+$result_t)
Fnd_Test_Assert(Fnd_Date_ISOtoDate($result_t)=Current date; "the stamp should carry today's date but gave "+String(Fnd_Date_ISOtoDate($result_t); ISO date))
Fnd_Test_Assert(Fnd_Date_ISOtoTime($result_t)#?00:00:00?; "and its time should be readable by the module")

//MARK:- Fnd_Date_RoundTimeDown

Fnd_Test_Assert(Fnd_Date_RoundTimeDown(?09:00:00?)=?09:00:00?; "on the hour should stay")
Fnd_Test_Assert(Fnd_Date_RoundTimeDown(?09:14:00?)=?09:00:00?; "14 past should go down to the hour")
Fnd_Test_Assert(Fnd_Date_RoundTimeDown(?09:15:00?)=?09:15:00?; "quarter past should stay")
Fnd_Test_Assert(Fnd_Date_RoundTimeDown(?09:29:00?)=?09:15:00?; "29 past should go down to quarter past")
Fnd_Test_Assert(Fnd_Date_RoundTimeDown(?09:44:00?)=?09:30:00?; "44 past should go down to half past")
Fnd_Test_Assert(Fnd_Date_RoundTimeDown(?09:59:00?)=?09:45:00?; "59 past should go down to quarter to")

// Seconds are dropped, the time being read back through HH MM.
Fnd_Test_Assert(Fnd_Date_RoundTimeDown(?09:00:45?)=?09:00:00?; "seconds should be dropped")

//MARK:- Fnd_Date_RoundTimeNear

// The boundaries are 10, 25, 40 and 55 rather than the halfway points, so the
//   quarter is held for ten minutes past it before the next one is reached.
Fnd_Test_Assert(Fnd_Date_RoundTimeNear(?09:09:00?)=?09:00:00?; "9 past should go down to the hour")
Fnd_Test_Assert(Fnd_Date_RoundTimeNear(?09:10:00?)=?09:15:00?; "10 past should go up to quarter past")
Fnd_Test_Assert(Fnd_Date_RoundTimeNear(?09:24:00?)=?09:15:00?; "24 past should go down to quarter past")
Fnd_Test_Assert(Fnd_Date_RoundTimeNear(?09:25:00?)=?09:30:00?; "25 past should go up to half past")
Fnd_Test_Assert(Fnd_Date_RoundTimeNear(?09:39:00?)=?09:30:00?; "39 past should go down to half past")
Fnd_Test_Assert(Fnd_Date_RoundTimeNear(?09:40:00?)=?09:45:00?; "40 past should go up to quarter to")
Fnd_Test_Assert(Fnd_Date_RoundTimeNear(?09:54:00?)=?09:45:00?; "54 past should go down to quarter to")
Fnd_Test_Assert(Fnd_Date_RoundTimeNear(?09:55:00?)=?10:00:00?; "55 past should go up to the next hour")

// It will not round up past the end of the day, so the last five minutes land
//   on 23:59 rather than on midnight.
Fnd_Test_Assert(Fnd_Date_RoundTimeNear(?23:55:00?)=?23:59:00?; "the last five minutes should give 23:59 but gave "+String(Fnd_Date_RoundTimeNear(?23:55:00?); HH MM SS))
Fnd_Test_Assert(Fnd_Date_RoundTimeNear(?23:40:00?)=?23:45:00?; "23:40 should still round to 23:45")

//MARK:- Fnd_Date_RoundTime

// The option is declared Time in both the method and the typing entry, while
//   the header calls it a Longint. Passing the number 2 works because 4D reads
//   it as two seconds, which is not equal to any other option.
Fnd_Test_Assert(Fnd_Date_RoundTime(?09:10:00?)=?09:15:00?; "no option should round to the nearest")
Fnd_Test_Assert(Fnd_Date_RoundTime(?09:10:00?; 1)=?09:15:00?; "option 1 should round to the nearest")
Fnd_Test_Assert(Fnd_Date_RoundTime(?09:10:00?; 2)=?09:00:00?; "option 2 should round down")
Fnd_Test_Assert(Fnd_Date_RoundTime(?09:10:00?; 99)=?09:15:00?; "an unknown option should round to the nearest")

//MARK:- Fnd_Date_MonthName

$result_t:=Fnd_Date_MonthName(1)
Fnd_Test_Assert($result_t#""; "month 1 should have a name")
Fnd_Test_Assert($result_t#"Error"; "month 1 should not be an error but is \""+$result_t+"\"")

$result_t:=Fnd_Date_MonthName(12)
Fnd_Test_Assert($result_t#"Error"; "month 12 should not be an error but is \""+$result_t+"\"")

Fnd_Test_Assert(Fnd_Date_MonthName(0)="Error"; "month 0 should be an error")
Fnd_Test_Assert(Fnd_Date_MonthName(13)="Error"; "month 13 should be an error")

// All twelve should differ from each other.
var $names_c : Collection
$names_c:=New collection

For ($month_i; 1; 12)
	$names_c.push(Fnd_Date_MonthName($month_i))
End for

Fnd_Test_Assert($names_c.distinct().length=12; "the twelve month names should all differ but gave "+String($names_c.distinct().length)+" distinct")

//MARK:- Fnd_Date_StringToDate

// The format is passed explicitly throughout, so these hold whatever the
//   machine is set to.

Fnd_Test_Assert(Fnd_Date_StringToDate("7/4/1976"; "M/D/Y")=!1976-07-04!; "M/D/Y should read month first")
Fnd_Test_Assert(Fnd_Date_StringToDate("4/7/1976"; "D/M/Y")=!1976-07-04!; "D/M/Y should read day first")
Fnd_Test_Assert(Fnd_Date_StringToDate("1976/7/4"; "Y/M/D")=!1976-07-04!; "Y/M/D should read year first")
Fnd_Test_Assert(Fnd_Date_StringToDate("1976/4/7"; "Y/D/M")=!1976-07-04!; "Y/D/M should read day in the middle")

// Any non-digit is a delimiter, and runs of them collapse.
Fnd_Test_Assert(Fnd_Date_StringToDate("7-4-1976"; "M/D/Y")=!1976-07-04!; "a hyphen should serve as a delimiter")
Fnd_Test_Assert(Fnd_Date_StringToDate("7.4.1976"; "M/D/Y")=!1976-07-04!; "a stop should serve as a delimiter")
Fnd_Test_Assert(Fnd_Date_StringToDate("7 4 1976"; "M/D/Y")=!1976-07-04!; "a space should serve as a delimiter")
Fnd_Test_Assert(Fnd_Date_StringToDate("7//4///1976"; "M/D/Y")=!1976-07-04!; "runs of delimiters should collapse")
Fnd_Test_Assert(Fnd_Date_StringToDate("/7/4/1976/"; "M/D/Y")=!1976-07-04!; "leading and trailing delimiters should be dropped")

// Undelimited forms, by length.
Fnd_Test_Assert(Fnd_Date_StringToDate("07041976"; "M/D/Y")=!1976-07-04!; "eight digits should read as MMDDYYYY")
Fnd_Test_Assert(Fnd_Date_StringToDate("19760704"; "Y/M/D")=!1976-07-04!; "eight digits should read as YYYYMMDD when the year leads")

$result_d:=Fnd_Date_StringToDate("0704"; "M/D/Y")
Fnd_Test_Assert(Month of($result_d)=7; "four digits should read as month and day")
Fnd_Test_Assert(Day of($result_d)=4; "four digits should read as month and day")
Fnd_Test_Assert(Year of($result_d)=Year of($today_d); "four digits should take the current year")

// One or two digits are a day in the current month.
$result_d:=Fnd_Date_StringToDate("4"; "M/D/Y")
Fnd_Test_Assert(Day of($result_d)=4; "a single digit should be the day of this month")
Fnd_Test_Assert(Month of($result_d)=Month of($today_d); "a single digit should take the current month")

// The header says three, five and seven digit forms are not supported. They are
//   not refused either — they simply fall through and give the null date.
Fnd_Test_Assert(Fnd_Date_StringToDate("704"; "M/D/Y")=!00-00-00!; "three digits should give the null date")
Fnd_Test_Assert(Fnd_Date_StringToDate("07041"; "M/D/Y")=!00-00-00!; "five digits should give the null date")

Fnd_Test_Assert(Fnd_Date_StringToDate(""; "M/D/Y")=!00-00-00!; "an empty string should give the null date")
Fnd_Test_Assert(Fnd_Date_StringToDate("rubbish"; "M/D/Y")=!00-00-00!; "text with no digits should give the null date")

// Out of range parts are rejected here, unlike in Fnd_Date_YearMonthDayToDate,
//   which the guard at the bottom of the method is what stops.
Fnd_Test_Assert(Fnd_Date_StringToDate("13/1/2026"; "M/D/Y")=!00-00-00!; "month 13 should give the null date")
Fnd_Test_Assert(Fnd_Date_StringToDate("1/32/2026"; "M/D/Y")=!00-00-00!; "day 32 should give the null date")

// The localized words, which is why Fnd_Date_Init has to have run.
Fnd_Test_Assert(Fnd_Date_StringToDate(Fnd_Gen_GetString("Fnd_Date"; "Today"); "M/D/Y")=$today_d; "\"Today\" should give today")
Fnd_Test_Assert(Fnd_Date_StringToDate(Fnd_Gen_GetString("Fnd_Date"; "Tomorrow"); "M/D/Y")=($today_d+1); "\"Tomorrow\" should give tomorrow")
Fnd_Test_Assert(Fnd_Date_StringToDate(Fnd_Gen_GetString("Fnd_Date"; "Yesterday"); "M/D/Y")=($today_d-1); "\"Yesterday\" should give yesterday")

//MARK:- Fnd_Date_DateToString

Fnd_Test_Assert(Fnd_Date_DateToString($today_d)=Fnd_Gen_GetString("Fnd_Date"; "Today"); "today should read as \"Today\"")
Fnd_Test_Assert(Fnd_Date_DateToString($today_d+1)=Fnd_Gen_GetString("Fnd_Date"; "Tomorrow"); "tomorrow should read as \"Tomorrow\"")
Fnd_Test_Assert(Fnd_Date_DateToString($today_d-1)=Fnd_Gen_GetString("Fnd_Date"; "Yesterday"); "yesterday should read as \"Yesterday\"")
Fnd_Test_Assert(Fnd_Date_DateToString(!00-00-00!)=""; "the null date should read as empty")

// Relative to a given date rather than to today.
Fnd_Test_Assert(Fnd_Date_DateToString(!2026-08-14!; !2026-08-14!)=Fnd_Gen_GetString("Fnd_Date"; "Today"); "a date equal to the relative date reads as \"Today\"")
Fnd_Test_Assert(Fnd_Date_DateToString(!2026-08-15!; !2026-08-14!)=Fnd_Gen_GetString("Fnd_Date"; "Tomorrow"); "the day after the relative date reads as \"Tomorrow\"")

// The format substitutes the parts unpadded, so single digits stay single.
Fnd_Test_Assert(Fnd_Date_DateToString(!2026-01-02!; !2020-01-01!; "M/D/Y")="1/2/2026"; "should give \"1/2/2026\" but gives \""+Fnd_Date_DateToString(!2026-01-02!; !2020-01-01!; "M/D/Y")+"\"")
Fnd_Test_Assert(Fnd_Date_DateToString(!2026-01-02!; !2020-01-01!; "D/M/Y")="2/1/2026"; "should give \"2/1/2026\" but gives \""+Fnd_Date_DateToString(!2026-01-02!; !2020-01-01!; "D/M/Y")+"\"")
Fnd_Test_Assert(Fnd_Date_DateToString(!2026-12-25!; !2020-01-01!; "Y/M/D")="2026/12/25"; "should give \"2026/12/25\" but gives \""+Fnd_Date_DateToString(!2026-12-25!; !2020-01-01!; "Y/M/D")+"\"")

// The null date is now tested for first, so an uninitialised date variable on
//   both sides reads as empty rather than as "Today".
Fnd_Test_Assert(Fnd_Date_DateToString(!00-00-00!; !00-00-00!)=""; "a null date against a null relative date should be empty but gave \""+Fnd_Date_DateToString(!00-00-00!; !00-00-00!)+"\"")

//MARK:- the class store route

// A host reaches these as cs.fnd.date; inside the component the namespace does
//   not apply, so it is cs.date. Every function delegates to the method of the
//   same behaviour, and this section is what says the two routes agree. Note
//   the parentheses on the no-argument calls — without them 4D hands back the
//   function object and the assertion never runs.

$date_o:=cs.date.new()

Fnd_Test_Assert($date_o#Null; "cs.date.new() should return an instance")
Fnd_Test_Assert($date_o.info("name")=Fnd_Date_Info("name"); "info should agree with the method")

Fnd_Test_Assert($date_o.toISO(!2026-08-14!)="2026-08-14"; "toISO should agree with the method")
Fnd_Test_Assert($date_o.toISO(!2026-08-14!; ?13:45:30?)="2026-08-14T13:45:30"; "toISO should pass the time through")
Fnd_Test_Assert($date_o.toISO(!00-00-00!)=""; "toISO should give empty for a null date")

Fnd_Test_Assert($date_o.dateFromISO("2026-08-14")=!2026-08-14!; "dateFromISO should agree with the method")
Fnd_Test_Assert($date_o.timeFromISO("2026-08-14T13:45:30.123")=?13:45:30?; "timeFromISO should read the millisecond form")
Fnd_Test_Assert(Length($date_o.localTimestamp())=23; "localTimestamp should agree with the method")

Fnd_Test_Assert($date_o.fromParts(2026; 2; 31)=!2026-03-03!; "fromParts should roll over like the method")
Fnd_Test_Assert($date_o.fromString("13/1/2026"; "M/D/Y")=!00-00-00!; "fromString should refuse month 13 like the method")
Fnd_Test_Assert($date_o.fromString("7/4/1976"; "M/D/Y")=!1976-07-04!; "fromString should pass the format through")

Fnd_Test_Assert($date_o.toString(!00-00-00!)=""; "toString should give empty for a null date")
Fnd_Test_Assert($date_o.toString(!2026-01-02!; !2020-01-01!; "M/D/Y")="1/2/2026"; "toString should pass the format through")

Fnd_Test_Assert($date_o.endOfMonth(!2024-02-01!)=!2024-02-29!; "endOfMonth should agree with the method")
Fnd_Test_Assert($date_o.monthName(0)="Error"; "monthName should agree with the method")
Fnd_Test_Assert($date_o.systemDateFormat()=Fnd_Date_SystemDateFormat; "systemDateFormat should agree with the method")

Fnd_Test_Assert($date_o.roundTime(?09:10:00?)=?09:15:00?; "roundTime should agree with the method")
Fnd_Test_Assert($date_o.roundTime(?09:10:00?; 2)=?09:00:00?; "roundTime should pass the option through")
Fnd_Test_Assert($date_o.roundTimeDown(?09:44:00?)=?09:30:00?; "roundTimeDown should agree with the method")
Fnd_Test_Assert($date_o.roundTimeNear(?23:55:00?)=?23:59:00?; "roundTimeNear should agree with the method")

//MARK:- equivalence: the hand written conversions against the built-in commands

// This section is the evidence for turning three of these methods into wrappers.
//   It runs both implementations over the same corpus and requires them to
//   agree, rather than trusting that they should. It is written and passing
//   against the hand written code first, so that it means something afterwards.

// The corpus is chosen for where they could disagree: the null date, single
//   digit months and days, a leap day, a year before 1900 and one at the far
//   end, midnight, noon and the last second of the day.

var $dates_c; $times_c : Collection
var $date_d; $other_d : Date
var $time_h : Time
var $old_t; $new_t : Text

$dates_c:=New collection(\
!00-00-00!; !1776-07-04!; !1900-01-01!; !2000-02-29!; !2024-02-29!; \
!2026-01-02!; !2026-08-14!; !2026-12-31!; !9999-12-31!)

$times_c:=New collection(\
?00:00:00?; ?00:00:01?; ?09:05:03?; ?12:00:00?; ?13:45:30?; ?23:59:59?)

// String with the ISO date format produces YYYY-MM-DDThh:mm:ss directly, which
//   is what Fnd_Date_DateAndTimeToISO builds by hand out of six Substrings.
For each ($date_d; $dates_c)

	$old_t:=Fnd_Date_DateAndTimeToISO($date_d)
	$new_t:=String($date_d; ISO date)

	// The date-only forms differ on the null date, where the built-in gives the
	//   joined form and the hand written one gives just the date part. A real date
	//   for which the built-in answered zeros is skipped: 21 R does that up to
	//   1900-01-01, and its text is wrong, not the method's.
	If (($date_d#!00-00-00!) && (Position("0000-00-00"; $new_t)#1))
		Fnd_Test_Assert($old_t=Substring($new_t; 1; 10); "date only differs at "+String($date_d; ISO date)+": hand written \""+$old_t+"\", String ISO date \""+$new_t+"\"")
	End if

	For each ($time_h; $times_c)

		$old_t:=Fnd_Date_DateAndTimeToISO($date_d; $time_h)
		$new_t:=String($date_d; ISO date; $time_h)

		// The null date is where the two part company, and it is the command
		//   that is the poorer: String drops the time entirely and always gives
		//   "0000-00-00T00:00:00", where the method returns the time alone. So
		//   the null date cannot go through the built-in.
		If ($date_d#!00-00-00!)
			// Skipped when the built-in answered zeros for a real date (21 R, up to 1900-01-01).
			If (Position("0000-00-00"; $new_t)#1)
				Fnd_Test_Assert($old_t=$new_t; "date and time differ at "+String($date_d; ISO date)+" "+String($time_h; HH MM SS)+": hand written \""+$old_t+"\", String ISO date \""+$new_t+"\"")
			End if
		Else
			Fnd_Test_Assert($new_t="0000-00-00T00:00:00"; "String ISO date loses the time on a null date, giving \""+$new_t+"\"")
			Fnd_Test_Assert($old_t=String($time_h; HH MM SS); "which is why the null date keeps its hand written path, giving \""+$old_t+"\"")
		End if

	End for each

End for each

// Date() and Time() both read an ISO 8601 string, which is what
//   Fnd_Date_ISOtoDate and Fnd_Date_ISOtoTime pick apart by offset.
For each ($date_d; $dates_c)

	If ($date_d#!00-00-00!)

		$new_t:=Fnd_Date_DateAndTimeToISO($date_d; ?00:00:00?)

		Fnd_Test_Assert(Fnd_Date_ISOtoDate($new_t)=Date($new_t); "ISOtoDate differs from Date() at "+$new_t)

		// But only on the complete form. Date() will not read a bare
		//   YYYY-MM-DD at all — it returns the null date — and that is a form
		//   Fnd_Date_ISOtoDate's header promises to accept. So the built-in
		//   cannot replace it.
		Fnd_Test_Assert(Date(Substring($new_t; 1; 10))=!00-00-00!; "Date() should refuse the date-only form of "+$new_t+" and gave "+String(Date(Substring($new_t; 1; 10)); ISO date))
		Fnd_Test_Assert(Fnd_Date_ISOtoDate(Substring($new_t; 1; 10))=$date_d; "the method reads it correctly")

		For each ($time_h; $times_c)
			$new_t:=Fnd_Date_DateAndTimeToISO($date_d; $time_h)

			Fnd_Test_Assert(Fnd_Date_ISOtoDate($new_t)=Date($new_t); "ISOtoDate differs from Date() at "+$new_t)
			Fnd_Test_Assert(Fnd_Date_ISOtoTime($new_t)=Time($new_t); "ISOtoTime differs from Time() at "+$new_t)

		End for each

	End if

End for each

// Where Time() reads what Fnd_Date_ISOtoTime cannot: the module's own stamp.
$result_t:=Fnd_Date_LocalTimestamp
Fnd_Test_Assert(Fnd_Date_ISOtoTime($result_t)=Time($result_t); "the two agree on the module's own stamp: "+String(Fnd_Date_ISOtoTime($result_t); HH MM SS)+" against "+String(Time($result_t); HH MM SS))

// Time() is not a safe swap on its own, though. Given a date with no time in it
//   it reads the digits as hours, minutes and seconds rather than refusing, so
//   a date-only string becomes a time of two thousand hours. The method returns
//   midnight for the same input.
Fnd_Test_Assert(Time("2026-08-14")#?00:00:00?; "Time() reads a bare date as a time rather than refusing it")
Fnd_Test_Assert(Fnd_Date_ISOtoTime("2026-08-14")=?00:00:00?; "the method gives midnight for the same string")

// And a trailing Z makes Time() convert from UTC to local, which shifts the
//   answer by the machine's offset. The method takes the characters as written.
Fnd_Test_Assert(Time("2026-08-14T13:45:30Z")#?13:45:30?; "Time() shifts a Z-suffixed stamp into local time")
Fnd_Test_Assert(Fnd_Date_ISOtoTime("2026-08-14T13:45:30")=?13:45:30?; "the method reads the characters as written")

// Fnd_Date_EndOfMonth by the roll-forward the module already relies on: day 0
//   of the following month is the last day of this one.
For each ($date_d; $dates_c)

	If (($date_d#!00-00-00!) & (Year of($date_d)<9999))
		$other_d:=Fnd_Date_YearMonthDayToDate(Year of($date_d); Month of($date_d)+1; 0)
		Fnd_Test_Assert(Fnd_Date_EndOfMonth($date_d)=$other_d; "EndOfMonth differs from the day-zero form at "+String($date_d; ISO date)+": "+String(Fnd_Date_EndOfMonth($date_d); ISO date)+" against "+String($other_d; ISO date))
	End if

End for each

//MARK:- done

Fnd_Test_End
