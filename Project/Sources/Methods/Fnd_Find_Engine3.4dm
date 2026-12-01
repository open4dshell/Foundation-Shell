//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Find_Engine3 ("Query" or "Query Selection"; ->field; operator)

// Adds a query to the built search.
// Exactly the same as Fnd_Find_Engine2, but with "|" operators.

// Access: Shared

// Parameters: 
//   $searchScope_t : Text : Either "Query" or "Query Selection"
//   $field_ptr : Pointer : A pointer to the field to search
//   $operator_t : Text : The operator code to use

// Returns: Nothing

// Created by Dave Batton on Jul 21, 2003
// Modified by Dave Batton on Jun 1, 2005
//   Fixed a bad case test value. It was unable to search the selection for a Boolean set to False.
//Line 70 - Modified by wwn on 07/26/09
//Fnd_Gen_BugAlert ("Fnd_Find_Engine2";"An unexpected operator ("+$operator_t+") was encountered.")
//Engine2 should be Engine3
// Modified by Ed Heckman, October 27, 2015

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($searchScope_t : Text; $field_ptr : Pointer; $operator_t : Text)

var $wildCard_t; $searchText_t : Text
var $fieldType_t : Integer
var $table_ptr : Pointer

$table_ptr:=Fnd.Find.Table_ptr
$searchText_t:=Fnd.Find.SearchString_t

$fieldType_t:=Type($field_ptr->)
$wildCard_t:=Num($searchText_t#"")*"@"

If ($searchScope_t="Query")
	Case of 
		: ($operator_t="SW")
			QUERY($table_ptr->;  | ; $field_ptr->=$searchText_t+$wildCard_t; *)
		: ($operator_t="EW")
			QUERY($table_ptr->;  | ; $field_ptr->=$wildCard_t+$searchText_t; *)
		: ($operator_t="C")
			QUERY($table_ptr->;  | ; $field_ptr->=$wildCard_t+$searchText_t+$wildCard_t; *)
		: ($operator_t="DC")
			QUERY($table_ptr->;  | ; $field_ptr->#$wildCard_t+$searchText_t+$wildCard_t; *)
		: ($operator_t="=")
			QUERY($table_ptr->;  | ; $field_ptr->=$searchText_t; *)
		: ($operator_t=">")
			QUERY($table_ptr->;  | ; $field_ptr->>$searchText_t; *)
		: ($operator_t="<")
			QUERY($table_ptr->;  | ; $field_ptr-><$searchText_t; *)
		: ($operator_t="#")
			QUERY($table_ptr->;  | ; $field_ptr->#$searchText_t; *)
		: ($operator_t="N>")
			QUERY($table_ptr->;  | ; $field_ptr->>(Num($searchText_t)); *)
		: ($operator_t="N<")
			QUERY($table_ptr->;  | ; $field_ptr-><(Num($searchText_t)); *)
		: ($operator_t="N>=")
			QUERY($table_ptr->;  | ; $field_ptr->>=(Num($searchText_t)); *)
		: ($operator_t="N<=")
			QUERY($table_ptr->;  | ; $field_ptr-><=(Num($searchText_t)); *)
		: ($operator_t="N=")
			QUERY($table_ptr->;  | ; $field_ptr->=(Num($searchText_t)); *)
		: ($operator_t="N#")
			QUERY($table_ptr->;  | ; $field_ptr->#(Num($searchText_t)); *)
		: ($operator_t="T")
			QUERY($table_ptr->;  | ; $field_ptr->=True; *)
		: ($operator_t="F")
			QUERY($table_ptr->;  | ; $field_ptr->=False; *)
		Else 
			Fnd_Gen_BugAlert("Fnd_Find_Engine3"; "An unexpected operator ("+$operator_t+") was encountered.")  // wwn on 07/26/09
	End case 
	
Else 
	Case of 
		: ($operator_t="SW")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr->=($searchText_t+$wildCard_t); *)
		: ($operator_t="EW")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr->=($wildCard_t+$searchText_t); *)
		: ($operator_t="C")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr->=($wildCard_t+$searchText_t+$wildCard_t); *)
		: ($operator_t="DC")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr->#($wildCard_t+$searchText_t+$wildCard_t); *)
		: ($operator_t="=")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr->=$searchText_t; *)
		: ($operator_t=">")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr->>$searchText_t; *)
		: ($operator_t="<")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr-><$searchText_t; *)
		: ($operator_t="#")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr->#$searchText_t; *)
		: ($operator_t="N>")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr->>(Num($searchText_t)); *)
		: ($operator_t="N<")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr-><(Num($searchText_t)); *)
		: ($operator_t="N>=")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr->>=(Num($searchText_t)); *)
		: ($operator_t="N<=")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr-><=(Num($searchText_t)); *)
		: ($operator_t="N=")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr->=(Num($searchText_t)); *)
		: ($operator_t="N#")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr->#(Num($searchText_t)); *)
		: ($operator_t="T")
			QUERY SELECTION($table_ptr->;  | ; $field_ptr->=True; *)
		: ($operator_t="F")  // DB050631 - Changed the "T" to and "F".
			QUERY SELECTION($table_ptr->;  | ; $field_ptr->=False; *)
		Else 
			Fnd_Gen_BugAlert("Fnd_Find_Engine3"; "An unexpected operator ("+$operator_t+") was encountered.")
	End case 
End if 