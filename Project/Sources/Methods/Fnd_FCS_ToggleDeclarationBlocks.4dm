//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_ToggleDeclarationBlocks ({$ellipsis_b {; $suppressAlert_b}}) --> Object

// Switches variadic methods between their two declaration forms.

// Access: Private

// Parameters:
//   $ellipsis_b      : Boolean : True for the modern form
//   $suppressAlert_b : Boolean : True to skip the summary alert (optional)

// Returns:
//   $report_o : Object : { target ; changed : Collection ; alreadyCorrect ; unmarked : Collection }

// Created by Wayne Stewart on 2026-08-09
// ----------------------------------------------------

#DECLARE($ellipsis_b : Boolean; $suppressAlert_b : Boolean)->$report_o : Object

var $begin_t; $end_t; $modern_t; $classic_t : Text
var $method_t; $code_t; $newCode_t; $line_t; $body_t; $ahead_t : Text
var $tab_t : Text
var $lines_c; $out_c : Collection
var $i; $j; $k; $section_i; $numberOfParameters_i : Integer
var $inBlock_b; $hasSections_b; $commented_b; $wantActive_b; $hideAlert_b : Boolean

ARRAY TEXT($paths_at; 0)
ARRAY TEXT($codes_at; 0)

// ----------------------------------------------------

$begin_t:="// ==== BEGIN COMPILER DECLARATION BLOCK"
$end_t:="// ==== END COMPILER DECLARATION BLOCK"
$modern_t:="// ---- 4D 20 R3 and later"
$classic_t:="// ---- 4D 20 R2 and earlier"
$tab_t:=Char(9)

$numberOfParameters_i:=Count parameters

If ($numberOfParameters_i<1)
	var $capabilities_o : Object
	$capabilities_o:=Fnd_FCS_VersionCapabilities
	$ellipsis_b:=$capabilities_o.ellipsis
End if 

If ($numberOfParameters_i<2)
	$hideAlert_b:=False
Else 
	$hideAlert_b:=$suppressAlert_b
End if 

$report_o:=New object
$report_o.target:=($ellipsis_b ? "ellipsis (20 R3+)" : "classic")
$report_o.changed:=New collection
$report_o.alreadyCorrect:=0
$report_o.unmarked:=New collection

If (Is compiled mode)
	$report_o.reason:="method source cannot be changed in compiled mode"
	
Else 
	
	METHOD GET PATHS(Path project method; $paths_at)
	METHOD GET CODE($paths_at; $codes_at)
	
	For ($i; 1; Size of array($paths_at))
		
		$method_t:=$paths_at{$i}
		$code_t:=$codes_at{$i}
		
		If (Position($begin_t; $code_t)>0)
			
			$lines_c:=Split string($code_t; Char(Carriage return))
			$out_c:=New collection
			$inBlock_b:=False
			$hasSections_b:=False
			$commented_b:=False
			$section_i:=0
			
			For ($j; 0; $lines_c.length-1)
				
				$line_t:=$lines_c[$j]
				$body_t:=Fnd_Text_StripSpaces($line_t; 1; " "+$tab_t)
				
				Case of 
						
					: (Position($begin_t; $body_t)=1)
						$inBlock_b:=True
						$section_i:=0
						$out_c.push($line_t)
						
					: (Position($end_t; $body_t)=1)
						$inBlock_b:=False
						$section_i:=0
						$out_c.push($line_t)
						
					: ($inBlock_b && ((Position($modern_t; $body_t)=1) || (Position($classic_t; $body_t)=1)))
						
						$section_i:=((Position($modern_t; $body_t)=1) ? 1 : 2)
						$hasSections_b:=True
						
						// The first non-blank line of the section says whether it
						//   is commented, so re-running the same target is a no-op.
						$commented_b:=False
						$k:=$j+1
						
						While ($k<=($lines_c.length-1))
							$ahead_t:=Fnd_Text_StripSpaces($lines_c[$k]; 1; " "+$tab_t)
							
							Case of 
								: (Position($end_t; $ahead_t)=1)
									$k:=$lines_c.length
									
								: (Position($modern_t; $ahead_t)=1)
									$k:=$lines_c.length
									
								: (Position($classic_t; $ahead_t)=1)
									$k:=$lines_c.length
									
								: ($ahead_t="")
									$k:=$k+1
									
								Else 
									$commented_b:=(Position("//"; $ahead_t)=1)
									$k:=$lines_c.length
							End case 
							
						End while 
						
						$out_c.push($line_t)
						
					: ($inBlock_b && ($section_i>0))
						
						$wantActive_b:=(($section_i=1)=$ellipsis_b)
						
						Case of 
							: ($wantActive_b && $commented_b)
								$out_c.push(Substring($body_t; 3))
								
							: (Not($wantActive_b) && Not($commented_b))
								$out_c.push("//"+$body_t)
								
							Else 
								// Already in the wanted state.
								$out_c.push($body_t)
						End case 
						
					Else 
						$out_c.push($line_t)
						
				End case 
				
			End for 
			
			If ($hasSections_b)
				$newCode_t:=$out_c.join(Char(Carriage return))
				
				If ($newCode_t=$code_t)
					$report_o.alreadyCorrect:=$report_o.alreadyCorrect+1
				Else 
					METHOD SET CODE($method_t; $newCode_t)
					$report_o.changed.push($method_t)
				End if 
				
			Else 
				// The old shape, one line per form. Left exactly as found.
				$report_o.unmarked.push($method_t)
			End if 
			
		End if 
		
	End for 
	
End if 

If (Not($hideAlert_b))
	ALERT(Current method name+Char(Carriage return)+"Target: "+$report_o.target\
		+Char(Carriage return)+"Changed: "+String($report_o.changed.length)\
		+Char(Carriage return)+"Already correct: "+String($report_o.alreadyCorrect)\
		+Char(Carriage return)+"Unmarked (skipped): "+String($report_o.unmarked.length))
End if 
