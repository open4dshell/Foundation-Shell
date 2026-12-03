//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookMerge ($state_o : Object; $action_t : Text) --> $result_t : Text

// Merge by Hand, for the hook review window. $state_o is a hook's review state (a result of
//   Fnd_Gen_HookUpdate that Fnd_Gen_HookPropose has completed: name, hostText). Pass Null for
//   "cleanup". $action_t is:
//     "open"    : writes Foundation's current template into the hook, with a banner above it (the
//                 gap where the developer's code goes lies between the template's arrow lines),
//                 and the developer's original
//                 code into the method ___111_HookTemporary; then opens both in the Method Editor,
//                 the hook on the left half of the screen with the cursor in the gap, the
//                 temporary method on the right. The original is backed up first (see
//                 Fnd_Gen_HookApply). Returns "opened"; "busy" if the hook or the temporary
//                 method is open in the Method Editor (nothing is written); "failed" if the
//                 template has no "Your code" markers or a write did not take
//     "finish"  : once the developer has closed both windows, removes the banner from the hook; the
//                 arrow lines stay. Returns "finished"; "open" if either method is still open
//                 in the Method Editor; "empty" if nothing but blanks and arrows lie between the
//                 markers (nothing is written); "nobanner" if the hook has no banner; "failed"
//     "strip"   : as "finish", but removes the banner even when the gap is empty
//     "cleanup" : deletes ___111_HookTemporary. Returns "removed"; "manual" in a binary
//                 database, where the developer must delete it by hand; "open" if it is open in
//                 the Method Editor; "none" if it does not exist
//   The banner wording is at the top of the method. Where the state has aliases (see
//   Fnd_Gen_HookPropose) the banner lists them and the simplest edit for each. Call it only after the developer has agreed.

// Access: Private

// Parameters:
//   $state_o  : Object : A hook review state; Null for "cleanup"
//   $action_t : Text   : "open", "finish", "strip" or "cleanup"

// Returns:
//   $result_t : Text : The result word for the action

// Created by Wayne Stewart (Claude) on 2026-12-02
// Wayne Stewart (Claude), 2026-12-03 - The banner names the parameters the code uses (state.aliases), with the simplest edit; the code itself is never changed
// Wayne Stewart (Claude), 2026-12-03 - The template carries its own arrow lines: open keeps them, finish and strip remove only the banner
// ----------------------------------------------------

#DECLARE($state_o : Object; $action_t : Text)->$result_t : Text

var $aliasSameLine_t; $aliasSameSimplest_t; $aliasLine_t; $aliasSimplest_t; $first_t; $old_t; $new_t; $simplest_t; $tempName_t; $slashes_t; $keepKey_t; $cr_t; $oldHandler_t; $hookName_t : Text
var $hostText_t; $template_t; $tempText_t; $hookText_t; $readBack_t; $line_t; $item_t; $suffix_t; $title_t : Text
var $keepTop_c; $keepDeclare_c; $keepTail_c; $tempTop_c; $tempBottom_c : Collection
var $lines_c; $bodyLines_c; $tplLines_c; $out_c; $kept_c; $names_c; $refs_c : Collection
var $ok_b; $hasCode_b; $inGap_b; $inRun_b; $matches_b : Boolean
var $i; $j; $n; $startIdx_i; $endIdx_i; $keyIdx_i; $last_i; $numLines_i; $arrowIdx_i; $tplArrow_i; $line_i : Integer
var $winRef_i; $tries_i; $suffixLength_i; $titleLength_i; $paneWidth_i; $top_i; $bottom_i; $left_i : Integer
var $areaLeft_i; $areaTop_i; $areaRight_i; $areaBottom_i : Integer
var $alias_o : Object
var $file : 4D.File

//MARK:- banner texts (reword here)
$keepTop_c:=New collection("THIS IS THE METHOD YOU WILL KEEP"; "PLEASE COPY AND PASTE YOUR CODE FROM"; "THE TEMPORARY METHOD TO THE RIGHT"; "INTO THE GAP BETWEEN THE ARROWS.")
// Only when the template has a #DECLARE line
$keepDeclare_c:=New collection("REPLACE $0, $1, ETC. IN YOUR CODE WITH"; "THE NAMES IN THE #DECLARE LINE BELOW,"; "AND LEAVE OUT THEIR C_ DECLARATIONS.")
// Per parameter the code uses, from the state's aliases. {{param}}, {{name}}: as in the review
//   window; {{old}}, {{new}}: the line in the developer's code and the same line as it should be.
//   The two texts go on one line, or two if it would pass 90 characters
$aliasLine_t:="{{param}} IS NOW {{name}}."
$aliasSameLine_t:="{{param}} IS NOW {{name}}, THE SAME VARIABLE AS YOUR {{local}}."  // The local has the new name: the copying line only has to go
$aliasSameSimplest_t:="SIMPLEST: DELETE  {{old}}"
$aliasSimplest_t:="SIMPLEST: CHANGE  {{old}}  TO  {{new}}"  // Only when the code copies the parameter to a local
$keepTail_c:=New collection("WHEN YOU ARE FINISHED, CLOSE BOTH WINDOWS."; "THE TEMPORARY METHOD WILL BE DELETED"; "AND THIS COMMENT BLOCK REMOVED.")
// The hook's name goes between these two
$tempTop_c:=New collection("THIS IS YOUR ORIGINAL METHOD")
$tempBottom_c:=New collection("COPY FROM HERE INTO THE METHOD ON THE LEFT."; "YOU MAY EDIT THIS COPY FIRST, E.G. FIND AND REPLACE $0.")

$tempName_t:="___111_HookTemporary"
$keepKey_t:=String($keepTop_c[0])
$cr_t:=Char(Carriage return)
$slashes_t:=("/"*40)

$result_t:="failed"

If ($state_o#Null)
	$hookName_t:=String($state_o.name)
End if

Case of
	: ($action_t="open")

		If ((Length($hookName_t)>0) && (Fnd_Gen_HookIsOpen($hookName_t) || Fnd_Gen_HookIsOpen($tempName_t)))
			$result_t:="busy"

		Else
			$ok_b:=(Length($hookName_t)>0)

			//MARK:- the template, which carries the arrows round its gap
			$template_t:=Fnd_Gen_HookTemplate($hookName_t)
			$tplLines_c:=Split string($template_t; $cr_t)
			$startIdx_i:=-1
			$endIdx_i:=-1
			$tplArrow_i:=-1

			For ($i; 0; ($tplLines_c.length-1))

				If (($startIdx_i<0) && (Position("//MARK:- Your code"; String($tplLines_c[$i]))=1))
					$startIdx_i:=$i
				End if

				If (($endIdx_i<0) && (Position("//MARK:- End of your code"; String($tplLines_c[$i]))=1))
					$endIdx_i:=$i
				End if

				If (($tplArrow_i<0) && (Position("//▼"; String($tplLines_c[$i]))=1))
					$tplArrow_i:=$i
				End if
			End for

			$ok_b:=($ok_b && ($startIdx_i>=0) && ($endIdx_i>$startIdx_i) && ($tplArrow_i>$startIdx_i) && ($tplArrow_i<$endIdx_i))

			If ($ok_b)
				$out_c:=New collection($slashes_t)

				For each ($item_t; $keepTop_c)
					$out_c.push("// "+$item_t)
				End for each

				If (Position("#DECLARE"; $template_t)>0)

					For each ($item_t; $keepDeclare_c)
						$out_c.push("// "+$item_t)
					End for each
				End if

				If (($state_o.aliases#Null) && ($state_o.aliases.length>0))

					For each ($alias_o; $state_o.aliases)
						$first_t:=Replace string(Replace string($aliasLine_t; "{{param}}"; String($alias_o.param); *); "{{name}}"; String($alias_o.name); *)

						If (Bool($alias_o.same))
							$old_t:=(String($alias_o.local)+":="+String($alias_o.param))

							If (String($alias_o.param)="$0")
								$old_t:=("$0:="+String($alias_o.local))
							End if

							$out_c.push("// "+Replace string(Replace string(Replace string($aliasSameLine_t; "{{param}}"; String($alias_o.param); *); "{{name}}"; String($alias_o.name); *); "{{local}}"; String($alias_o.local); *))
							$out_c.push("// "+Replace string($aliasSameSimplest_t; "{{old}}"; $old_t; *))

						Else

							If (Length(String($alias_o.local))=0)
								$out_c.push("// "+$first_t)

							Else

								If (String($alias_o.param)="$0")
									$old_t:=("$0:="+String($alias_o.local))
									$new_t:=(String($alias_o.name)+":="+String($alias_o.local))

								Else
									$old_t:=(String($alias_o.local)+":="+String($alias_o.param))
									$new_t:=(String($alias_o.local)+":="+String($alias_o.name))
								End if

								$simplest_t:=Replace string(Replace string($aliasSimplest_t; "{{old}}"; $old_t; *); "{{new}}"; $new_t; *)

								If (Length(($first_t+" "+$simplest_t))>90)
									$out_c.push("// "+$first_t)
									$out_c.push("// "+$simplest_t)

								Else
									$out_c.push("// "+$first_t+" "+$simplest_t)
								End if
							End if
						End if

					End for each
				End if

				For each ($item_t; $keepTail_c)
					$out_c.push("// "+$item_t)
				End for each

				$out_c.push($slashes_t)
				$out_c.push("")
				$out_c:=$out_c.concat($tplLines_c)
				$hookText_t:=$out_c.join($cr_t)

				//MARK:- the developer's original, without its attributes line, under the temporary banner
				$hostText_t:=Replace string(Replace string(String($state_o.hostText); Char(Carriage return)+Char(Line feed); $cr_t; *); Char(Line feed); $cr_t; *)
				$lines_c:=Split string($hostText_t; $cr_t)

				If (($lines_c.length>0) && (Position("//%attributes"; String($lines_c[0]))>0) && (Position("//%attributes"; String($lines_c[0]))<3))
					$bodyLines_c:=$lines_c.slice(1)

				Else
					$bodyLines_c:=$lines_c
				End if

				$out_c:=New collection("//%attributes = {\"lang\":\"en\"}"; $slashes_t)

				For each ($item_t; $tempTop_c)
					$out_c.push("// "+$item_t)
				End for each

				$out_c.push("// "+$hookName_t)

				For each ($item_t; $tempBottom_c)
					$out_c.push("// "+$item_t)
				End for each

				$out_c.push($slashes_t)
				$out_c.push("")
				$tempText_t:=$out_c.concat($bodyLines_c).join($cr_t)
			End if

			//MARK:- write the temporary method, then the hook (Fnd_Gen_HookApply backs the original up first)
			If ($ok_b)
				$oldHandler_t:=Method called on error
				ON ERR CALL("Fnd_Gen_SilentError")
				METHOD SET CODE($tempName_t; $tempText_t; *)
				METHOD GET CODE($tempName_t; $readBack_t; 0; *)
				ON ERR CALL($oldHandler_t)
				$ok_b:=(Position($hookName_t; $readBack_t)>0)
			End if

			If ($ok_b)
				$ok_b:=Fnd_Gen_HookApply($state_o; "code"; $hookText_t)
			End if

			//MARK:- open the windows: the temporary method first, the hook last
			If ($ok_b)
				// The editor hides the attributes line; the cursor goes on the blank line below the first arrow
				$readBack_t:=""
				$oldHandler_t:=Method called on error
				ON ERR CALL("Fnd_Gen_SilentError")
				METHOD GET CODE($hookName_t; $readBack_t; 0; *)
				ON ERR CALL($oldHandler_t)
				$lines_c:=Split string(Replace string(Replace string($readBack_t; Char(Carriage return)+Char(Line feed); $cr_t; *); Char(Line feed); $cr_t; *); $cr_t)
				$arrowIdx_i:=-1

				For ($i; 0; ($lines_c.length-1))

					If (($arrowIdx_i<0) && (Position("//▼"; String($lines_c[$i]))=1))
						$arrowIdx_i:=$i
					End if
				End for

				$line_i:=1

				If ($arrowIdx_i>=0)

					If ((Position("//%attributes"; String($lines_c[0]))>0) && (Position("//%attributes"; String($lines_c[0]))<3))
						$line_i:=($arrowIdx_i+1)

					Else
						$line_i:=($arrowIdx_i+2)
					End if
				End if

				// METHOD OPEN PATH is asynchronous: open each, then wait for its window
				$names_c:=New collection($tempName_t; $hookName_t)
				$refs_c:=New collection

				For ($n; 0; 1)
					$oldHandler_t:=Method called on error
					ON ERR CALL("Fnd_Gen_SilentError")

					If ($n=0)
						METHOD OPEN PATH($tempName_t; *)

					Else
						METHOD OPEN PATH($hookName_t; $line_i; *)
					End if

					ON ERR CALL($oldHandler_t)

					$suffix_t:=(": "+String($names_c[$n]))
					$suffixLength_i:=Length($suffix_t)
					$winRef_i:=0
					$tries_i:=0

					While (($winRef_i=0) && ($tries_i<20))
						ARRAY LONGINT($windows_ai; 0)
						WINDOW LIST($windows_ai; *)
						$j:=1

						While (($j<=Size of array($windows_ai)) && ($winRef_i=0))
							$title_t:=Get window title($windows_ai{$j})
							$titleLength_i:=Length($title_t)

							// Exact comparisons: "=" would honour an "@" in a name
							$matches_b:=(Compare strings($title_t; String($names_c[$n]); sk char codes)=0)

							If (Not($matches_b) && ($titleLength_i>=$suffixLength_i))
								$matches_b:=(Compare strings(Substring($title_t; ($titleLength_i-$suffixLength_i)+1); $suffix_t; sk char codes)=0)
							End if

							If ($matches_b)
								$winRef_i:=$windows_ai{$j}
							End if

							$j:=$j+1
						End while

						$tries_i:=$tries_i+1

						If (($winRef_i=0) && ($tries_i<20))
							DELAY PROCESS(Current process; 6)
						End if
					End while

					$refs_c.push($winRef_i)
				End for

				// The hook in the left half of the work area, the temporary method in the right half
				SCREEN COORDINATES($areaLeft_i; $areaTop_i; $areaRight_i; $areaBottom_i; Menu bar screen; Screen work area)
				$paneWidth_i:=(($areaRight_i-$areaLeft_i)\2)
				$top_i:=(($areaTop_i+Tool bar height)+28)
				$bottom_i:=($areaBottom_i-4)

				For ($n; 0; 1)

					If (Num($refs_c[$n])>0)  // A window not found is skipped

						If ($n=1)
							$left_i:=$areaLeft_i

						Else
							$left_i:=($areaLeft_i+$paneWidth_i)
						End if

						SET WINDOW RECT($left_i; $top_i; ($left_i+$paneWidth_i); $bottom_i; Num($refs_c[$n]); *)
					End if
				End for

				$result_t:="opened"
			End if
		End if

	: (($action_t="finish") || ($action_t="strip"))

		If (($hookName_t#"") && (Fnd_Gen_HookIsOpen($hookName_t) || Fnd_Gen_HookIsOpen($tempName_t)))
			$result_t:="open"

		Else
			$hostText_t:=""
			$oldHandler_t:=Method called on error
			ON ERR CALL("Fnd_Gen_SilentError")
			METHOD GET CODE($hookName_t; $hostText_t; 0; *)
			ON ERR CALL($oldHandler_t)
			$hostText_t:=Replace string(Replace string($hostText_t; Char(Carriage return)+Char(Line feed); $cr_t; *); Char(Line feed); $cr_t; *)
			$lines_c:=Split string($hostText_t; $cr_t)

			// The attributes line stays with the method; Fnd_Gen_HookApply puts it back
			If (($lines_c.length>0) && (Position("//%attributes"; String($lines_c[0]))>0) && (Position("//%attributes"; String($lines_c[0]))<3))
				$lines_c:=$lines_c.slice(1)
			End if

			$numLines_i:=$lines_c.length

			Case of
				: (Length($hostText_t)=0)
					$result_t:="failed"

				: (Position($keepKey_t; $hostText_t)=0)
					$result_t:="nobanner"

				Else
					//MARK:- is anything but blanks and arrows between the markers?
					$hasCode_b:=False
					$inGap_b:=False

					For ($i; 0; ($numLines_i-1))
						$line_t:=String($lines_c[$i])

						If (Position("//MARK:- End of your code"; $line_t)=1)
							$inGap_b:=False
						End if

						If ($inGap_b && (Length(Replace string(Replace string($line_t; Char(Tab); ""); " "; ""))>0) && (Position("//▼"; $line_t)#1) && (Position("//▲"; $line_t)#1))
							$hasCode_b:=True
						End if

						If (Position("//MARK:- Your code"; $line_t)=1)
							$inGap_b:=True
						End if
					End for

					If (($action_t="finish") && Not($hasCode_b))
						$result_t:="empty"

					Else
						//MARK:- the banner (the arrow lines stay): the first 40-slash line, among the leading comment and blank lines, with the key in the next 12 lines, through the next 40-slash line
						$startIdx_i:=-1
						$endIdx_i:=-1
						$keyIdx_i:=-1
						$inRun_b:=True
						$j:=0

						While (($j<$numLines_i) && $inRun_b && ($endIdx_i<0))
							$line_t:=String($lines_c[$j])

							If ((Length(Replace string(Replace string($line_t; Char(Tab); ""); " "; ""))=0) || (Position("//"; $line_t)=1))

								If ($startIdx_i<0)

									If ($line_t=$slashes_t)
										$last_i:=($j+12)

										If ($last_i>($numLines_i-1))
											$last_i:=($numLines_i-1)
										End if

										For ($i; ($j+1); $last_i)

											If (($keyIdx_i<0) && (Position($keepKey_t; String($lines_c[$i]))>0))
												$keyIdx_i:=$i
											End if
										End for

										If ($keyIdx_i>=0)
											$startIdx_i:=$j
										End if
									End if

								Else

									If (($j>$keyIdx_i) && ($line_t=$slashes_t))
										$endIdx_i:=$j
									End if
								End if

								$j:=$j+1

							Else
								$inRun_b:=False
							End if
						End while

						If ($endIdx_i>=0)

							If ((($endIdx_i+1)<$numLines_i) && (Length(String($lines_c[$endIdx_i+1]))=0))
								$endIdx_i:=$endIdx_i+1  // And one blank line after it
							End if

							$kept_c:=$lines_c.slice(0; $startIdx_i).concat($lines_c.slice($endIdx_i+1))

							If (Fnd_Gen_HookApply($state_o; "code"; $kept_c.join($cr_t)))
								$result_t:="finished"
							End if
						End if
					End if
			End case
		End if

	: ($action_t="cleanup")

		If (Fnd_Gen_HookIsOpen($tempName_t))
			$result_t:="open"

		Else

			If (File(Structure file(*); fk platform path).extension#".4DProject")
				$result_t:="manual"

			Else
				$file:=Folder(Get 4D folder(Database folder; *); fk platform path).folder("Project/Sources/Methods").file($tempName_t+".4dm")

				If ($file.exists)
					$file.delete()
					RELOAD PROJECT
					$result_t:="removed"

				Else
					$result_t:="none"
				End if
			End if
		End if
End case
