//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Data","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Data_EmailAddressError (email address{; ->description}) --> Longint

// Checks Email address and returns an error number if the email address doesn't have a valid format.

// Pass a pointer to a text variable as the second parameter to receive a
//   description of the problem. It is empty when the address is valid.

// ```
//   $error_i:=Fnd_Data_EmailAddressError("john smith@here.com"; ->$why_t)
//   //  1, and $why_t is "There is a space in the address."
// ```

// Access: Shared

// Parameters:
//   $inEmailAddress_t : Text : The email address to check
//   $inDescription_ptr : Pointer : Gets a description of the problem (optional)

// Returns:
//   $errorNumber_i : Longint : Error number (0=valid format, 1=invalid format)

// Based on code posted to the 4D NUG by Owen Watson<owen.watson@paradise.net.nz>.
// Created by Dave Batton on Apr 28, 2004
// Modified by Dave Batton on Oct 1, 2004
//   Changed the variable names to follow the Foundation naming conventions.
//   No longer returns an error if the email address is blank.
//   Now checks to make sure there's a period in the domain name.
// Modified by Gary Boudreaux on Dec 21, 2008
//   Explained return value description in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inEmailAddress_t : Text; $inDescription_ptr : Pointer)->$errorNumber_i : Integer

var $atPosition_i; $position_i; $ascii_i; $startPosition_i; $endPosition_i : Integer
var $errorDescription_t; $emailAddress_t; $mailbox_t; $domain_t; $domainErrorDescription_t; $mailboxErrorDescription_t : Text
var $mailboxOK_b; $domainOK_b; $addressOK_b : Boolean

Fnd_Data_Init

$emailAddress_t:=$inEmailAddress_t

$errorDescription_t:=""
$mailboxOK_b:=False
$domainOK_b:=False
$addressOK_b:=True

$startPosition_i:=Position("<"; $emailAddress_t)
$endPosition_i:=Position(">"; $emailAddress_t)
If (($startPosition_i>0) & ($endPosition_i>$startPosition_i))
	$emailAddress_t:=Substring($emailAddress_t; $startPosition_i+1; ($endPosition_i-$startPosition_i-1))
End if 

If ($emailAddress_t#"")
	$atPosition_i:=Position("@"; $emailAddress_t)
	If ($atPosition_i>0)
		$mailbox_t:=Substring($emailAddress_t; 1; $atPosition_i-1)
		$domain_t:=Substring($emailAddress_t; $atPosition_i+1)
		If (($mailbox_t#"") & ($domain_t#""))
			For ($position_i; 1; Length($domain_t))
				$ascii_i:=Character code($domain_t[[$position_i]])
				//Check for < > ( ) [ ] \ , ; : " @ % control chars and hi-ascii chars.
				If ((($ascii_i>=65) & ($ascii_i<=90)) | (($ascii_i>=97) & ($ascii_i<=122)) | (($ascii_i>=48) & ($ascii_i<=57)) | (($ascii_i>=45) & ($ascii_i<=46)))
					$domainOK_b:=True
				Else 
					$domainErrorDescription_t:="The '"+Char($ascii_i)+"' character isn't allowed."
					Case of 
						: ($ascii_i=32)  //space
							$domainErrorDescription_t:="There is a space in the address."
						: ($ascii_i<32)  //cntrl char
							$domainErrorDescription_t:="There is an invisible character (ASCII "+String($ascii_i)+") in the address."
					End case 
					$position_i:=Length($domain_t)
					$domainOK_b:=False
				End if 
			End for 
			For ($position_i; 1; Length($mailbox_t))
				$ascii_i:=Character code($mailbox_t[[$position_i]])
				//now checks for < > ( ) [ ] \ , ; : " @ % control chars and hi-ascii chars
				If ((($ascii_i<33) | ($ascii_i>126)) | ($ascii_i=60) | ($ascii_i=62) | ($ascii_i=40) | ($ascii_i=41) | ($ascii_i=91) | ($ascii_i=93) | ($ascii_i=92) | ($ascii_i=44) | ($ascii_i=59) | ($ascii_i=58) | ($ascii_i=34) | ($ascii_i=64) | ($ascii_i=37))
					$mailboxOK_b:=False
					$mailboxErrorDescription_t:="The '"+Char($ascii_i)+"' character isn't allowed."
					Case of 
						: ($ascii_i=32)  //space
							$mailboxErrorDescription_t:="There is a space in the address."
						: ($ascii_i<32)  //cntrl char
							$mailboxErrorDescription_t:="There is an invisible character (ASCII "+String($ascii_i)+") in the address."
					End case 
					$position_i:=Length($mailbox_t)
				Else 
					$mailboxOK_b:=True
				End if 
			End for 
			
			$addressOK_b:=False
			Case of 
				: (Not($mailboxOK_b))  //mailbox name malformed
					$errorDescription_t:=$mailboxErrorDescription_t
				: (Not($domainOK_b))  //domain name malformed
					$errorDescription_t:=$domainErrorDescription_t
				: (Position("."; $domain_t)=0)  //two sequential periods in address
					$errorDescription_t:="A period is required in the domain."
				: (Position(".."; $emailAddress_t)>0)  //two sequential periods in address
					$errorDescription_t:="Two periods together are not allowed."
				: (($mailbox_t[[1]]=".") | ($mailbox_t[[Length($mailbox_t)]]=".") | ($domain_t[[1]]=".") | ($domain_t[[Length($domain_t)]]="."))  //mailbox or domain starts or ends with a period
					$errorDescription_t:="Periods are not allowed at beginning or end of mailbox or domain."
				Else 
					$addressOK_b:=True
			End case 
		Else 
			$addressOK_b:=False
			$errorDescription_t:="The address needs text on both sides of the @ sign."
		End if 
	Else 
		$addressOK_b:=False
		$errorDescription_t:="The address is missing the @ sign."
	End if 
End if 

If ($addressOK_b)
	$errorNumber_i:=0
	$errorDescription_t:=""
Else 
	$errorNumber_i:=1
End if 

If ((Count parameters>=2) & ($inDescription_ptr#Null))
	$inDescription_ptr->:=$errorDescription_t
End if 
