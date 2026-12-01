//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dev","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dev_Macro ($request_t : Text)

// Called from a code-editor macro's <method> tag with "MacroName|MethodName|OSUser|MethodPath"
//   and inserts that macro's text at the caret, replacing any selection. {name}, {user} and
//   {date} (YYYY-MM-DD) are filled in. The macro name "Auto" picks the header from the
//   method path: project method, class, form method or object method; any other kind of
//   method gets nothing. An unknown macro name beeps.

// Access: Shared

// Parameters:
//   $request_t : Text : "MacroName|MethodName|OSUser|MethodPath"

// Created by Wayne Stewart (Claude) on 2026-12-02
// ----------------------------------------------------

#DECLARE($request_t : Text)

var $fields_c : Collection
var $macro_t; $name_t; $user_t; $path_t; $text_t : Text

$fields_c:=Split string($request_t; "|")
While ($fields_c.length<4)
	$fields_c.push("")
End while 
$macro_t:=$fields_c[0]
$name_t:=$fields_c[1]
$user_t:=$fields_c[2]
$path_t:=$fields_c[3]

If ($macro_t="Auto")
	Case of 
		: (Position("[projectMethod]/"; $path_t)=1)
			$macro_t:="PHead"
		: (Position("[class]/"; $path_t)=1)
			$macro_t:="CHead"
		: (Position("/{formMethod}"; $path_t)>0)
			$macro_t:="FMHead"
		: ((Position("[projectForm]/"; $path_t)=1) || (Position("[tableForm]/"; $path_t)=1))
			$macro_t:="OHead"
		Else 
			$macro_t:=""
	End case 
End if 

If ($macro_t#"")
	$text_t:=Fnd_Dev_MacroTemplate($macro_t)
	If ($text_t#"")
		$text_t:=Replace string($text_t; "{name}"; $name_t; *)
		$text_t:=Replace string($text_t; "{user}"; $user_t; *)
		$text_t:=Replace string($text_t; "{date}"; Fnd_Date_DateAndTimeToISO(Current date); *)
		SET MACRO PARAMETER(Highlighted method text; $text_t)
	Else 
		BEEP
	End if 
End if 
