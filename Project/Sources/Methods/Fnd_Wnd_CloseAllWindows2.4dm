//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_CloseAllWindows2

// This process asks every closeable window to close, one request each, and keeps
//   looking for new ones until none are left, Close All is cancelled, or 30 seconds pass.
// Called as a new process from Fnd_Wnd_CloseAllWindows.
// Called with a window by Fnd_Wnd_CloseWindow, it asks only that window's process, and only
//   asks that window (a prime) once every closeable sibling has closed. Close All is untouched.

// Access: Private

// Parameters:
//   $targetWindow_i : Integer : A prime window to close after its siblings (optional)

// Returns: Nothing

// Created by Dave Batton on Sep 8, 2003
// WBS 30 NOV 2024: Swap to Var and Declare
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($targetWindow_i : Integer)

var $timeout_i; $targetProcess_i : Integer
var $single_b; $siblingsLeft_b; $stillThere_b : Boolean
var $mode_t : Text
var $asked_c; $live_c : Collection
var $entry_o; $other_o : Object

Fnd_Shell_ExcludeFromQuit(Current process name)  // Quitting reaches every window through Fnd_Gen_Quitting anyway.

$single_b:=((Count parameters>=1) && ($targetWindow_i#0))
$timeout_i:=Tickcount+(30*60)  // 30 seconds
$asked_c:=New collection

If ($single_b)
	$mode_t:="one"
	$targetProcess_i:=Window process($targetWindow_i)
Else 
	$mode_t:="all"
End if 

Repeat 
	// Re-read every pass: new windows can appear.
	If ($single_b)
		$live_c:=Fnd_Wnd_Windows(New object("process"; $targetProcess_i)).query("closeable = :1 OR window = :2"; True; $targetWindow_i)
	Else 
		$live_c:=Fnd_Wnd_Windows(New object("closeable"; True))
	End if 
	
	// Windows that may veto go first, then each process's prime.
	For each ($entry_o; $live_c)
		If ($asked_c.indexOf($entry_o.window)=-1)
			
			Case of 
				: (Bool($entry_o.disposable) && Not(Bool($entry_o.prime)))
					// Nothing is sent while the process has a prime: closing that ends the process.
					If ($live_c.query("process = :1 AND prime = :2"; $entry_o.process; True).length=0)
						CALL FORM($entry_o.window; Formula(CANCEL))
						$asked_c.push($entry_o.window)
					End if 
					
				: (Not(Bool($entry_o.prime)))
					CALL FORM($entry_o.window; "Fnd_Wnd_CloseRequest"; $mode_t)
					$asked_c.push($entry_o.window)
					
				Else   // A prime waits for its process's other windows.
					$siblingsLeft_b:=False
					
					For each ($other_o; $live_c)
						If (($other_o.process=$entry_o.process) && Not(Bool($other_o.prime)) && Not(Bool($other_o.disposable)))
							$siblingsLeft_b:=True  // Asked is not enough: one may yet veto, and closing the prime would destroy it
						End if 
					End for each 
					
					If (Not($siblingsLeft_b))
						CALL FORM($entry_o.window; "Fnd_Wnd_CloseRequest"; $mode_t)
						$asked_c.push($entry_o.window)
					End if 
			End case 
		End if 
	End for each 
	
	DELAY PROCESS(Current process; 6)  // A tenth of a second, so the wait does not spin a core
	
	If ($single_b)
		$stillThere_b:=(Fnd_Wnd_Windows(New object("window"; $targetWindow_i)).length>0)
	Else 
		$stillThere_b:=(Fnd_Wnd_Windows(New object("closeable"; True)).length>0)
	End if 
	
Until ((Not($stillThere_b)) || ((Not($single_b)) && Not(Bool(Storage.Fnd.Wnd.closing))) || (Tickcount>$timeout_i))

If (Not($single_b))
	Use (Storage.Fnd.Wnd)
		Storage.Fnd.Wnd.closing:=False
	End use 
End if 
