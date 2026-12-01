//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_OpenWindow (width; height) --> Number
// Alternate parameters: Fnd_Wnd_OpenWindow (left; top; right; bottom)

// Opens a new window centered on the screen or over the frontmost window
//   (depending on the value of Fnd.Wnd.WindowPosition_i).

// Access: Shared

// Parameters:
//   $Fnd_Wnd_Left_i : Longint : Width of the new window
//   $Fnd_Wnd_Top_i : Longint : Height of the new window

// or:
//   $Fnd_Wnd_Left_i : Longint : Global left coordinate
//   $Fnd_Wnd_Top_i : Longint : Global top coordinate
//   $Fnd_Wnd_Right_i : Longint : Global right coordinate
//   $Fnd_Wnd_Bottom_i : Longint : Global bottom coordinate

// Returns:
//   $0 : Longint : The window reference number

// Created by Dave Batton on Jul 14, 2003
// Modified by Dave Batton on Feb 5, 2004
//   Replaced the call to Fnd_Wnd_ResetProcess with just setting the Fnd_Wnd_Initialized_b
//      variable to False.
//   Now we use the window ref of the frontmost window of the current process to center
//      windows over windows, rather than just the frontmost window of any process.
// Modified by Dave Batton on Dec 5, 2004
//   Opening a window from preferences now works properly with a fixed size window.
// Modified by Dave Batton on Dec 11, 2004
//   When opening a window based on a preference position, the window will be stacked
//      if there's already a window in that position.
//   This component should now compile without the presense of the Fnd_Pref component.
// Modified by Dave Batton on Jan 15, 2005
//   If the position has been set to Fnd_Wnd_MacOSXSheet, and we're using 4D 2004, then we'll
//      change the window type to 33, which is 4D 2004's Sheet form window constant value.
//   Now uses a semaphore when accessing the IP arrays.
// Modified by Dave Batton on Apr 23, 2005
//   Now detects if the title, type, or position hasn't been set, and sets default values.
// Modified by Dave Batton on Dec 16, 2005
//   Added some extra protection to make sure a non-modal window isn't displayed over a modal window on Windows.
// Modified by Dave Batton on Jan 2, 2006
//   Added the option to pass l,t,r,b coordinates instead of just height and width.
//   Changed the error handler from Fnd_Gen_DummyMethod to Fnd_Wnd_DummyMethod.
//   Now won't try to set the window position if Fnd_Wnd_Position has been called with an exact position.
//   Changed the semaphore timeout to a variable.
//   Now displays a BugAlert if the semaphore times-out.
// Modified by Wayne Stewart on Sep 14, 2006
//   No longer ignores attempts to set the window type to Resizable sheet window.
// Modified by Guy Algot on (07/02/09) - See ` // Guy Algot (07/02/09)
//   Fixes the problem where a remembered window opens smaller than the size of the layout
// Modified by: Walt Nelson (3/2/10) - Moved Guy's code to bottom of Count parameters=2 end-if
// Mod by Wayne Stewart, (2023-07-26) - Remove check Fnd_Gen_ComponentAvailable("Fnd_Pref")
//   and run Fnd_Pref_GetWindow directly rather than via EXECUTE 
// WBS 7 November 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($Fnd_Wnd_Left_i : Integer; $Fnd_Wnd_Top_i : Integer; $Fnd_Wnd_Right_i : Integer; $Fnd_Wnd_Bottom_i : Integer) : Integer

var $windowRef_i; $width_i; $height_i; $element_i; $backLeft_i; $backTop_i; $backRight_i; $backBottom_i; $left_i; $top_i; $right_i; $bottom_i : Integer
var $seedLeft_i; $seedTop_i; $i : Integer
var $entry_o : Object

Fnd_Wnd_Init  // Before the parameters are stored in Fnd.Wnd

Case of 
	: (Count parameters=2)
		$width_i:=$Fnd_Wnd_Left_i
		$height_i:=$Fnd_Wnd_Top_i
		
	: (Count parameters=4)
		Fnd.Wnd.Left_i:=$Fnd_Wnd_Left_i  // DB060102
		Fnd.Wnd.Top_i:=$Fnd_Wnd_Top_i
		Fnd.Wnd.Right_i:=$Fnd_Wnd_Right_i
		Fnd.Wnd.Bottom_i:=$Fnd_Wnd_Bottom_i
		
	Else 
		Fnd_Gen_BugAlert(Current method name; "The wrong number of parameters has been passed to this method.")
End case 

Fnd_Pref_GetWindow(Fnd.Wnd.PositionPrefName_t; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)


// DB050423 - Set the default window type if none has been set.
If (Fnd.Wnd.WindowType_i=-1)
	Fnd.Wnd.WindowType_i:=Plain window
End if 

// DB050423 - Set the default window title if none has been set.
If (Fnd.Wnd.WindowTitle_t="*")
	Fnd.Wnd.WindowTitle_t:=""
End if 

If (Count parameters=2)
	// DB050423 - Set the default window position if none has been set.
	If (Fnd.Wnd.WindowPosition_i=-1)
		Fnd.Wnd.WindowPosition_i:=Fnd_Wnd_CenterOnScreen
	End if 
	
	If (Fnd.Wnd.WindowPosition_i#6)  // Fnd_Wnd_Exact = These next four variables have already been set by a call to Fnd_Wnd_Position.
		Fnd.Wnd.Left_i:=0
		Fnd.Wnd.Top_i:=0
		Fnd.Wnd.Right_i:=0
		Fnd.Wnd.Bottom_i:=0
		
		// If we're supposed to use the previously saved position, try that first.  If no saved
		//   position is available, this routine will leave the position variables at 0.
		If (Fnd.Wnd.PositionPrefName_t#"")
			Fnd_Pref_GetWindow(Fnd.Wnd.PositionPrefName_t; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)
			Fnd.Wnd.Left_i:=$left_i
			Fnd.Wnd.Top_i:=$top_i
			Fnd.Wnd.Right_i:=$right_i
			Fnd.Wnd.Bottom_i:=$bottom_i
			
			If ((Fnd.Wnd.Left_i#0) & (Fnd.Wnd.Top_i#0))  // Added this test.
				If (Fnd.Wnd.WindowType_i=Plain fixed size window)  // If it's a fixed sized window, use the form size, not the memorized size.
					Fnd.Wnd.Right_i:=Fnd.Wnd.Left_i+$width_i
					Fnd.Wnd.Bottom_i:=Fnd.Wnd.Top_i+$height_i
				End if 
				If ((Fnd.Wnd.WindowPosition_i=Fnd_Wnd_Stacked)\
					 | (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_StackedOnWindow))  // Only do this if the position is set to Stacked.
					$windowRef_i:=Frontmost window
					While ($windowRef_i>0)
						GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; $windowRef_i)
						If (($left_i=Fnd.Wnd.Left_i) & ($top_i=Fnd.Wnd.Top_i))
							Fnd.Wnd.Left_i:=Fnd.Wnd.Left_i+Fnd_Wnd_StackHOffset
							Fnd.Wnd.Top_i:=Fnd.Wnd.Top_i+Fnd_Wnd_StackVOffset
							Fnd.Wnd.Right_i:=Fnd.Wnd.Right_i+Fnd_Wnd_StackHOffset
							Fnd.Wnd.Bottom_i:=Fnd.Wnd.Bottom_i+Fnd_Wnd_StackVOffset
							Fnd_Wnd_MoveOnScreen  // (->Fnd.Wnd.Left_i;->Fnd.Wnd.Top_i;->Fnd.Wnd.Right_i;->Fnd.Wnd.Bottom_i;Fnd.Wnd.WindowType_i)
							If ((Fnd.Wnd.Left_i#$left_i) | (Fnd.Wnd.Top_i#$top_i))  // Prevent endless loops once we're down in the corner of the screen.
								$windowRef_i:=Frontmost window  // Start the check over again.
							Else 
								$windowRef_i:=0
							End if 
						Else 
							$windowRef_i:=Next window($windowRef_i)
						End if 
					End while 
				End if 
			End if 
		End if 
	End if 
	
	Case of 
		: (((Fnd.Wnd.Bottom_i-Fnd.Wnd.Top_i)>10) & ((Fnd.Wnd.Right_i-Fnd.Wnd.Left_i)>10))
			// The position variables are okay. Don't mess with them.
			
		: (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_CenterOnScreen)
			Fnd.Wnd.Left_i:=Int((Screen width-$width_i)/2)
			Fnd.Wnd.Top_i:=Int((Screen height-$height_i)/3)
			
		: ((Fnd.Wnd.WindowPosition_i=Fnd_Wnd_CenterOnWindow)\
			 | (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_MacOSXSheet))  // Center it over the window.
			$windowRef_i:=Fnd_Wnd_GetProcessWindowRef(Current process)  // DB040320
			If ($windowRef_i=0)
				$windowRef_i:=Frontmost window
			End if 
			GET WINDOW RECT($backLeft_i; $backTop_i; $backRight_i; $backBottom_i; $windowRef_i)
			Fnd.Wnd.Left_i:=Int((($backRight_i-$backLeft_i-$width_i)\2))+$backLeft_i
			Fnd.Wnd.Top_i:=Int((($backBottom_i-$backTop_i-$height_i)\3))+$backTop_i
			
		: (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_Stacked)
			$element_i:=Fnd_Wnd_GetNextStackElement
			
			// A slot sits at the seed plus (slot-1) steps. The seed is worked out here, not in Fnd_Wnd_Init, because Menu bar height is not thread-safe.
			If (Is Windows)
				$seedLeft_i:=5
				$seedTop_i:=Menu bar height+Fnd_Wnd_ToolbarHeight+20+14  // Unfortunately we can't determine the window title height.
			Else 
				$seedLeft_i:=2  // Designed so it doesn't shift when zoomed.
				$seedTop_i:=Menu bar height+Fnd_Wnd_ToolbarHeight+20+4  // 20 = window title height.
			End if 
			Fnd.Wnd.Left_i:=$seedLeft_i+(($element_i-1)*Fnd_Wnd_StackHOffset)
			Fnd.Wnd.Top_i:=$seedTop_i+(($element_i-1)*Fnd_Wnd_StackVOffset)
			
		: (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_StackedOnWindow)
			$windowRef_i:=Fnd_Wnd_GetProcessWindowRef(Current process)  // DB040320
			If ($windowRef_i=0)
				$windowRef_i:=Frontmost window
			End if 
			GET WINDOW RECT($backLeft_i; $backTop_i; $backRight_i; $backBottom_i; $windowRef_i)
			Fnd.Wnd.Left_i:=$backLeft_i+Fnd_Wnd_StackHOffset
			Fnd.Wnd.Top_i:=$backTop_i+Fnd_Wnd_StackVOffset
			
		: (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_OnTheLeft)
			Fnd.Wnd.Left_i:=0
			Fnd.Wnd.Top_i:=Int((Screen height-$height_i)/2)
			
		: (Fnd.Wnd.WindowPosition_i=(Fnd_Wnd_OnTheLeft+Fnd_Wnd_AtTheTop))
			Fnd.Wnd.Left_i:=0
			Fnd.Wnd.Top_i:=Menu bar height+Fnd_Wnd_ToolbarHeight
			
		: (Fnd.Wnd.WindowPosition_i=(Fnd_Wnd_OnTheLeft+Fnd_Wnd_AtTheBottom))
			Fnd.Wnd.Left_i:=0
			Fnd.Wnd.Top_i:=Screen height-$height_i
			
		: (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_OnTheRight)
			Fnd.Wnd.Left_i:=Screen width-$width_i
			Fnd.Wnd.Top_i:=(Screen height-$height_i)/2
			
		: (Fnd.Wnd.WindowPosition_i=(Fnd_Wnd_OnTheRight+Fnd_Wnd_AtTheTop))
			Fnd.Wnd.Left_i:=Screen width-$width_i
			Fnd.Wnd.Top_i:=Int((Screen height-$height_i)/2)
			
		: (Fnd.Wnd.WindowPosition_i=(Fnd_Wnd_OnTheRight+Fnd_Wnd_AtTheBottom))
			Fnd.Wnd.Left_i:=Screen width-$width_i
			Fnd.Wnd.Top_i:=Screen height-$height_i
			
		: (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_AtTheTop)
			Fnd.Wnd.Left_i:=Int((Screen width-$width_i)/2)
			Fnd.Wnd.Top_i:=Menu bar height+Fnd_Wnd_ToolbarHeight
			
		: (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_AtTheBottom)
			Fnd.Wnd.Left_i:=Int((Screen width-$width_i)/2)
			Fnd.Wnd.Top_i:=Screen height-$height_i
			
			
			// Title Bar = 57?
			
			//{
			//"Left" : 0,
			//"Top" : 1181,
			//"Right" : 108,
			//"Bottom" : 1440,
			//"windowWidth" : 108,
			//"windowHeight" : 259,
			//"formWidth" : 108,
			//"formHeight" : 259,
			//"screenWidth" : 2560,
			//"screenHeight" : 1440,
			//"menuBar" : 24,
			//"toolbarHeight" : 87
			//}
			
			
			
			
			
			
			
		: (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_RelativeOnTheLeft)
			
		: (Fnd.Wnd.WindowPosition_i=(Fnd_Wnd_RelativeOnTheLeft+Fnd_Wnd_RelativeAtTheTop))
			
		: (Fnd.Wnd.WindowPosition_i=(Fnd_Wnd_RelativeOnTheLeft+Fnd_Wnd_RelativeAtTheBottom))
			
		: (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_RelativeOnTheRight)
			
		: (Fnd.Wnd.WindowPosition_i=(Fnd_Wnd_RelativeOnTheRight+Fnd_Wnd_RelativeAtTheTop))
			
		: (Fnd.Wnd.WindowPosition_i=(Fnd_Wnd_RelativeOnTheRight+Fnd_Wnd_RelativeAtTheBottom))
			
		: (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_RelativeAtTheTop)
			
		: (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_RelativeAtTheBottom)
			
			
			
			
			
	End case 
	
	If ((Fnd.Wnd.Right_i=0) & (Fnd.Wnd.Bottom_i=0))
		Fnd.Wnd.Right_i:=Fnd.Wnd.Left_i+$width_i
		Fnd.Wnd.Bottom_i:=Fnd.Wnd.Top_i+$height_i
	End if 
	// Modified by: Walt Nelson (3/2/10) Moved here to restore window functioning
	// // Guy Algot (07/02/09)
	If ((Fnd.Wnd.Bottom_i-Fnd.Wnd.Top_i)<$height_i)
		Fnd.Wnd.Bottom_i:=Fnd.Wnd.Top_i+$height_i
	End if 
	
	If ((Fnd.Wnd.Right_i-Fnd.Wnd.Left_i)<$width_i)
		Fnd.Wnd.Right_i:=Fnd.Wnd.Left_i+$width_i
	End if 
	// // Guy Algot  end (07/02/09)
	
End if 

If (Fnd.Wnd.WindowPosition_i=Fnd_Wnd_MacOSXSheet)  // DB050114 - Should we display a sheet window if possible?
	If (Application version>="0800")  // DB050114 - Are we using 4D 2004?
		If (Fnd.Wnd.WindowType_i#34)  // WBS060419 - Don't make the change if a resizeable sheet window has been specified.
			Fnd.Wnd.WindowType_i:=33  // DB050114 - 33=Sheet form window - 4D 2004.
		End if 
	End if 
End if 

// DB051216 - Make sure we don't open a non-modal window in front of a modal dialog on Windows.
//   The window will actually open behind the frontmost window, causing all kinds of problems.
If (Is Windows)
	If (Window kind=Modal dialog)
		If ((Fnd.Wnd.WindowType_i#Modal dialog box)\
			 & (Fnd.Wnd.WindowType_i#Movable dialog box))
			Fnd.Wnd.WindowType_i:=Modal dialog box
		End if 
	End if 
End if 

Fnd_Wnd_MoveOnScreen  //(->Fnd.Wnd.Left_i;->Fnd.Wnd.Top_i;->Fnd.Wnd.Right_i;->Fnd.Wnd.Bottom_i;Fnd.Wnd.WindowType_i)

If (Fnd.Wnd.CloseBox_b)
	$windowRef_i:=Open window(Fnd.Wnd.Left_i; Fnd.Wnd.Top_i; Fnd.Wnd.Right_i; Fnd.Wnd.Bottom_i; Fnd.Wnd.WindowType_i; Fnd.Wnd.WindowTitle_t; "Fnd_Wnd_CloseBoxMethod")
Else 
	$windowRef_i:=Open window(Fnd.Wnd.Left_i; Fnd.Wnd.Top_i; Fnd.Wnd.Right_i; Fnd.Wnd.Bottom_i; Fnd.Wnd.WindowType_i; Fnd.Wnd.WindowTitle_t)
End if 

// Record the window in the registry, in the slot reserved for it if it is stacked.
Use (Storage.Fnd.Wnd.windows)
	$entry_o:=Null
	
	If ($element_i>0)
		For ($i; 0; Storage.Fnd.Wnd.windows.length-1)
			If (($entry_o=Null) && (Storage.Fnd.Wnd.windows[$i].window=0) && (Storage.Fnd.Wnd.windows[$i].process=Current process) && (Storage.Fnd.Wnd.windows[$i].slot=$element_i))
				$entry_o:=Storage.Fnd.Wnd.windows[$i]
			End if 
		End for 
	End if 
	
	If ($windowRef_i=0)  // Open window failed, so give the slot back.
		If ($entry_o#Null)
			Storage.Fnd.Wnd.windows.remove(Storage.Fnd.Wnd.windows.indexOf($entry_o))
		End if 
		
	Else 
		If ($entry_o=Null)
			$entry_o:=New shared object("slot"; 0)
			Storage.Fnd.Wnd.windows.push($entry_o)
		End if 
		
		$entry_o.window:=$windowRef_i
		$entry_o.process:=Current process
		$entry_o.processName:=Current process name
		$entry_o.title:=Fnd.Wnd.WindowTitle_t
		$entry_o.inMenu:=False
		$entry_o.closeable:=False
		$entry_o.prime:=False
		$entry_o.disposable:=False
		$entry_o.onClose:=""
	End if 
End use 

If (Bool(Fnd.Wnd.closeOnOpen))
	Fnd.Wnd.closeOnOpen:=False
	If ($windowRef_i#0)
		Fnd_Wnd_Register($windowRef_i; New object("closeable"; True))
	End if
End if

Fnd.Wnd.Initialized_b:=False  // DB040205 - So the variables get reset to their default values.

return $windowRef_i