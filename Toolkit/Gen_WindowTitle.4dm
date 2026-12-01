//%attributes = {"invisible":true,"lang":"en"}
// ----------------------------------------------------
// Project Method: Gen_WindowTitle --> Text

// Returns the window title for the current input form record. Can be called before or after the window has been opened.

// Parameters: None

// Returns:
//   $0 : Text : The window title to use

// Created by Dave Batton on Mar 9, 2006
// Genericised for reuse: the per-table overrides are commented out as examples.
// ----------------------------------------------------

#DECLARE()->$windowTitle_t : Text


var $table_ptr : Pointer
var $space_i; $maxTitleLength_i : Integer

$table_ptr:=Fnd_Gen_CurrentTable

$windowTitle_t:=Fnd_VS_TableName($table_ptr)
$maxTitleLength_i:=80

Case of 
	: (Fnd_Gen_CurrentFormType=Fnd_Gen_InputForm)
		If ((Is new record($table_ptr->)) | ((Record number($table_ptr->)=No current record)))
			$windowTitle_t:=$windowTitle_t+": New Record"
		Else 
			Case of 
					//  Add a branch per table whose title needs more than its Name field:
					//  a join table with no Name of its own, or one where the parent's name
					//  identifies the record better than the row's own field does.
					//: ($table_ptr=(->[Invoices]))  // Override for some specific tables
					// RELATE ONE([Invoices]Contact_ID)
					// $windowTitle_t:=$windowTitle_t+": "+String([Invoices]InvoiceNumber)+" - "+[Contacts]Company

				Else 
					$windowTitle_t:=$windowTitle_t+": "+(Gen_GetFieldPtr_Name($table_ptr))->
			End case 

		End if 
End case 

If (Length($windowTitle_t)>$maxTitleLength_i)
	$windowTitle_t:=Substring($windowTitle_t; 1; $maxTitleLength_i)
	$space_i:=Fnd_Gen_PositionR(" "; $windowTitle_t)  // Find the second last word
	If ($space_i>0)
		$windowTitle_t:=Substring($windowTitle_t; 1; $space_i-1)+"…"
	End if 
End if 
