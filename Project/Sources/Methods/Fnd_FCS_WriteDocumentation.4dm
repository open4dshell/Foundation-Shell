//%attributes = {"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_WriteDocumentation {($options_v : Variant {; $ToolTip_b : Boolean {; $excludePrivate_b : Boolean {; $silent_b : Boolean {; $inline_b : Boolean}}}})}

// Hosts call this through Fnd_Dev_WriteDocumentation.

// This method will create documentation comments
//   it is based on the assumption that you format your
//   method header comments in the same manner as Foundation.
//   Called from a host, it documents the host's methods, in the host's
//   Documentation/Methods folder.
// The first parameter takes either form. An object bearing the options is the
//   clearer call and the one the scheduler sends:
//       Fnd_FCS_WriteDocumentation({methodName: "Fnd_Art"; silent: True; inline: True})
//   Its properties are methodName, tooltip, excludePrivate, silent and inline;
//   any left out take the defaults below. The positional form still works, so
//   existing callers are unaffected:
//       Fnd_FCS_WriteDocumentation(""; True; True)

// The method name, by either route:
//       (a) "" - All methods (or don't pass any parameters)
//       (b) "Prefix" - Only methods which match a prefix (Eg. Fnd_Art)
//       (c) "Specific method name" - write comments for that method

// tooltip        - default True. Named as though it generates the tooltip; it
//                  governs whether the leading <!-- --> block is written at all,
//                  so False strips it from every file it touches.
// excludePrivate - default False. True: exclude Private methods and shared aaa… methods
// silent         - default False. True: don't show a final "Finished" alert
// inline         - default False. True: run in the calling process rather than
//                  spawning. Use in headless/CI contexts.

// Access: Private

// Parameters:
//   $options_v : Variant : An options object, or the method name / prefix as text
//   $ToolTip_b : Boolean : Positional form only - write the tooltip block (optional)
//   $excludePrivate_b : Boolean : Positional form only - exclude Private methods and shared aaa… methods (optional)
//   $silent_b : Boolean : Positional form only - suppress the Finished alert (optional)
//   $inline_b : Boolean : Positional form only - run in the calling process (optional)

// Created by Wayne Stewart
// Wayne Stewart, 2021-08-11 - Tooltip will now show the parameters
// Wayne Stewart, 2026-03-29 - Swapped method to #DECLARE and added optional silent flag.
// Wayne Stewart, 2026-03-30 - Improved markdown output formatting
//       (paragraph spacing, parameter/return tables, and no-parameter display).
// Wayne Stewart, 2026-04-21 - Added $inline_b parameter for headless/CI use.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($options_v : Variant; $ToolTip_b : Boolean; $excludePrivate_b : Boolean; $silent_b : Boolean; $inline_b : Boolean)

var $MethodName_t : Text
var $options_o : Object
var $allMethods_c; $parts_c; $stale_c; $pages_c : Collection
var $pages_folder : 4D.Folder
var $page_file : 4D.File

var $Attributes_t; $callSyntax_t; $CR; $FirstChars_t; $lastChar_t; $alert_t; $MethodCode_t; \
$nextline_t; $parameterBlock_t; $parameterline_t; \
$processName_t; $Space; $callSyntaxParameters_t; $documentationPath_t; $returnsBlock_t; $displayMethodName_t; $tooltipComment_t; $currentParagraph_t; $line_t; $trimmedLine_t; $digits_t; $paramName_t; $paramType_t; $paramDesc_t; $firstChar_t : Text
var $isNumbered_b; $isDeclareStyle_b; $inCodeBlock_b; $launchInline_b : Boolean
var $CurrentMethod_i; $line_i; $lineEnd_i; $nextLine_i; $numberofLines_i; $NumberOfMethods_i; \
$parameterBlock_i; $Position_i; $ProcessID_i; $returns_i; $StackSize_i; $commentLineCount_i; $commentLine_i; $lastUnderscore_i : Integer
var $Attributes_o; $lineInfo_o : Object

ARRAY TEXT($MethodCode_at; 0)
ARRAY TEXT($methodLines_at; 0)
ARRAY TEXT($MethodNames_at; 0)
ARRAY TEXT($commentLines_at; 0)
ARRAY TEXT($formattedCommentLines_at; 0)

$processName_t:="$WriteDocumentation"
$StackSize_i:=Fnd_Gen_DefaultStackSize

var $launchMethodName_t : Text
var $launchToolTip_b; $launchExcludePrivate_b; $launchSilent_b : Boolean
var $numberOfParameters_i : Integer

$numberOfParameters_i:=Count parameters

// The first parameter carries either the method name, as it always did, or an
//   object bearing every option. The object form is what the scheduler sends,
//   because five positional parameters ending in four booleans is a miscount
//   waiting to happen.
If (Value type($options_v)=Is object)
	$options_o:=$options_v
	
Else 
	$options_o:=New object
	
	If (Value type($options_v)=Is text)
		$options_o.methodName:=$options_v
	End if 
	
	If ($numberOfParameters_i>=2)
		$options_o.tooltip:=$ToolTip_b
	End if 
	
	If ($numberOfParameters_i>=3)
		$options_o.excludePrivate:=$excludePrivate_b
	End if 
	
	If ($numberOfParameters_i>=4)
		$options_o.silent:=$silent_b
	End if 
	
	If ($numberOfParameters_i>=5)
		$options_o.inline:=$inline_b
	End if 
	
End if 

$launchMethodName_t:=""
If ($options_o.methodName#Null)
	$launchMethodName_t:=$options_o.methodName
End if 

// True, and deliberately so: the flag reads as "generate a tooltip" but acts
//   as "keep the tooltip", and False strips the <!-- --> block from every file.
$launchToolTip_b:=True
If ($options_o.tooltip#Null)
	$launchToolTip_b:=$options_o.tooltip
End if 

$launchExcludePrivate_b:=False
If ($options_o.excludePrivate#Null)
	$launchExcludePrivate_b:=$options_o.excludePrivate
End if 

$launchSilent_b:=False
If ($options_o.silent#Null)
	$launchSilent_b:=$options_o.silent
End if 

$launchInline_b:=False
If ($options_o.inline#Null)
	$launchInline_b:=$options_o.inline
End if 

// The body below reads the parameters directly, so the resolved values have to
//   land back on them — all five, and silent above all. The body gates its
//   closing ALERT on $silent_b, so a resolved silent that never reaches it puts
//   a modal dialog up in whatever process is running, which is how a headless
//   run hangs and holds the named process against every request after it.
$MethodName_t:=$launchMethodName_t
$ToolTip_b:=$launchToolTip_b
$excludePrivate_b:=$launchExcludePrivate_b
$silent_b:=$launchSilent_b
$inline_b:=$launchInline_b


If (Current process name=$processName_t) | ($launchInline_b)
	
	If ($launchInline_b & $excludePrivate_b)  // The launcher clears the folder before spawning; run inline, we clear it here
		$documentationPath_t:=Get 4D folder(Database folder; *)+"Documentation"+Folder separator+"Methods"+Folder separator
		If (Test path name($documentationPath_t)=Is a folder)
			DELETE FOLDER($documentationPath_t; Delete with contents)
		End if 
		CREATE FOLDER($documentationPath_t)
	End if 
	
	$CR:=Char(Carriage return)
	$Space:=" "
	
	METHOD GET PATHS(Path project method; $MethodNames_at; *)
	
	
	
	If (Length($MethodName_t)>0)  //  A method name or prefix has been specified
		
		$NumberOfMethods_i:=Count in array($MethodNames_at; $MethodName_t)
		
		If ($NumberOfMethods_i=1)  // exactly one match (use this specific method)
			ARRAY TEXT($MethodNames_at; 0)  // Empty the array
			APPEND TO ARRAY($MethodNames_at; $MethodName_t)
		Else 
			
			$NumberOfMethods_i:=Size of array($MethodNames_at)
			For ($CurrentMethod_i; $NumberOfMethods_i; 1; -1)  // Go Backwards
				If ($MethodNames_at{$CurrentMethod_i}=($MethodName_t+"@"))
				Else 
					DELETE FROM ARRAY($MethodNames_at; $CurrentMethod_i)
				End if 
				
			End for 
			
		End if 
		
	End if 
	
	$NumberOfMethods_i:=Size of array($MethodNames_at)
	
	METHOD GET CODE($MethodNames_at; $MethodCode_at; *)
	
	ARRAY TEXT($MethodComments_at; $NumberOfMethods_i)
	
	For ($CurrentMethod_i; 1; $NumberOfMethods_i)
		
		$MethodName_t:=$MethodNames_at{$CurrentMethod_i}
		
		$MethodCode_t:=$MethodCode_at{$CurrentMethod_i}
		
		TEXT TO ARRAY($MethodCode_t; $methodLines_at; MAXTEXTLENBEFOREV11; "Courier"; 9)
		
		// Delete the first line of code
		DELETE FROM ARRAY($methodLines_at; 1; 1)  // attributes line
		// Remove the attributes line from the text as well
		$Position_i:=Position($CR; $MethodCode_t)
		If ($Position_i>0)
			$MethodCode_t:=Substring($MethodCode_t; $Position_i+1)
		End if 
		
		// Delete the actual code.
		// Search for "// Created by" anchored to a line start (preceded by CR) to
		// avoid false matches on prose containing "created by" mid-sentence
		// (e.g. "previously created by OTr_ObjectToBLOB").
		$Position_i:=Position($CR+"// Created by"; $MethodCode_t)
		If ($Position_i>0)
			// Match includes the leading CR; keep everything before that CR.
			$MethodCode_t:=Substring($MethodCode_t; 1; $Position_i-1)
		Else 
			// No CR-anchored match — try from position 1 (header starts immediately)
			$Position_i:=Position("// Created by"; $MethodCode_t)
			If ($Position_i>0)
				$MethodCode_t:=Substring($MethodCode_t; 1; $Position_i-1)
			End if 
			// If still 0, no "Created by" line exists — leave $MethodCode_t intact
		End if 
		// Find the "// Created by" line anchored to line start (not mid-sentence)
		$line_i:=Find in array($methodLines_at; "// Created by@")
		If ($line_i<1)
			$line_i:=Find in array($methodLines_at; "//  Created by@")  // two-space variant
		End if 
		If ($line_i>0)
			DELETE FROM ARRAY($methodLines_at; $line_i; MAXTEXTLENBEFOREV11)  // Get rid of the code section
		End if 
		
		// Delete block lines
		$MethodCode_t:=Replace string($MethodCode_t; "  // ----------------------------------------------------\r"; "")
		$MethodCode_t:=Replace string($MethodCode_t; "// ----------------------------------------------------\r"; "")
		
		// Check for Parameter Block
		$parameterBlock_i:=Position("Parameters:"; $MethodCode_t)
		If ($parameterBlock_i>0)
			If (Position("Parameters: None"; $MethodCode_t)>0)
				$parameterBlock_i:=0
			End if 
		End if 
		
		// Check for Returns
		$returns_i:=Position("Returns:"; $MethodCode_t)
		If ($returns_i>0)
			If (Position("Returns: Nothing"; $MethodCode_t)>0)
				$returns_i:=0
			End if 
		End if 
		
		$parameterBlock_t:="| Parameter | Type |  | Description |"+$CR+"| --- | --- | --- | --- |"+$CR
		$returnsBlock_t:=""
		$isDeclareStyle_b:=False
		
		$numberofLines_i:=Size of array($methodLines_at)
		If ($parameterBlock_i>0)
			// Anchor to line start — avoid matching "Parameters:" mid-sentence
			$parameterBlock_i:=Find in array($methodLines_at; "// Parameters:@")+1
			If ($parameterBlock_i<2)
				$parameterBlock_i:=Find in array($methodLines_at; "// Parameters:@"; 1)+1
			End if 
			
			// Find in array returns -1 when absent, and the block marker can be the
			//   last header line — 38 Compiler_ methods gained a trailing
			//   "// Parameters: see Compiler_Fnd_MethodParameters" at 5b00d56, and in
			//   three of them it is last, so this read went one past the end.
			If (($parameterBlock_i>0) && ($parameterBlock_i<=$numberofLines_i))
				$parameterline_t:=$methodLines_at{$parameterBlock_i}
			Else 
				$parameterline_t:=""
			End if 
			
			Repeat 
				$lineInfo_o:=Fnd_FCS_ParseParameterLine($parameterline_t)
				If ($lineInfo_o.valid)
					If ($lineInfo_o.isDeclareStyle)
						$isDeclareStyle_b:=True
					End if 
					// Determine direction arrow from parameter name prefix
					var $arrow_t : Text
					Case of 
						: (Substring($lineInfo_o.name; 1; 2)="io")
							$arrow_t:="↔️"
						: (Substring($lineInfo_o.name; 1; 3)="out")
							$arrow_t:="⬅️"
						Else 
							$arrow_t:="➡️"
					End case 
					$parameterBlock_t:=$parameterBlock_t+"|"+$lineInfo_o.name+"|"+$lineInfo_o.type+"|"+$arrow_t+"|"+$lineInfo_o.description+"|"+$CR
				End if 
				$parameterBlock_i:=$parameterBlock_i+1
				
				// This has a more complicated end condition because we may get an out of range error
				If ($parameterBlock_i<=$numberofLines_i)
					$parameterline_t:=$methodLines_at{$parameterBlock_i}
				Else 
					$parameterline_t:=""
				End if 
				
				$nextLine_i:=$parameterBlock_i+1
				If ($nextLine_i<=$numberofLines_i)
					$nextline_t:=$methodLines_at{$nextLine_i}
				Else 
					$nextline_t:=""
				End if 
				
				// Exit loop if
				//1. Run out of lines
				//2. Two blank lines in a row
				//3. Found returns section (when present)
				
				
			Until ($parameterBlock_i>$numberofLines_i)\
				 | (($parameterline_t="") & ($nextline_t=""))\
				 | (($returns_i>0) & ($parameterline_t="@Returns@"))
		Else 
			If ($returns_i=0)
				$parameterBlock_t:="| Parameters |"+$CR+"| --- |"+$CR+"| Does not require any parameters |"+$CR
			End if 
		End if 
		
		$parameterBlock_t:=Replace string($parameterBlock_t; $CR+$CR; $CR)
		
		If ($returns_i>0)
			// Anchor to line start — avoid matching "// Returns the..." or "//// Returns:"
			$parameterBlock_i:=Find in array($methodLines_at; "// Returns:@"; $parameterBlock_i)
			If ($parameterBlock_i<1)
				$parameterBlock_i:=Find in array($methodLines_at; "// Returns:@")
			End if 
			// Reject matches on double-commented lines (//// Returns:)
			If ($parameterBlock_i>0)
				If (Substring($methodLines_at{$parameterBlock_i}; 1; 4)="////")
					$parameterBlock_i:=-1
				End if 
			End if 
			If ($parameterBlock_i<1)
				$returns_i:=0
			End if 
			
			If ($returns_i>0)
				$parameterline_t:=$methodLines_at{$parameterBlock_i}
				$returnsBlock_t:=""
				$paramName_t:="Result"
				$paramType_t:=""
				
				Repeat 
					$parameterline_t:=Replace string($parameterline_t; "// Returns: "; "")
					$parameterline_t:=Replace string($parameterline_t; "// Returns:"; "")
					$parameterline_t:=Replace string($parameterline_t; "//    $"; "$")
					$parameterline_t:=Replace string($parameterline_t; "//   $"; "$")
					$parameterline_t:=Replace string($parameterline_t; "//  $"; "$")
					$parameterline_t:=Replace string($parameterline_t; "// $"; "$")
					$parameterline_t:=Replace string($parameterline_t; "// "; "")
					
					If (Length($parameterline_t)>0)
						// Detect declare-style return variable even when no Parameters block was present
						If ((Substring($parameterline_t; 1; 1)="$") & (Position(Substring($parameterline_t; 2; 1); "0123456789")=0))
							$isDeclareStyle_b:=True
						End if 
						If ($isDeclareStyle_b)
							$Position_i:=Position(" : "; $parameterline_t)
							If (($Position_i>1) & (Substring($parameterline_t; 1; 1)="$"))
								$line_i:=Position(" : "; $parameterline_t; $Position_i+3)
								If ($line_i>0)
									$paramType_t:=Substring($parameterline_t; $Position_i+3; $line_i-($Position_i+3))
									$parameterline_t:=Substring($parameterline_t; $line_i+3)
								End if 
								If (Length($returnsBlock_t)>0)
									$returnsBlock_t:=$returnsBlock_t+" "+$parameterline_t
								Else 
									$returnsBlock_t:=$parameterline_t
								End if 
							Else 
								If (Length($returnsBlock_t)>0)
									$returnsBlock_t:=$returnsBlock_t+" "+$parameterline_t
								Else 
									$returnsBlock_t:=$parameterline_t
								End if 
							End if 
						Else 
							If (Substring($parameterline_t; 1; 2)="$0")
								$Position_i:=Position(" : "; $parameterline_t)
								If ($Position_i>1)
									$line_i:=Position(" : "; $parameterline_t; $Position_i+3)
									If ($line_i>0)
										$paramName_t:=Substring($parameterline_t; 1; $Position_i-1)
										$paramType_t:=Substring($parameterline_t; $Position_i+3; $line_i-($Position_i+3))
										$parameterline_t:=Substring($parameterline_t; $line_i+3)
									End if 
								End if 
							End if 
							If (Length($returnsBlock_t)>0)
								$returnsBlock_t:=$returnsBlock_t+" "+$parameterline_t
							Else 
								$returnsBlock_t:=$parameterline_t
							End if 
						End if 
					End if 
					$parameterBlock_i:=$parameterBlock_i+1
					
					// This has a more complicated end condition because we may get an out of range error
					If ($parameterBlock_i<=$numberofLines_i)
						$parameterline_t:=$methodLines_at{$parameterBlock_i}
					Else 
						$parameterline_t:=""
					End if 
					
					$nextLine_i:=$parameterBlock_i+1
					If ($nextLine_i<=$numberofLines_i)
						$nextline_t:=$methodLines_at{$nextLine_i}
					Else 
						$nextline_t:=""
					End if 
					
					// Exit loop if
					//1. Run out of lines
					//2. Two blank lines in a row
					//3. Hmmm…
					
				Until ($parameterBlock_i>$numberofLines_i)\
					 | (($parameterline_t="") & ($nextline_t=""))
				
			End if   // inner If ($returns_i>0)
			
		End if   // outer If ($returns_i>0)
		
		If (Length($returnsBlock_t)>0)
			$parameterline_t:="|"+$paramName_t+"|"
			If (Length($paramType_t)>0)
				$parameterline_t:=$parameterline_t+$paramType_t
			End if 
			$parameterline_t:=$parameterline_t+"|⬅️|"+$returnsBlock_t+"|"
			$parameterBlock_t:=$parameterBlock_t+$parameterline_t+$CR
		End if 
		
		$parameterBlock_t:=Replace string($parameterBlock_t; $CR+$CR; $CR)  // Get rid of any blank lines
		
		// Now remove everything below the Parameter Block
		$parameterBlock_i:=Position("// Parameters:"; $MethodCode_t)
		$returns_i:=Position("// Returns:"; $MethodCode_t)
		
		If ($parameterBlock_i>0)
			$MethodCode_t:=Substring($MethodCode_t; 1; $parameterBlock_i-1)
		Else 
			If ($returns_i>0)
				$MethodCode_t:=Substring($MethodCode_t; 1; $returns_i-1)
			End if 
		End if 
		
		//  Threadsafe?
		METHOD GET ATTRIBUTES($MethodName_t; $Attributes_o; *)
		
		$Attributes_t:="Attributes: "
		
		If ($Attributes_o.shared=True)
			$Attributes_t:=$Attributes_t+"Shared, "
		Else 
			$Attributes_t:=$Attributes_t+"Private, "
		End if 
		
		If ($Attributes_o.executedOnServer)
			$Attributes_t:=$Attributes_t+"Server, "
		End if 
		
		If ($Attributes_o.invisible)
			$Attributes_t:=$Attributes_t+"Invisible, "
		End if 
		
		//Compatibility note: The published4DMobile property is deprecated as for 4D v18.
		//If ($Attributes_o.published4DMobile#Null)
		//$Attributes_t:=$Attributes_t+"4D Mobile, "
		//End if
		
		
		Case of 
			: ($Attributes_o.preemptive="capable")
				$Attributes_t:=$Attributes_t+"Preemptive capable, "
				
			: ($Attributes_o.preemptive="incapable")
				$Attributes_t:=$Attributes_t+"Preemptive incapable, "
				
			: ($Attributes_o.preemptive="indifferent")
				$Attributes_t:=$Attributes_t+"Preemptive indifferent, "
				
		End case 
		
		If ($Attributes_o.publishedSoap)
			$Attributes_t:=$Attributes_t+"Soap, "
		End if 
		
		If ($Attributes_o.publishedSql)
			$Attributes_t:=$Attributes_t+"SQL, "
		End if 
		
		If ($Attributes_o.publishedWeb)
			$Attributes_t:=$Attributes_t+"Web, "
		End if 
		
		If ($Attributes_o.publishedWsdl)
			$Attributes_t:=$Attributes_t+"WSDL, "
		End if 
		
		If (Length($Attributes_t)>1)
			$Attributes_t:=Substring($Attributes_t; 1; Length($Attributes_t)-2)+$CR+$CR
		End if 
		
		$Position_i:=Position("Project Method: "; $MethodCode_t)
		$Position_i:=$Position_i+15  // length("Project Method:")
		$LineEnd_i:=Position($CR; $MethodCode_t; $Position_i)
		
		$callSyntax_t:=Substring($MethodCode_t; $Position_i; $LineEnd_i-$Position_i)
		
		While (Substring($callSyntax_t; 1; 1)=$Space)  //  Get rid of a variable number of spaces
			$callSyntax_t:=Substring($callSyntax_t; 2)
		End while 
		
		$callSyntax_t:=Replace string($callSyntax_t; "-->"; "->")  // --> is a symbol used in MD
		
		$callSyntaxParameters_t:=$parameterBlock_t
		
		$callSyntaxParameters_t:=Replace string($callSyntaxParameters_t; "| Parameter | Type |  | Description |"+$CR; "")
		$callSyntaxParameters_t:=Replace string($callSyntaxParameters_t; "| --- | --- | --- | --- |"+$CR; "")
		$callSyntaxParameters_t:=Replace string($callSyntaxParameters_t; "| Parameters |"+$CR; "")
		$callSyntaxParameters_t:=Replace string($callSyntaxParameters_t; "| --- |"+$CR; "")
		$callSyntaxParameters_t:=Replace string($callSyntaxParameters_t; "|"+$CR; $CR)
		$callSyntaxParameters_t:=Replace string($callSyntaxParameters_t; $CR+"|"; $CR)
		If (Substring($callSyntaxParameters_t; 1; 1)="|")
			$callSyntaxParameters_t:=Substring($callSyntaxParameters_t; 2)
		End if 
		$callSyntaxParameters_t:=Replace string($callSyntaxParameters_t; "|"; " : ")
		$callSyntaxParameters_t:=Replace string($callSyntaxParameters_t; $CR+$CR; $CR)
		//$callSyntaxParameters_t:=Replace string($callSyntaxParameters_t;"\r";$CR)
		
		$tooltipComment_t:=""
		If ($ToolTip_b)
			$tooltipComment_t:="<!--"+$callSyntax_t
			If (Length($callSyntaxParameters_t)>0)
				$tooltipComment_t:=$tooltipComment_t+$CR+$callSyntaxParameters_t
			End if 
			$tooltipComment_t:=$tooltipComment_t+"-->"+$CR
		End if 
		
		$FirstChars_t:=Substring($callSyntax_t; 1; 1)
		While ($FirstChars_t=" ")
			$callSyntax_t:=Substring($callSyntax_t; 2)
			$FirstChars_t:=Substring($callSyntax_t; 1; 1)
		End while 
		
		$displayMethodName_t:=Replace string($MethodName_t; "_"; "\\_")
		
		$MethodCode_t:=Replace string($MethodCode_t; "\r// Access: Shared\r"; $CR+$Attributes_t)
		$MethodCode_t:=Replace string($MethodCode_t; "\r// Access: Private\r"; $CR+$Attributes_t)
		
		//  End Threadsafe section
		
		$MethodCode_t:=Replace string($MethodCode_t; "  // Project Method: "; "")
		$MethodCode_t:=Replace string($MethodCode_t; "// Project Method: "; "")
		
		$MethodCode_t:=Replace string($MethodCode_t; "  // "; "")
		$MethodCode_t:=Replace string($MethodCode_t; "// "; "")
		
		// Format comment lines into readable Markdown paragraphs.
		// Rules:
		// 1) Blank line => paragraph break
		// 2) Indented following line => continuation of same paragraph
		// 3) Prior line ending with . : ? => start a new paragraph
		// 4) Lines beginning with N. are treated as standalone numbered lines
		TEXT TO ARRAY($MethodCode_t; $commentLines_at; MAXTEXTLENBEFOREV11; "Courier"; 9)
		ARRAY TEXT($formattedCommentLines_at; 0)
		$currentParagraph_t:=""
		$inCodeBlock_b:=False
		$commentLineCount_i:=Size of array($commentLines_at)
		For ($commentLine_i; 1; $commentLineCount_i)
			$line_t:=$commentLines_at{$commentLine_i}
			$trimmedLine_t:=$line_t
			
			While (Substring($trimmedLine_t; 1; 1)=$Space)
				$trimmedLine_t:=Substring($trimmedLine_t; 2)
			End while 
			
			If ($trimmedLine_t="```")
				// Code fence token — toggle code-block mode
				If ($inCodeBlock_b)
					// Closing fence
					APPEND TO ARRAY($formattedCommentLines_at; "```")
					$inCodeBlock_b:=False
				Else 
					// Opening fence — flush any pending paragraph first
					If (Length($currentParagraph_t)>0)
						APPEND TO ARRAY($formattedCommentLines_at; $currentParagraph_t)
						$currentParagraph_t:=""
					End if 
					If (Size of array($formattedCommentLines_at)>0)
						If ($formattedCommentLines_at{Size of array($formattedCommentLines_at)}#"")
							APPEND TO ARRAY($formattedCommentLines_at; "")
						End if 
					End if 
					APPEND TO ARRAY($formattedCommentLines_at; "```")
					$inCodeBlock_b:=True
				End if 
			Else 
				If ($inCodeBlock_b)
					// Inside a code block: preserve line verbatim, no underscore escaping, no merging
					APPEND TO ARRAY($formattedCommentLines_at; $trimmedLine_t)
				Else 
					// Normal prose processing
					// Escape underscores for Markdown here (per-line, outside code blocks)
					$trimmedLine_t:=Replace string($trimmedLine_t; "_"; "\\_")
					
					If (Length($trimmedLine_t)=0)
						If (Length($currentParagraph_t)>0)
							APPEND TO ARRAY($formattedCommentLines_at; $currentParagraph_t)
							$currentParagraph_t:=""
						End if 
						If ((Size of array($formattedCommentLines_at)=0))
						Else 
							If ($formattedCommentLines_at{Size of array($formattedCommentLines_at)}#"")
								APPEND TO ARRAY($formattedCommentLines_at; "")
							End if 
						End if 
					Else 
						$digits_t:="0123456789"
						$Position_i:=Position("."; $trimmedLine_t)
						$isNumbered_b:=False
						If ($Position_i>1)
							$nextline_t:=Substring($trimmedLine_t; 1; $Position_i-1)
							$isNumbered_b:=True
							For ($line_i; 1; Length($nextline_t))
								If (Position(Substring($nextline_t; $line_i; 1); $digits_t)=0)
									$isNumbered_b:=False
								End if 
							End for 
							If ($isNumbered_b)
								If (Length($trimmedLine_t)>$Position_i)
									If (Substring($trimmedLine_t; $Position_i+1; 1)#$Space)
										$isNumbered_b:=False
									End if 
								Else 
									$isNumbered_b:=False
								End if 
							End if 
						End if 
						
						If ($isNumbered_b | (Substring($trimmedLine_t; 1; 2)="- "))  // Numbered or bullet line: keep as standalone
							If (Length($currentParagraph_t)>0)
								APPEND TO ARRAY($formattedCommentLines_at; $currentParagraph_t)
								// Only add blank line before bullet if previous line was not also a bullet
								If ($formattedCommentLines_at{Size of array($formattedCommentLines_at)}#"")
									If (Substring($formattedCommentLines_at{Size of array($formattedCommentLines_at)}; 1; 2)#"- ")
										APPEND TO ARRAY($formattedCommentLines_at; "")
									End if 
								End if 
								$currentParagraph_t:=""
							Else 
								// No pending paragraph — only add blank line if previous output was not a bullet
								If (Size of array($formattedCommentLines_at)>0)
									If ($formattedCommentLines_at{Size of array($formattedCommentLines_at)}="")
										// Previous was blank — check the one before that
										If (Size of array($formattedCommentLines_at)>1)
											If (Substring($formattedCommentLines_at{Size of array($formattedCommentLines_at)-1}; 1; 2)="- ")
												// Previous non-blank was a bullet — remove the blank line to keep list tight
												DELETE FROM ARRAY($formattedCommentLines_at; Size of array($formattedCommentLines_at); 1)
											End if 
										End if 
									End if 
								End if 
							End if 
							APPEND TO ARRAY($formattedCommentLines_at; $trimmedLine_t)
						Else 
							If (Length($currentParagraph_t)=0)
								$currentParagraph_t:=$trimmedLine_t
							Else 
								If (Substring($line_t; 1; 1)=$Space)  // Indented continuation
									$currentParagraph_t:=$currentParagraph_t+" "+$trimmedLine_t
								Else 
									$lastChar_t:=Substring($currentParagraph_t; Length($currentParagraph_t); 1)
									If (Position($lastChar_t; ".:?")>0)
										APPEND TO ARRAY($formattedCommentLines_at; $currentParagraph_t)
										If ($formattedCommentLines_at{Size of array($formattedCommentLines_at)}#"")
											APPEND TO ARRAY($formattedCommentLines_at; "")
										End if 
										$currentParagraph_t:=$trimmedLine_t
									Else 
										$currentParagraph_t:=$currentParagraph_t+" "+$trimmedLine_t
									End if 
								End if 
							End if 
						End if 
					End if 
				End if 
			End if 
		End for 
		
		If (Length($currentParagraph_t)>0)
			APPEND TO ARRAY($formattedCommentLines_at; $currentParagraph_t)
		End if 
		If ($inCodeBlock_b)  // Unclosed code fence — force-close
			APPEND TO ARRAY($formattedCommentLines_at; "```")
			$inCodeBlock_b:=False
		End if 
		
		$MethodCode_t:=""
		$commentLineCount_i:=Size of array($formattedCommentLines_at)
		For ($commentLine_i; 1; $commentLineCount_i)
			If ($commentLine_i>1)
				$MethodCode_t:=$MethodCode_t+$CR
			End if 
			$MethodCode_t:=$MethodCode_t+$formattedCommentLines_at{$commentLine_i}
		End for 
		
		
		If (Length($parameterBlock_t)>0)
			$MethodCode_t:=$MethodCode_t+$CR+$CR+$parameterBlock_t
		End if 
		
		$FirstChars_t:=Substring($MethodCode_t; 1; 2)
		While ($FirstChars_t="\r\r")
			$MethodCode_t:=Substring($MethodCode_t; 2)
			$FirstChars_t:=Substring($MethodCode_t; 1; 2)
		End while 
		
		$lastChar_t:=Substring($MethodCode_t; Length($MethodCode_t); 1)
		While ($lastChar_t=$CR)\
			 | ($lastChar_t=$Space)
			$MethodCode_t:=Substring($MethodCode_t; 1; Length($MethodCode_t)-1)
			$lastChar_t:=Substring($MethodCode_t; Length($MethodCode_t); 1)
		End while 
		
		$MethodCode_t:=$tooltipComment_t+"## "+$displayMethodName_t+$CR+$CR+$MethodCode_t
		
		$MethodCode_t:=Replace string($MethodCode_t; $CR+"//"; $CR)
		
		If ($excludePrivate_b)
			If (($Attributes_o.shared#True) || ($MethodName_t="aaa@"))  // Not shared, or a developer's own aaa method. Not "invisible": nearly every public method is
				$MethodCode_t:=""  // Clear all that work we just did!
			End if 
		End if 
		
		If (Length($MethodCode_t)=0)
		Else 
			$MethodComments_at{$CurrentMethod_i}:=$MethodCode_t
		End if 
		
	End for 
	
	$NumberOfMethods_i:=Size of array($MethodComments_at)
	For ($CurrentMethod_i; $NumberOfMethods_i; 1; -1)  // Go Backwards
		If (Length($MethodComments_at{$CurrentMethod_i})>0)
		Else 
			DELETE FROM ARRAY($MethodNames_at; $CurrentMethod_i)
			DELETE FROM ARRAY($MethodComments_at; $CurrentMethod_i)
		End if 
		
	End for 
	
	METHOD SET COMMENTS($MethodNames_at; $MethodComments_at; *)
	
	// METHOD SET COMMENTS writes pages and never removes one, so the page of a deleted or
	//   renamed method stays behind. A pass over every method, private ones included, clears
	//   them out (FND-64). A prefix or single-method pass cannot tell what is stale, and the
	//   exclude-private pass has already emptied the folder.
	If ((Length($launchMethodName_t)=0) & (Not($excludePrivate_b)))
		ARRAY TEXT($allMethods_at; 0)
		METHOD GET PATHS(Path project method; $allMethods_at; *)
		$allMethods_c:=New collection
		For ($CurrentMethod_i; 1; Size of array($allMethods_at))
			$parts_c:=Split string($allMethods_at{$CurrentMethod_i}; "/")  // The name alone, should the path carry a folder
			$allMethods_c.push($parts_c[$parts_c.length-1])
			
		End for 
		
		$stale_c:=New collection
		$pages_folder:=Folder(Get 4D folder(Database folder; *)+"Documentation"+Folder separator+"Methods"+Folder separator; fk platform path)
		If ($pages_folder.exists)
			$pages_c:=New collection
			For each ($page_file; $pages_folder.files(fk ignore invisible))
				If ($page_file.extension=".md")
					$pages_c.push($page_file)
					If ($allMethods_c.indexOf($page_file.name)<0)
						$stale_c.push($page_file)
					End if 
				End if 
			End for each 
			
			If ($stale_c.length<$pages_c.length)  // If nothing matched, the matching is what is wrong: delete nothing
				For each ($page_file; $stale_c)
					$page_file.delete()
				End for each 
			End if 
		End if 
	End if 
	
	If ($silent_b)
	Else 
		$NumberOfMethods_i:=Size of array($MethodNames_at)
		$alert_t:="Finished: "+String($NumberOfMethods_i; "###,##0")+" .md files."
		If ($excludePrivate_b)
			$alert_t:=$alert_t+$CR+"Excluding Private Methods."
		Else 
			$alert_t:=$alert_t+$CR+"Including Private Methods."
		End if 
		ALERT($alert_t; "Great")
	End if 
	
Else 
	
	If ($launchExcludePrivate_b)  // Delete the existing documentation folder
		$documentationPath_t:=Get 4D folder(Database folder; *)+"Documentation"+Folder separator+"Methods"+Folder separator
		If (Test path name($documentationPath_t)=Is a folder)
			DELETE FOLDER($documentationPath_t; Delete with contents)
		End if 
		CREATE FOLDER($documentationPath_t)
	End if 
	
	// This version allows for any number of processes
	// $ProcessID_i:=New Process(Current method name;$StackSize_i;Current method name;0)
	
	// On the other hand, this version allows for one unique process
	$ProcessID_i:=New process(Current method name; $StackSize_i; $processName_t; $launchMethodName_t; $launchToolTip_b; $launchExcludePrivate_b; $launchSilent_b; *)
	
	RESUME PROCESS($ProcessID_i)
	SHOW PROCESS($ProcessID_i)
	BRING TO FRONT($ProcessID_i)
End if 
