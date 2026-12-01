//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_RequiredHostMethod (method name)

// Creates the specified method in the host database if it doesn't already exist, but only
//   with the developer's agreement, asked once per session.
// If it does already exist and the host is interpreted, the parameter and
//   return types it declares are compared with the current template's. A host
//   copy declared differently is replaced by the template, the previous code
//   kept below as a /* comment */, and the replacement is recorded for
//   Fnd_Gen_GeneratedReport. A copy that differs only in how it is written is
//   left alone, as is any method in a compiled host. A copy that declares
//   nothing cannot be judged, so it is left alone and recorded for the
//   developer to check.

// Access: Shared

// Parameters:
//   $methodName_t : Text : The name of the method to create

// Returns: Nothing

// called from Fnd_Shell_OnStartup
//  be sure to update Fnd_Shell_OnStartup when adding items here

// Created by Dave Batton on Oct 11, 2007
// Modified by Gary Boudreaux on Feb 23, 2009
//   Added $2 parameter to Fnd_Host_ExecuteFormula
// Modified by Gary Boudreaux on Mar 1, 2009
//   set Shared property by setting 5th element in call to AP Create method (was 6th element)
// Modified by Walt Nelson on May 12, 2009
//   commented out the Fnd_Dlg_Alert to say the methods were created to avoid a nasty endless loop
// 2 new Host methods required to fix problem of passing an array of pointers to host variables does not work compiled
//[1] Added by: John Craig (8/17/09)
// Modified by: Walt Nelson (3/1/10) - per Dave Nasralla added a host method to resolve pointer for Toolbar button click
// Modified by: Walt Nelson (6/24/10) - added Barclay's Fnd_Host_IO_DisplayDialog
// Modified by: Walt Nelson (6/24/10) now there are 7 properties for AP Create method in 4D Pack, docs are wrong...
// Modified by: Walt Nelson (2/3/11) added 1 method - Fnd_Host_SaveList - for proper updating of 4D Lists
// Modified by: Walt W Nelson (7/17/14) fixed AP Does method for v14
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($methodName_t : Text)

var $code_t; $creationDate_t; $cr_t; $existingCode_t; $oldHandler_t; $newCode_t; $oldCode_t; $templateSignature_t; $hostSignature_t; $description_t : Text
var $missing_b; $current_b : Boolean
var $lines_c : Collection


$missing_b:=(Fnd_Shell_DoesMethodExist($methodName_t)=0)

// An existing method is only inspected, and only where its code can be rewritten:
//   a compiled host cannot.
If ($missing_b || Not(Is compiled mode(*)))
	If (Fnd_Gen_RunningInHost)  // Prevents the method from accidentally getting added to a Foundation component.
		$creationDate_t:=Substring(String(Current date; ISO date); 1; 10)
		$cr_t:=Char(Carriage return)
		$lines_c:=New collection
		
		Case of 
			: ($methodName_t="Fnd_Host_ExecuteFormula")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("// Project Method: Fnd_Host_ExecuteFormula ($formula_t {; $parameter_ptr})")
				$lines_c.push("")
				$lines_c.push("// Allows a component to execute a formula in the host's variable space.")
				$lines_c.push("")
				$lines_c.push("// Access: Shared")
				$lines_c.push("")
				$lines_c.push("// Parameters: ")
				$lines_c.push("//   $formula_t : Text : The formula")
				$lines_c.push("//   $parameter_ptr : Pointer : Parameter used by the formula (optional)")
				$lines_c.push("")
				$lines_c.push("// Returns: Nothing")
				$lines_c.push("")
				$lines_c.push("// Created by Foundation on "+$creationDate_t+".")
				$lines_c.push("//   Foundation needs this method to reach your database. Do not edit it; Foundation replaces it when it changes.")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("")
				$lines_c.push("#DECLARE($formula_t : Text; $parameter_ptr : Pointer)")
				$lines_c.push("")
				$lines_c.push("// The formula text may reference the parameters as $1 and $2,")
				$lines_c.push("//   for example: \"$2->:=Load list(\\\"My List\\\")\".")
				$lines_c.push("")
				$lines_c.push("EXECUTE FORMULA($formula_t)")
				
			: ($methodName_t="Fnd_Host_GetIntegerValue")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("// Project Method: Fnd_Host_GetIntegerValue ($variableName_t) --> Integer")
				$lines_c.push("")
				$lines_c.push("// Allows a component to get the value of a host integer variable, such as OK,")
				$lines_c.push("//   which the component cannot see from its own namespace.")
				$lines_c.push("")
				$lines_c.push("// Access: Shared")
				$lines_c.push("")
				$lines_c.push("// Parameters: ")
				$lines_c.push("//   $variableName_t : Text : The variable name")
				$lines_c.push("")
				$lines_c.push("// Returns:")
				$lines_c.push("//   $value_i : Integer : The variable's value")
				$lines_c.push("")
				$lines_c.push("// Created by Foundation on "+$creationDate_t+".")
				$lines_c.push("//   Foundation needs this method to reach your database. Do not edit it; Foundation replaces it when it changes.")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("")
				$lines_c.push("#DECLARE($variableName_t : Text)->$value_i : Integer")
				$lines_c.push("")
				$lines_c.push("$value_i:=Formula from string($variableName_t).call()  // Created here, so it reads the host's variable")
				
			: ($methodName_t="Fnd_Host_GetFormProperties")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("// Project Method: Fnd_Host_GetFormProperties ($table_ptr; $formName_t; $width_ptr; $height_ptr)")
				$lines_c.push("")
				$lines_c.push("// Allows a component to get the width and height of a host form.")
				$lines_c.push("")
				$lines_c.push("// Access: Shared")
				$lines_c.push("")
				$lines_c.push("// Parameters: ")
				$lines_c.push("//   $table_ptr : Pointer : Table pointer or nil")
				$lines_c.push("//   $formName_t : Text : Form name")
				$lines_c.push("//   $width_ptr : Pointer : Longint to get width")
				$lines_c.push("//   $height_ptr : Pointer : Longint to get height")
				$lines_c.push("")
				$lines_c.push("// Returns: Nothing")
				$lines_c.push("")
				$lines_c.push("// Created by Foundation on "+$creationDate_t+".")
				$lines_c.push("//   Foundation needs this method to reach your database. Do not edit it; Foundation replaces it when it changes.")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("")
				$lines_c.push("#DECLARE($table_ptr : Pointer; $formName_t : Text; $width_ptr : Pointer; $height_ptr : Pointer)")
				$lines_c.push("")
				$lines_c.push("If (Is nil pointer($table_ptr))")
				$lines_c.push("\tFORM GET PROPERTIES($formName_t; $width_ptr->; $height_ptr->)")
				$lines_c.push("Else ")
				$lines_c.push("\tFORM GET PROPERTIES($table_ptr->; $formName_t; $width_ptr->; $height_ptr->)")
				$lines_c.push("End if ")
				
			: ($methodName_t="Fnd_Host_ArrayToList")  // added wwn (07/01/09)
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("// Project Method: Fnd_Host_ArrayToList ($array_ptr; $listName_t)")
				$lines_c.push("")
				$lines_c.push("// Allows a component to save to the host database's lists.")
				$lines_c.push("")
				$lines_c.push("// Access: Shared")
				$lines_c.push("")
				$lines_c.push("// Parameters: ")
				$lines_c.push("//   $array_ptr : Pointer : The text array")
				$lines_c.push("//   $listName_t : Text : The list name")
				$lines_c.push("")
				$lines_c.push("// Returns: Nothing")
				$lines_c.push("")
				$lines_c.push("// Created by Foundation on "+$creationDate_t+".")
				$lines_c.push("//   Foundation needs this method to reach your database. Do not edit it; Foundation replaces it when it changes.")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("")
				$lines_c.push("#DECLARE($array_ptr : Pointer; $listName_t : Text)")
				$lines_c.push("")
				$lines_c.push("ARRAY TO LIST($array_ptr->; $listName_t)")
				
			: ($methodName_t="Fnd_Host_ListToArray")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("// Project Method: Fnd_Host_ListToArray ($listName_t; $array_ptr)")
				$lines_c.push("")
				$lines_c.push("// Allows a component to read the host database's lists.")
				$lines_c.push("")
				$lines_c.push("// Access: Shared")
				$lines_c.push("")
				$lines_c.push("// Parameters: ")
				$lines_c.push("//   $listName_t : Text : The list name")
				$lines_c.push("//   $array_ptr : Pointer : The text array")
				$lines_c.push("")
				$lines_c.push("// Returns: Nothing")
				$lines_c.push("")
				$lines_c.push("// Created by Foundation on "+$creationDate_t+".")
				$lines_c.push("//   Foundation needs this method to reach your database. Do not edit it; Foundation replaces it when it changes.")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("")
				$lines_c.push("#DECLARE($listName_t : Text; $array_ptr : Pointer)")
				$lines_c.push("")
				$lines_c.push("LIST TO ARRAY($listName_t; $array_ptr->)")
				
			: ($methodName_t="Fnd_Host_GetPictureFromLibrary")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("// Project Method: Fnd_Host_GetPictureFromLibrary ($pictureName_t; $image_ptr)")
				$lines_c.push("")
				$lines_c.push("// Allows a component to get a picture from the host database's picture library.")
				$lines_c.push("")
				$lines_c.push("// Access: Shared")
				$lines_c.push("")
				$lines_c.push("// Parameters: ")
				$lines_c.push("//   $pictureName_t : Text : The picture name")
				$lines_c.push("//   $image_ptr : Pointer : Receives the image")
				$lines_c.push("")
				$lines_c.push("// Returns: Nothing")
				$lines_c.push("")
				$lines_c.push("// Created by Foundation on "+$creationDate_t+".")
				$lines_c.push("//   Foundation needs this method to reach your database. Do not edit it; Foundation replaces it when it changes.")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("")
				$lines_c.push("#DECLARE($pictureName_t : Text; $image_ptr : Pointer)")
				$lines_c.push("")
				$lines_c.push("GET PICTURE FROM LIBRARY($pictureName_t; $image_ptr->)")
				
			: ($methodName_t="Fnd_Host_Tlbr_SetBtnPict")  //[1] Added by: John Craig (8/17/09)
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("// Project Method: Fnd_Host_Tlbr_SetBtnPict ($buttonNumber_i; $buttonImage_pic)")
				$lines_c.push("")
				$lines_c.push("// Allows a component to set a toolbar button image in the host's variable")
				$lines_c.push("//   space when compiled.")
				$lines_c.push("")
				$lines_c.push("// Access: Shared")
				$lines_c.push("")
				$lines_c.push("// Parameters: ")
				$lines_c.push("//   $buttonNumber_i : Integer : The button index")
				$lines_c.push("//   $buttonImage_pic : Picture : The button image")
				$lines_c.push("")
				$lines_c.push("// Returns: Nothing")
				$lines_c.push("")
				$lines_c.push("// Created by Foundation on "+$creationDate_t+".")
				$lines_c.push("//   Foundation needs this method to reach your database. Do not edit it; Foundation replaces it when it changes.")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("")
				$lines_c.push("#DECLARE($buttonNumber_i : Integer; $buttonImage_pic : Picture)")
				$lines_c.push("")
				$lines_c.push("var $button_ptr : Pointer")
				$lines_c.push("")
				$lines_c.push("$button_ptr:=Get pointer(\"Fnd_Tlbr_ButtonImage\"+String($buttonNumber_i)+\"_pic\")")
				$lines_c.push("$button_ptr->:=$buttonImage_pic")
				
			: ($methodName_t="Fnd_Host_Tlbr_ButtonClck")  // Modified by: Walt Nelson (3/1/10) per Dave Nasralla
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("// Project Method: Fnd_Host_Tlbr_ButtonClck ($button_ptr)")
				$lines_c.push("")
				$lines_c.push("// Passes the pointer and the name of the clicked toolbar button back to")
				$lines_c.push("//   the component.")
				$lines_c.push("")
				$lines_c.push("// Access: Shared")
				$lines_c.push("")
				$lines_c.push("// Parameters: ")
				$lines_c.push("//   $button_ptr : Pointer : The pointer to the button clicked")
				$lines_c.push("")
				$lines_c.push("// Returns: Nothing")
				$lines_c.push("")
				$lines_c.push("// Created by Foundation on "+$creationDate_t+".")
				$lines_c.push("//   Foundation needs this method to reach your database. Do not edit it; Foundation replaces it when it changes.")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("")
				$lines_c.push("#DECLARE($button_ptr : Pointer)")
				$lines_c.push("")
				$lines_c.push("var $buttonName_t : Text")
				$lines_c.push("var $ignore_i : Integer")
				$lines_c.push("")
				$lines_c.push("RESOLVE POINTER($button_ptr; $buttonName_t; $ignore_i; $ignore_i)")
				$lines_c.push("Fnd_Tlbr_Button_OnClicked($button_ptr; $buttonName_t)")
				
				// Added by: Walt Nelson (6/24/10) for Barclay's iLBListMagic component
			: ($methodName_t="Fnd_Host_IO_DisplayDialog")  // Jun 11, 2010 15:07:32 -- I.Barclay Berry
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("// Project Method: Fnd_Host_IO_DisplayDialog ($formName_t {; $formData_o {; $continueExecution_b}})")
				$lines_c.push("")
				$lines_c.push("// Allows a component to open a dialog in the host's variable space when compiled.")
				$lines_c.push("")
				$lines_c.push("// Access: Shared")
				$lines_c.push("")
				$lines_c.push("// Parameters: ")
				$lines_c.push("//   $formName_t : Text : Project form name")
				$lines_c.push("//   $formData_o : Object : Data passed to the form (optional)")
				$lines_c.push("//   $continueExecution_b : Boolean : True to use the * (non-blocking) form of DIALOG (optional)")
				$lines_c.push("")
				$lines_c.push("// Returns: Nothing")
				$lines_c.push("")
				$lines_c.push("// Created by Foundation on "+$creationDate_t+".")
				$lines_c.push("//   Foundation needs this method to reach your database. Do not edit it; Foundation replaces it when it changes.")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("")
				$lines_c.push("#DECLARE($formName_t : Text; $formData_o : Object; $continueExecution_b : Boolean)")
				$lines_c.push("")
				$lines_c.push("var $parameterCount_i : Integer")
				$lines_c.push("")
				$lines_c.push("$parameterCount_i:=Count parameters")
				$lines_c.push("")
				$lines_c.push("Case of ")
				$lines_c.push("\t: ($parameterCount_i=1)")
				$lines_c.push("\t\tDIALOG($formName_t)")
				$lines_c.push("\t\t")
				$lines_c.push("\t: ($parameterCount_i=2)")
				$lines_c.push("\t\tDIALOG($formName_t; $formData_o)")
				$lines_c.push("\t\t")
				$lines_c.push("\tElse ")
				$lines_c.push("\t\tIf ($continueExecution_b)")
				$lines_c.push("\t\t\tDIALOG($formName_t; $formData_o; *)")
				$lines_c.push("\t\tElse ")
				$lines_c.push("\t\t\tDIALOG($formName_t; $formData_o)")
				$lines_c.push("\t\tEnd if ")
				$lines_c.push("End case ")
				
				// Modified by: Walt Nelson (2/3/11) added for proper 4D List updating
			: ($methodName_t="Fnd_Host_SaveList")  // Modified by: Walt Nelson (2/3/11)
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("// Project Method: Fnd_Host_SaveList ($listName_t; $list_x)")
				$lines_c.push("")
				$lines_c.push("// Allows a component to update or save the host database's lists.")
				$lines_c.push("")
				$lines_c.push("// Access: Shared")
				$lines_c.push("")
				$lines_c.push("// Parameters: ")
				$lines_c.push("//   $listName_t : Text : The list name")
				$lines_c.push("//   $list_x : Blob : The list as a blob")
				$lines_c.push("")
				$lines_c.push("// Returns: Nothing")
				$lines_c.push("")
				$lines_c.push("// Created by Foundation on "+$creationDate_t+".")
				$lines_c.push("//   Foundation needs this method to reach your database. Do not edit it; Foundation replaces it when it changes.")
				$lines_c.push("// ----------------------------------------------------")
				$lines_c.push("")
				$lines_c.push("#DECLARE($listName_t : Text; $list_x : Blob)")
				$lines_c.push("")
				$lines_c.push("var $list_i : Integer")
				$lines_c.push("")
				$lines_c.push("$list_i:=BLOB to list($list_x)")
				$lines_c.push("SAVE LIST($list_i; $listName_t)")
				
			Else 
				Fnd_Gen_BugAlert(Current method name; "The requested method name ("+$methodName_t+") is not currently supported.")
				ABORT
		End case 
		
		$code_t:=$lines_c.join($cr_t)+$cr_t
		
		If ($missing_b)
			If (Fnd_Gen_ConfirmHostChanges)  // Only with the developer's agreement
				METHOD SET CODE($methodName_t; $code_t; *)  // * applies to host database
				METHOD SET ATTRIBUTE($methodName_t; Attribute invisible; True; Attribute shared; True; *)
				
				Fnd_Gen_RequiredCompilerMethod  // Make sure the combined Compiler_Fnd_HookAndHost method exists too.
			End if 
			
		Else 
			$templateSignature_t:=Fnd_Gen_MethodSignature($code_t)
			
			If (Length($templateSignature_t)=0)
				$templateSignature_t:="()"  // A template that declares nothing receives nothing.
			End if 
			
			METHOD GET CODE($methodName_t; $existingCode_t; 0; *)  // 0 = no tokens
			$hostSignature_t:=Fnd_Gen_MethodSignature($existingCode_t)
			
			// "" means the host declares nothing, so its types may live in a Compiler_ method: it cannot be judged.
			$current_b:=(Length($hostSignature_t)=0) || (Compare strings($hostSignature_t; $templateSignature_t; sk char codes)=0)
			
			If ((Length($hostSignature_t)=0) && (Compare strings($templateSignature_t; "()"; sk char codes)#0))
				Fnd_Gen_GeneratedReport($methodName_t; "was left unchanged: it declares no parameters, so Foundation cannot tell whether it matches "+$templateSignature_t+". Please check it, and declare its parameters to stop this notice.")
			End if 
			
			If ((Not($current_b)) && Fnd_Gen_ConfirmHostChanges)  // A rewrite needs the developer's agreement too
				// Normalise the line endings, drop the attributes line, and disarm any comment delimiters.
				$oldCode_t:=Replace string(Replace string($existingCode_t; Char(Carriage return)+Char(Line feed); $cr_t; *); Char(Line feed); $cr_t; *)
				
				If ((Position("//%attributes"; $oldCode_t)=1) && (Position($cr_t; $oldCode_t)>0))
					$oldCode_t:=Substring($oldCode_t; Position($cr_t; $oldCode_t)+1)
				End if 
				
				$oldCode_t:=Replace string(Replace string($oldCode_t; "*/"; "* /"; *); "/*"; "/ *"; *)
				
				$newCode_t:=$code_t+$cr_t+"/*"+$cr_t+$oldCode_t+$cr_t+"*/"+$cr_t
				
				$oldHandler_t:=Method called on error
				ON ERR CALL("Fnd_Gen_SilentError")
				METHOD SET CODE($methodName_t; $newCode_t; *)
				METHOD SET ATTRIBUTE($methodName_t; Attribute shared; True; *)  // The host's other attributes are its own
				ON ERR CALL($oldHandler_t)
				
				// Read it back: nothing else says whether the write took.
				METHOD GET CODE($methodName_t; $existingCode_t; 0; *)
				
				If (Compare strings(Fnd_Gen_MethodSignature($existingCode_t); $templateSignature_t; sk char codes)=0)
					$description_t:="was declared as "+$hostSignature_t+" but Foundation now calls it as "+$templateSignature_t+"; replaced with Foundation's current version, the previous code kept below it, commented out."
				Else 
					$description_t:="is declared as "+$hostSignature_t+" but Foundation now calls it as "+$templateSignature_t+", and it could not be replaced. Please update it by hand."
				End if 
				
				Fnd_Gen_GeneratedReport($methodName_t; $description_t)
			End if 
		End if 
	End if 
End if 
