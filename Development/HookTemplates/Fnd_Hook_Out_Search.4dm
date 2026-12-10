// ----------------------------------------------------
// Project Method: Fnd_Hook_Out_Search ($table_ptr; $searchText_t) --> Object

// Optional. Called when the user types in an output list's search box, before the fields
//   declared by Fnd_Hook_Out_SearchFields are searched.

// Return an entity selection to display it, or Null to let Foundation search the declared fields.
//   The search covers the whole table. Empty text (a cleared box) arrives too: return Null to show every record. Fnd_Out_SearchDate reads
//   the text as a date, returning !00-00-00! when it is not one.

// Access: Shared

// Parameters:
//   $table_ptr : Pointer : The list's table
//   $searchText_t : Text : The text typed by the user

// Returns:
//   $result_o : Object : An entity selection, or Null to use the declared fields

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $searchText_t : Text)->$result_o : Object

//MARK: Example code
// See https://foundation.open4dshell.com/docs/out

//var $date_d : Date
//Case of 
//	: ($table_ptr=(->[Invoices]))
//		$date_d:=Fnd_Out_SearchDate($searchText_t)
//		If ($date_d#!00-00-00!)
//			$result_o:=ds.Invoices.query("InvoiceDate = :1"; $date_d)
//		Else 
//			$result_o:=ds.Invoices.query("contact.LastName = :1 or contact.FirstName = :1"; $searchText_t+"@")
//		End if 
//End case 

$result_o:=Null  // Null = search the declared fields.

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code
