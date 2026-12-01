//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SearchDate (searchText) --> Date

// Reads the text typed in a list's search box as a date. These are understood:
//   a full date in the system's short format or ISO form; the localised words
//   for today and yesterday; a bare number, which is that day of the current
//   month; and a day and month typed in the system's order, such as 4/11 or
//   11/4, which is that day of the current year.

// Access: Shared

// Parameters:
//   $searchText_t : Text : The text typed by the user

// Returns:
//   $date_d : Date : The date, or the blank date !00-00-00! when the text is not one

// Created by Wayne Stewart (Claude) on 2026-11-04
// ----------------------------------------------------

#DECLARE($searchText_t : Text)->$date_d : Date

var $text_t; $dayPosition_t; $monthPosition_t : Text
var $parts_c : Collection
var $day_i; $month_i; $year_i : Integer
var $candidate_d : Date

$date_d:=!00-00-00!
$text_t:=Fnd_Text_Trim($searchText_t)
$year_i:=Year of(Current date)
$month_i:=Month of(Current date)
$day_i:=0

Case of 
	: ($text_t="")
		
	: ($text_t=Fnd_Loc_GetString("Fnd_IO"; "SearchToday"))
		$date_d:=Current date
		
	: ($text_t=Fnd_Loc_GetString("Fnd_IO"; "SearchYesterday"))
		$date_d:=Current date-1
		
	: (Match regex("^[0-9]{1,2}$"; $text_t))
		$day_i:=Num($text_t)
		
	: (Match regex("^[0-9]{1,2}[/.-][0-9]{1,2}$"; $text_t))
		$parts_c:=Split string(Replace string(Replace string($text_t; "."; "/"); "-"; "/"); "/")
		GET SYSTEM FORMAT(Short date day position; $dayPosition_t)
		GET SYSTEM FORMAT(Short date month position; $monthPosition_t)
		If (Num($dayPosition_t)<Num($monthPosition_t))
			$day_i:=Num($parts_c[0])
			$month_i:=Num($parts_c[1])
		Else 
			$month_i:=Num($parts_c[0])
			$day_i:=Num($parts_c[1])
		End if

	: (Match regex("^[0-9]{4}-[0-9]{2}-[0-9]{2}$"; $text_t))
		$date_d:=Date($text_t+"T00:00:00")  // Date() reads ISO only with the time part

	Else
		$date_d:=Date($text_t)
End case 

If ($day_i>0)
	// Add to date rolls an impossible day (31 February) into the next month; keep only a real one
	$candidate_d:=Add to date(!00-00-00!; $year_i; $month_i; $day_i)
	If (Day of($candidate_d)=$day_i) && (Month of($candidate_d)=$month_i)
		$date_d:=$candidate_d
	End if 
End if 
