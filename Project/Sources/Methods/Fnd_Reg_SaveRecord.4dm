//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_SaveRecord (product code)

// Saves the current [Fnd_Reg] record after first setting the Checksum field.
// Assumes the record is loaded in read/write mode.
// Leaves the record loaded.
// Use Fnd_Reg_VerifyRecord to verify the checksum.

// Access: Private

// Parameters: 
//   $secretKey_t : Text : The secret product code

// Returns: Nothing

// Created by Dave Batton on Apr 24, 2005
// Note by Gary Boudreaux on Dec 22, 2008
//   NOTE: does this method need to check for deleted fields?
// Modified by: Walt Nelson (3/16/10) per Barclay Berry 
//  mac string(!1/1/2010!) will return 1/1/10 and on windows it will return 1/1/2010
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($secretKey_t : Text)

var $text_t : Text
var $field_i; $lastFieldNumber_i : Integer
var $field_ptr : Pointer


Fnd_Reg_Init

var $table_ptr; $checksumFld_ptr : Pointer
$table_ptr:=Fnd.Reg.Table_ptr
$checksumFld_ptr:=Fnd.Reg.ChecksumFld_ptr

If (Fnd_Reg_IsActive)  // False without a [Fnd_Reg] table
	// We require the developer to call Fnd_Reg_SetSecretKey first, so <>Fnd_Reg_ProductCode_t should have a value.
	If ($secretKey_t="")
		Fnd_Gen_BugAlert(Current method name; "Fnd_Reg_SetSecretKey must be called before calling any other "+"Foundation Registration routines.")
	End if 
	
	$checksumFld_ptr->:=""  // Clear the existing checksum so it doesn't get re-included in the MD5.
	
	$text_t:=$secretKey_t
	$lastFieldNumber_i:=Fnd_Shell_CommandWrapper("Get last field number"; $table_ptr)
	
	For ($field_i; 1; $lastFieldNumber_i)
		$field_ptr:=Field(Table($table_ptr); $field_i)
		
		Case of 
			: ($field_ptr=($checksumFld_ptr))
				// Don't use this in the calculation.
				
			: (Type($field_ptr->)=Is date)  // Modified by: Walt Nelson (3/16/10)
				$text_t:=$text_t+String(Year of($field_ptr->))+String(Month of($field_ptr->))+String(Day of($field_ptr->))
				//End Modified by: Walt Nelson (3/16/10)
			: (Type($field_ptr->)#Is alpha field)  // We're not using text fields or Booleans.
				$text_t:=$text_t+String($field_ptr->)  // So this works on all other data types.
				
			Else 
				$text_t:=$text_t+$field_ptr->
		End case 
		
	End for 
	
	$checksumFld_ptr->:=Fnd_Text_TextToMD5($text_t)
	
	SAVE RECORD($table_ptr->)
	UNLOAD RECORD($table_ptr->)
	FLUSH CACHE
End if 
