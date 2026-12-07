//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_CommandWrapper ($commandToRun_t : Text{; $par1_v{; $par2_v{; $par3_v}}}) --> Variant

// Calls a 4D command whose name has changed between versions, by number.

// Command numbers are stable; their names are not. Command 254 is
// "Get last table number" up to 20 LTS and "Last table number" from 20 R10,
// and 33 commands were renamed between 20 and 21. A tokenised call is immune,
// because 4D resolves it by number - but source written outside the IDE has no
// token, so 4D must resolve it by name, and the wrong spelling becomes an
// undeclared variable. Ask Command name for the current spelling instead.

// Tokens are why existing calls survive, not luck - and that is a setting, not
// a guarantee. Stored tokenless, every rename becomes a load-time name
// resolution.

// The table holds only what Foundation itself calls. A host's own command
// usage is the host developer's to look after, not something to carry here.

// Either spelling may be passed; both map to the same number. Foundation passes
// the oldest one - "Get last table number", not "Last table number" - so that
// the next rename lands in the table here and nowhere else.

// Read the result into a local above the loop rather than calling per pass.
// Every call builds the table below and compiles a formula.

// ```
//   Fnd_Shell_CommandWrapper("Get last table number")           -->  no parameters
//   Fnd_Shell_CommandWrapper("Get last field number"; $table)   -->  one, passed straight
//   Fnd_Shell_CommandWrapper($command; $a; $b; $c)              -->  up to three
//   Fnd_Shell_CommandWrapper($command; New collection($a; $b))  -->  a collection is the list
// ```

// Pass the parameters as they come. A collection in the second position is
//   taken as the whole parameter list, which is how to pass more than three -
//   so a command whose own first parameter is a collection cannot be wrapped.
//   None of the commands in the table below is such a command.

// Only commands that return a value can be wrapped. An ALL-CAPS procedure
// returning through output parameters - PROCESS PROPERTIES, MOUSE POSITION -
// cannot be called this way. Build the call with Command name instead, as
// Fnd_Date_CalendarEventHandler does.

// Access: Shared

// Parameters:
//   $commandToRun_t : Text : The command name, in any version's spelling
//   $par1_v : Variant : First parameter, or a collection holding all of them (optional)
//   $par2_v : Variant : Second parameter (optional)
//   $par3_v : Variant : Third parameter (optional)

// Returns:
//   $result_v : Variant : Whatever the command returns, or Null if it is not known here

// Created by Wayne Stewart on 2026-08-10
// ----------------------------------------------------

#DECLARE($commandToRun_t : Text; $par1_v : Variant; $par2_v : Variant; $par3_v : Variant)->$result_v : Variant

var $numbers_o; $commandFormula_o : Object
var $parameters_c; $placeholders_c : Collection
var $commandName_t; $formulaText_t : Text
var $commandNumber_i; $parameter_i; $numberOfParameters_i : Integer

// Every spelling a caller might use, old and new, against the stable number.
$numbers_o:=New object
$numbers_o["Get last table number"]:=254
$numbers_o["Last table number"]:=254
$numbers_o["Get last field number"]:=255
$numbers_o["Last field number"]:=255
$numbers_o["Get process activity"]:=1495
$numbers_o["Process activity"]:=1495
$numbers_o["Get call chain"]:=1662
$numbers_o["Call chain"]:=1662
$numbers_o["Get application info"]:=1599
$numbers_o["Application info"]:=1599

$parameters_c:=New collection
$numberOfParameters_i:=Count parameters

If ($numberOfParameters_i>=2)

	Case of
		: (Value type($par1_v)=Is collection)
			$parameters_c:=$par1_v

			// The object form this method was published with on 2026-08-10. Kept
			//   because withdrawing a published shape is what breaks hosts, not
			//   because anything should be written this way now.
		: ((Value type($par1_v)=Is object) && ($par1_v.parameters#Null))
			$parameters_c:=$par1_v.parameters

		Else
			$parameters_c.push($par1_v)

			If ($numberOfParameters_i>=3)
				$parameters_c.push($par2_v)

			End if

			If ($numberOfParameters_i>=4)
				$parameters_c.push($par3_v)

			End if

	End case

End if

$commandNumber_i:=Num($numbers_o[$commandToRun_t])

If ($commandNumber_i=0)

	// A misspelt selector would otherwise return Null, which the caller reads as
	//   zero and loops over nothing. Silent, and indistinguishable from a table
	//   that really has no records.
	Fnd_Gen_BugAlert(Current method name; "No command number is known for \""+$commandToRun_t+"\".")

Else
	$commandName_t:=Command name($commandNumber_i)

	If ($commandName_t="")

		// The number exists but this 4D does not have the command. Fails the same
		//   silent way, so it is raised the same way.
		Fnd_Gen_BugAlert(Current method name; "Command "+String($commandNumber_i)+" is not available in this version of 4D ("+Application version+").")

	Else
		$placeholders_c:=New collection

		// The placeholders have to be in the formula text. apply() supplies the
		//   values as $1..$n, but a formula that never names them calls the
		//   command with no arguments at all.
		For ($parameter_i; 1; $parameters_c.length)
			$placeholders_c.push("$"+String($parameter_i))

		End for

		If ($parameters_c.length=0)
			$formulaText_t:=$commandName_t

		Else
			$formulaText_t:=$commandName_t+"("+$placeholders_c.join("; ")+")"

		End if

		$commandFormula_o:=Formula from string($formulaText_t)

		If ($parameters_c.length=0)
			$result_v:=$commandFormula_o.call()

		Else
			$result_v:=$commandFormula_o.apply(Null; $parameters_c)

		End if

	End if

End if
