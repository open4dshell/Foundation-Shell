//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_ToggleTypingBlock ({$commentOut_b : Boolean {; $suppressAlert_b : Boolean}}) --> Object

// Comments or uncomments the parameter typing block in
//   Compiler_Fnd_MethodParameters.

// Direct typing rejects C_XX(MethodName; $1) entries outright — 788 errors
//   measured on 2026-08-08 — while the lower compilation paths require them.
//   The same source therefore has to carry the block in one state or the
//   other, so it is wrapped in /* */ rather than deleted, and this method
//   moves it between the two.

// The block is found by its delimiters, not by line number:
//   // ==== BEGIN COMPILER TYPING BLOCK …
//   // ==== END COMPILER TYPING BLOCK ====
// The wrapper lines live inside them. Both states are idempotent, and the
//   method is written only when the text actually changed.

// With no parameter the target state comes from the running 4D: a version
//   with Direct typing (20 R4 and later) wants the block commented out.

// Modelled on OTr_z_Comment_Uncomment_OT_Code from the ObjectTools project.

// Access: Private

// Parameters:
//   $commentOut_b    : Boolean : True to comment the block out, False to restore it (optional)
//   $suppressAlert_b : Boolean : True to skip the summary alert (optional)

// Returns:
//   $report_o : Object : { changed ; state ; reason }

// Created by Wayne Stewart on 2026-08-09
// ----------------------------------------------------

#DECLARE($commentOut_b : Boolean; $suppressAlert_b : Boolean)->$report_o : Object

var $method_t; $code_t; $newCode_t; $trimmed_t : Text
var $begin_t; $end_t : Text
var $lines_c; $out_c : Collection
var $i; $beginAt_i; $endAt_i; $openAt_i; $closeAt_i : Integer
var $hideAlert_b; $isCommented_b : Boolean

$method_t:="Compiler_Fnd_MethodParameters"
$begin_t:="// ==== BEGIN COMPILER TYPING BLOCK"
$end_t:="// ==== END COMPILER TYPING BLOCK"

$report_o:=New object
$report_o.changed:=False
$report_o.reason:=""

If (Count parameters<1)
	// The version decides on its own. Tested on 21 R4 across all four
	//   compilation paths with the block commented: every one compiled, so
	//   #DECLARE alone satisfies any 4D that has Direct typing.
	var $capabilities_o : Object
	$capabilities_o:=Fnd_FCS_VersionCapabilities
	$commentOut_b:=$capabilities_o.directTyping
End if 

If (Count parameters<2)
	$hideAlert_b:=False
Else 
	$hideAlert_b:=$suppressAlert_b
End if 

$report_o.state:=($commentOut_b ? "commented" : "active")

If (Is compiled mode)
	$report_o.reason:="method source cannot be changed in compiled mode"
	
Else 
	
	METHOD GET CODE($method_t; $code_t)
	$lines_c:=Split string($code_t; Char(Carriage return))
	
	$beginAt_i:=-1
	$endAt_i:=-1
	
	For ($i; 0; $lines_c.length-1)
		
		$trimmed_t:=Fnd_Text_StripSpaces($lines_c[$i])
		
		If (($beginAt_i<0) && (Position($begin_t; $trimmed_t)=1))
			$beginAt_i:=$i
		End if 
		
		If (($endAt_i<0) && (Position($end_t; $trimmed_t)=1))
			$endAt_i:=$i
		End if 
		
	End for 
	
	Case of 
			
		: (($beginAt_i<0) || ($endAt_i<0))
			$report_o.reason:="the block delimiters were not found in "+$method_t
			
		: ($endAt_i<$beginAt_i)
			$report_o.reason:="the END delimiter precedes the BEGIN delimiter"
			
		Else 
			
			// The wrapper lines, if present, are the first and last non-blank
			//   lines inside the delimiters.
			$openAt_i:=-1
			$closeAt_i:=-1
			
			For ($i; $beginAt_i+1; $endAt_i-1)
				
				$trimmed_t:=Fnd_Text_StripSpaces($lines_c[$i])
				
				If ($trimmed_t#"")
					
					If ($openAt_i<0)
						$openAt_i:=$i
					End if 
					
					$closeAt_i:=$i
					
				End if 
				
			End for 
			
			$isCommented_b:=False
			
			If ($openAt_i>=0)
				$isCommented_b:=((Fnd_Text_StripSpaces($lines_c[$openAt_i])="/*") && (Fnd_Text_StripSpaces($lines_c[$closeAt_i])="*/"))
			End if 
			
			If ($isCommented_b=$commentOut_b)
				$report_o.reason:="already "+$report_o.state
				
			Else 
				
				$out_c:=New collection
				
				For ($i; 0; $lines_c.length-1)
					
					Case of 
							
						: ($commentOut_b && ($i=$beginAt_i))
							$out_c.push($lines_c[$i])
							$out_c.push("/*")
							
						: ($commentOut_b && ($i=$endAt_i))
							$out_c.push("*/")
							$out_c.push($lines_c[$i])
							
						: (Not($commentOut_b) && (($i=$openAt_i) || ($i=$closeAt_i)))
							// Drop the wrapper line.
							
						Else 
							$out_c.push($lines_c[$i])
							
					End case 
					
				End for 
				
				$newCode_t:=$out_c.join(Char(Carriage return))
				
				If ($newCode_t=$code_t)
					$report_o.reason:="no change was needed"
					
				Else 
					METHOD SET CODE($method_t; $newCode_t)
					$report_o.changed:=True
					$report_o.reason:=$method_t+" is now "+$report_o.state
					
				End if 
				
			End if 
			
	End case 
	
End if 

If (Not($hideAlert_b))
	ALERT(Current method name+Char(Carriage return)+$report_o.reason)
End if 
