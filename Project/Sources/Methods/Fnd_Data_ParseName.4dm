//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Data","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Data_ParseName (name{; ->first name{; ->last name{; ->middle initial}}}) --> Object

// Attempts to split a person's full name into separate parts.
// Drops titles such as Mr. Mrs. Jr., Sr., M.D., etc.

// The parts are returned as an object, and also written through any pointers
//   that are passed. Every pointer is optional.

// ```
//   $name_o:=Fnd_Data_ParseName("Dr. John Q. Smith")
//   //  {first: "John"; last: "Smith"; middleInitial: "Q"}

//   Fnd_Data_ParseName("Dr. John Q. Smith"; ->$first_t; ->$last_t; ->$initial_t)
// ```

// Access: Shared

// Parameters:
//   $inFullName_t : Text : The name to parse
//   $firstName_ptr : Pointer : Gets the first name (optional)
//   $lastName_ptr : Pointer : Gets the last name (optional)
//   $middleInitial_ptr : Pointer : Gets the middle initial (optional)

// Returns:
//   $name_o : Object : The parts, as first, last and middleInitial

// Created by Dave Batton on May 12, 2004
// Modified by Gary Boudreaux on Dec 21, 2008
//   Removed extraneous return parameter description in header
//   Corrected method name in first line of header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inFullName_t : Text; $firstName_ptr : Pointer; $lastName_ptr : Pointer; $middleInitial_ptr : Pointer)->$name_o : Object

var $fullName_t; $firstName_t; $lastName_t; $middleInitial_t; $title_t : Text
var $spacePosition_i : Integer

Fnd_Data_Init

$fullName_t:=$inFullName_t

//MARK:- remove titles like Mr., Dr., etc.

$fullName_t:=" "+$fullName_t+" "

For each ($title_t; Storage.Fnd.Data.nameTitles)
	$fullName_t:=Replace string($fullName_t; $title_t; " ")
	$fullName_t:=Replace string($fullName_t; Replace string($title_t; "."; ""); " ")  // Again, without periods.
	
End for each 

// Now remove any periods that were orphaned.
$fullName_t:=Replace string($fullName_t; " . "; "")

// Get rid of all of the extraneous spaces we've created.
$fullName_t:=Fnd_Text_StripSpaces($fullName_t; 1+2+4)  // Remove leading, trailing, and double spaces.

//MARK:- split on the last space

// Find the last space character. This is the start of the last name (we hope).
$spacePosition_i:=Fnd_Gen_PositionR(" "; $fullName_t)

$firstName_t:=Substring($fullName_t; 1; $spacePosition_i-1)
$lastName_t:=Substring($fullName_t; $spacePosition_i+1)

// If there's a period at the end of the first name, remove it.
If ($firstName_t="@.")
	$firstName_t:=Substring($firstName_t; 1; Length($firstName_t)-1)
	
End if 

// If there's a letter by itself at the end of the first name, get it, then remove it.
If ((Length($firstName_t)>=2) & (Substring($firstName_t; Length($firstName_t)-1; 1)=" "))
	$middleInitial_t:=$firstName_t[[Length($firstName_t)]]
	$firstName_t:=Substring($firstName_t; 1; Length($firstName_t)-2)
	
Else 
	$middleInitial_t:=""
	
End if 

//MARK:- hand the parts back

$name_o:=New object(\
"first"; $firstName_t; \
"last"; $lastName_t; \
"middleInitial"; $middleInitial_t)

If ((Count parameters>=2) & ($firstName_ptr#Null))
	$firstName_ptr->:=$firstName_t
	
End if 

If ((Count parameters>=3) & ($lastName_ptr#Null))
	$lastName_ptr->:=$lastName_t
	
End if 

If ((Count parameters>=4) & ($middleInitial_ptr#Null))
	$middleInitial_ptr->:=$middleInitial_t
	
End if 
