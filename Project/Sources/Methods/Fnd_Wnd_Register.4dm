//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_Register (window {; options})

// Adds a window to the window registry, or merges the options into its entry if it is
//   already there. Windows opened by Fnd_Wnd_OpenWindow are registered automatically,
//   but are kept out of the Window menu and out of Close All until they opt in.

// The onClose method must be shared ("Shared by components and host database"):
//   Foundation runs it from the component, which cannot see a method that is not.

// Access: Shared

// Parameters:
//   $window_i : Integer : The window reference
//   $options_o : Object : Any of the properties below (optional)
//   $options_o.title : Text : The Window-menu text
//   $options_o.inMenu : Boolean : List the window in the Window menu
//   $options_o.closeable : Boolean : Include the window in Close All
//   $options_o.prime : Boolean : See below
//   $options_o.disposable : Boolean : See below
//   $options_o.onClose : Text : A project method run inside the window when it is asked to
//     close. It decides whether to close (CANCEL) or to veto (Fnd_Wnd_CancelCloseAll).

// Returns: Nothing

// The prime window is the one whose closing lets the process method carry on: the window
//   opened just before a blocking DIALOG (without *), ADD RECORD, MODIFY RECORD, MODIFY SELECTION
//   or DISPLAY SELECTION. Close All asks a process's other windows first and its prime last,
//   because once the prime has gone the process may end and destroy everything else unasked.
//   A process has at most one live prime; a second claim is recorded as not prime.
// Left undeclared, a window registered while no form is running (Current form window is 0)
//   is claimed as prime. That is right for a window registered from process-method level just
//   before the blocking call. Declare prime:False for a window opened with DIALOG(...; *) from
//   process level, because the process carries on after it. Declare prime:True to claim it from
//   inside a form. Registering again never withdraws a prime unless it is declared False.
// A disposable window holds nothing that can be lost, such as a live preview. Close All sends
//   it nothing while its process has a live prime, because closing the prime ends the process
//   and takes it too. Otherwise it is closed with a plain CANCEL, with no onClose and no veto.

// Created by Wayne Stewart (Claude) on 2026-11-03
// ----------------------------------------------------

#DECLARE($window_i : Integer; $options_o : Object)

var $i; $process_i : Integer
var $prime_b; $primeTaken_b : Boolean
var $processName_t : Text
var $entry_o; $other_o : Object

Fnd_Wnd_Init

If (Count parameters<2)
	$options_o:=New object
End if 

$process_i:=Window process($window_i)

If ($process_i>0)  // A window that does not exist cannot be registered.
	$processName_t:=Fnd_Shell_ProcessName($process_i)
	
	Use (Storage.Fnd.Wnd.windows)
		Fnd_Wnd_Purge
		
		// Find the entry, and note whether another window of the process is already prime.
		For ($i; 0; Storage.Fnd.Wnd.windows.length-1)
			$other_o:=Storage.Fnd.Wnd.windows[$i]
			
			If ($other_o.window=$window_i)
				$entry_o:=$other_o
			Else 
				If (($other_o.process=$process_i) && Bool($other_o.prime))
					$primeTaken_b:=True
				End if 
			End if 
		End for 
		
		If ($entry_o=Null)
			$entry_o:=New shared object("window"; $window_i; "process"; $process_i; "processName"; $processName_t; "title"; ""; "inMenu"; False; "closeable"; False; "prime"; False; "disposable"; False; "slot"; 0; "onClose"; "")
			Storage.Fnd.Wnd.windows.push($entry_o)
		End if 
		
		If ($options_o.title#Null)
			$entry_o.title:=$options_o.title
		End if 
		
		If ($options_o.inMenu#Null)
			$entry_o.inMenu:=Bool($options_o.inMenu)
		End if 
		
		If ($options_o.closeable#Null)
			$entry_o.closeable:=Bool($options_o.closeable)
		End if 
		
		If ($options_o.disposable#Null)
			$entry_o.disposable:=Bool($options_o.disposable)
		End if 
		
		If ($options_o.onClose#Null)
			$entry_o.onClose:=$options_o.onClose
		End if 
		
		If ($options_o.prime#Null)
			$prime_b:=Bool($options_o.prime)  // A declared value wins.
		Else 
			$prime_b:=(Bool($entry_o.prime) || ((Current form window=0) && ($process_i=Current process)))  // The heuristic only ever claims, and says nothing about another process's window.
		End if 
		
		$entry_o.prime:=($prime_b && Not($primeTaken_b))  // At most one live prime per process.
		
	End use 
End if 
