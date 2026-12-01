//%attributes = {"invisible":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_WriteClassDocumentation

// Hosts call this through Fnd_Dev_WriteClassDocumentation.

// Writes Documentation/Classes/<class>.md for every class in the project (the host's,
//   when called from a host), so a
//   class has a page in the Explorer's preview area the way a method does.

// The companion to Fnd_FCS_WriteDocumentation rather than part of it: that one
//   works through METHOD SET COMMENTS, which is a project method API and has no
//   equivalent for classes, so the file has to be written directly.

// It reads what is already in the source and reformats it. Nothing has to be
//   written twice:
//     the block comment at the top of the class file becomes the page's
//       description;
//     each Function line becomes a heading and a prototype;
//     the comment lines immediately under a Function line become that
//       function's description — the same lines the code editor shows in its
//       help tip, so the two cannot disagree.

// Functions whose names begin with an underscore are left out, matching 4D's
//   own treatment of hidden classes and functions in code completion.

// Takes no parameters, alerts about nothing, and returns nothing, so it is safe
//   to drive headlessly:
//     { "action": "test", "method": "Fnd_FCS_WriteClassDocumentation" }

// Access: Private

// A class with no live code, every line blank or commented out, has no page, and
//   any page it had is removed. Leading exposed and local keywords on a Function
//   line are accepted.

// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------

var $classesFolder_folder; $documentationFolder_folder : 4D.Folder
var $classFile_file : 4D.File
var $classFiles_c; $lines_c : Collection
var $line_t; $strippedLine_t; $trimmedLine_t; $markdown_t; $source_t; $CR : Text
var $content_x : Blob
var $signature_t; $functionName_t; $className_t : Text
var $lineIndex_i; $position_i : Integer
var $inHeader_b; $inFunction_b; $inFunctionBlock_b; $wroteAnyFunction_b; $hasLiveCode_b; $inBlockComment_b : Boolean
var $page_file : 4D.File

// ----------------------------------------------------

$CR:=Char(Carriage return)

$classesFolder_folder:=Folder("/SOURCES/Classes"; *)  // * : the host's, when called from a host
$documentationFolder_folder:=Folder("/PACKAGE/Documentation/Classes"; *)

If (Not($documentationFolder_folder.exists))
	$documentationFolder_folder.create()
End if

$classFiles_c:=$classesFolder_folder.files()

For each ($classFile_file; $classFiles_c)

	If ($classFile_file.extension=".4dm")

		$className_t:=$classFile_file.name

		// The .4dm files are written with line feeds, but getText hands back 4D's
		//   native break, which is the carriage return. Normalise rather than
		//   trust either, or the split returns the whole file as one line and the
		//   page comes out empty.
		$source_t:=$classFile_file.getText("UTF-8")
		$source_t:=Replace string($source_t; Char(Carriage return)+Char(Line feed); $CR)
		$source_t:=Replace string($source_t; Char(Line feed); $CR)
		$lines_c:=Split string($source_t; $CR)

		// Live code is any line that is neither blank, a // comment, nor inside a /* */ block
		$hasLiveCode_b:=False
		$inBlockComment_b:=False
		For ($lineIndex_i; 0; $lines_c.length-1)
			$strippedLine_t:=Fnd_Text_StripSpaces(Replace string($lines_c[$lineIndex_i]; Char(Tab); " "); 1)
			Case of
				: ($inBlockComment_b)
					$inBlockComment_b:=(Position("*/"; $strippedLine_t)=0)
				: (Substring($strippedLine_t; 1; 2)="/*")
					$inBlockComment_b:=(Position("*/"; $strippedLine_t)=0)
				: ((Length($strippedLine_t)>0) && (Substring($strippedLine_t; 1; 2)#"//"))
					$hasLiveCode_b:=True
			End case
		End for

		$markdown_t:="## cs.fnd."+$className_t+$CR+$CR
		$inHeader_b:=False
		$inFunction_b:=False
		$wroteAnyFunction_b:=False

		//MARK:- the class file, line by line

		For ($lineIndex_i; 0; $lines_c.length-1)

			$line_t:=$lines_c[$lineIndex_i]

			// exposed and local are modifiers of the function, not part of its name
			While ((Substring($line_t; 1; 8)="exposed ") || (Substring($line_t; 1; 6)="local "))
				$line_t:=Substring($line_t; Position(" "; $line_t)+1)
			End while

			// Tested by hand rather than with Match regex: measured 2026-08-14, that
			//   command returns False even for a pattern and a string that plainly
			//   agree, so nothing here can rest on it.
			$strippedLine_t:=Fnd_Text_StripSpaces(Replace string($line_t; Char(Tab); " "); 1)

			Case of

					//MARK: the block comment at the top becomes the description

				: ($inHeader_b)

					If (Position("*/"; $line_t)>0)
						$inHeader_b:=False
						$markdown_t:=$markdown_t+$CR

					Else
						// The name and the ruled line under it are the file's own
						//   furniture, not documentation.
						If (($line_t#(" "+$className_t)) && ($line_t#" ------------------"))
							$markdown_t:=$markdown_t+$line_t+$CR
						End if

					End if

				: ((Substring($strippedLine_t; 1; 2)="/*") && Not($wroteAnyFunction_b))
					$inHeader_b:=True

					//MARK: a Function line becomes a heading and a prototype

				: (Substring($line_t; 1; 9)="Function ")

					$signature_t:=Substring($line_t; Length("Function ")+1)
					$functionName_t:=$signature_t

					$position_i:=Position("("; $functionName_t)
					If ($position_i>0)
						$functionName_t:=Substring($functionName_t; 1; $position_i-1)
					End if

					$position_i:=Position("-"; $functionName_t)
					If ($position_i>0)
						$functionName_t:=Substring($functionName_t; 1; $position_i-1)
					End if

					// Hidden functions stay hidden, as they are in code completion.
					If (Substring($functionName_t; 1; 1)="_")
						$inFunction_b:=False

					Else
						$inFunction_b:=True
						$inFunctionBlock_b:=False
						$wroteAnyFunction_b:=True
						$markdown_t:=$markdown_t+"### "+$functionName_t+$CR+$CR
						$markdown_t:=$markdown_t+"```4d"+$CR+$signature_t+$CR+"```"+$CR+$CR
					End if

					//MARK: the comment lines under it become its description

					//MARK: a block comment under a Function does the same job

				: ($inFunctionBlock_b)

					$trimmedLine_t:=$strippedLine_t

					$position_i:=Position("*/"; $trimmedLine_t)
					If ($position_i>0)
						$inFunctionBlock_b:=False
						$trimmedLine_t:=Substring($trimmedLine_t; 1; $position_i-1)
					End if

					$markdown_t:=$markdown_t+$trimmedLine_t+$CR

				: ($inFunction_b && (Substring($strippedLine_t; 1; 2)="/*"))
					// A block comment that opens and closes on one line is a whole description
					$trimmedLine_t:=Substring($strippedLine_t; 3)
					$position_i:=Position("*/"; $trimmedLine_t)
					If ($position_i>0)
						$trimmedLine_t:=Substring($trimmedLine_t; 1; $position_i-1)

					Else
						$inFunctionBlock_b:=True
					End if

					$markdown_t:=$markdown_t+$trimmedLine_t+$CR

				: ($inFunction_b && (Substring($strippedLine_t; 1; 2)="//"))

					$position_i:=Position("//"; $line_t)
					$trimmedLine_t:=Substring($line_t; $position_i+2)

					// A //MARK: divider organises the source; it is not prose.
					If (Position("MARK"; $trimmedLine_t)#1)
						$markdown_t:=$markdown_t+$trimmedLine_t+$CR
					End if

				Else
					// Any other line ends the run of comments under a Function.
					If ($inFunction_b)
						$inFunction_b:=False
						$markdown_t:=$markdown_t+$CR
					End if

			End case

		End for

		//MARK:- one file per class

		// Written through a blob: setText would stamp a UTF-8 byte order mark on the
		//   front, and the mark sits between the start of the file and the first
		//   heading. The pages 4D writes for methods carry no mark either.
		CONVERT FROM TEXT($markdown_t; "UTF-8"; $content_x)
		$page_file:=$documentationFolder_folder.file($className_t+".md")
		If ($hasLiveCode_b)
			$page_file.setContent($content_x)

		Else
			// Nothing to document: drop the page an earlier pass left behind
			If ($page_file.exists)
				$page_file.delete()
			End if

		End if

	End if

End for each
