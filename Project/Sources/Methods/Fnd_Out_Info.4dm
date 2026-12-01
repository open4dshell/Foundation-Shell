//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_Info (label) --> Text

// Returns requested information.  See the Fnd_Gen_ComponentInfo method
//   for more information.

// Responds to:
//  • version - what version.
//  • name - the name of the module.
//  • state - Is Fnd_Out active for THIS process? (active/inactive)
//  • highlighted - the number of records highlighted in the listbox.
//  • inSelection - the number of records displayed in the listbox.
//  • inTable - the number of records in the table.

// Numeric codes:
//   -1 : Fnd_Out is not active in this process
//   -2 : Called oustde the context of the Fnd_Out form
//   -3 : Called in the Fnd_Out form, but object not yet initialised/touched (most likely On Load Form Event). 

// Access: Shared

// Parameters: 
//   $request_t : Text : Info desired

// Returns: 
//   $reply_t : Text : Response (convert to string for numbers)

// Created by Dave Batton on Nov 19, 2005

// Wayne Stewart 2026-04-26: Extra responses for entity selction based list boxes
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($request_t : Text)->$reply_t : Text

Fnd_Out_Init

Case of 
	: ($request_t="version")
		$reply_t:="6.0"
		
	: ($request_t="name")
		$reply_t:="Foundation Output"
		
	: ($request_t="state")
		If (Fnd.out.active)
			$reply_t:="active"
		Else 
			$reply_t:="inactive"
		End if 
		
	: ($request_t="highlighted")  // Returns the number of records in the "UserSet".
		If (Fnd.out.active)  // We are active
			
			Case of 
				: (Form=Null)  // not yet in the form
					$reply_t:="-2"
					
				: (Form.selectedItems#Null)  // A selection has been made
					$reply_t:=String(Form.selectedItems.length)
					
				Else 
					$reply_t:="-3"  // NOthing selected (eg. in On Load phase)
			End case 
			
		Else 
			$reply_t:="-1"  // -1 indicates not using Fnd_Out
		End if 
		
	: ($request_t="inSelection")  // Returns the number of records in the "UserSet".
		If (Fnd.out.active)  // We are active
			
			Case of 
				: (Form=Null)  // not yet in the form
					$reply_t:="-2"
					
				: (Form.listData#Null)  // A selection exists
					$reply_t:=String(Form.listData.length)
					
				Else 
					$reply_t:="-3"  // Empty Selection (eg. in On Load phase), I don't this can happen
					
			End case 
			
		Else 
			$reply_t:="-1"  // -1 indicates not using Fnd_Out
		End if 
		
	: ($request_t="inTable")  // Returns the number of records in the "UserSet".
		If (Fnd.out.active)  // We are active
			
			Case of 
				: (Form=Null)  // not yet in the form
					$reply_t:="-2"
					
				: (Form.tableNum#Null)  // Table is defined
					$reply_t:=String(ds[Table name(Form.tableNum)].all().length)
					
				Else 
					$reply_t:="-3"  // Incorrect Table number (once again, I don't think you can get here)
					
			End case 
			
		Else 
			$reply_t:="-1"  // -1 indicates not using Fnd_Out
		End if 
		
		
	Else 
		$reply_t:="Fnd_LabelNotRecognized"
End case 

