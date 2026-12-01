//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Wnd

// Tests Fnd_Wnd: the window registry in Storage.Fnd.Wnd that replaced the
//   interprocess variables (FND-54), and the behaviour that was characterised before.

// Covered: the cascade slots behind Fnd_Wnd_GetNextStackElement and the registration
//   that Fnd_Wnd_OpenWindow does, Fnd_Wnd_Register, _Unregister and _Windows (with the
//   prime rule and filters), the purge, Fnd_Wnd_MoveOnScreen (by pointer, by object and
//   with no parameters), Fnd_Wnd_SendCloseRequests, Fnd_Wnd_CloseNow,
//   Fnd_Wnd_CancelCloseAll and Fnd_Wnd_CloseAllWindows.
// Not covered: the Window menu (Fnd_Menu_Window_Add and _Remove rebuild the real
//   menu bar) and a window being asked to close, which needs a running form.

// The registry is shared, so its windows and closing flag are saved first and put
//   back at the end, and the registry is emptied for the run. Real windows are opened
//   only in this process, at most two at once, one at a time, and closed last-opened
//   first with a bare CLOSE WINDOW. The close-all worker is only ever given entries for
//   a window that does not exist, so it asks nobody.

// Access: Private

// Created by Wayne Stewart (Claude) on 2026-11-03
// ----------------------------------------------------

var $saveWindows_c; $windows_c : Collection
var $saveClosing_b; $completed_b; $windowsOpen_b : Boolean
var $element_i; $windowA_i; $windowB_i; $ghostWindow_i; $processOneWindow_i : Integer
var $left_i; $top_i; $right_i; $bottom_i : Integer
var $originX_i; $originY_i; $screenWidth_i; $screenHeight_i : Integer
var $minLeft_i; $maxRight_i; $minTop_i; $maxBottom_i; $topBorder_i; $sideBorder_i; $menuBar_i : Integer
var $width_i; $height_i; $ghost_i : Integer
var $leftScreen_i; $leftOriginX_i; $leftOriginY_i; $leftMenuBar_i; $leftMinLeft_i; $leftMinTop_i; $i; $screenCount_i : Integer
var $firstLeft_i; $firstTop_i; $secondLeft_i; $secondTop_i : Integer
var $block_o; $entry_o : Object

Fnd_Wnd_Init

// Save everything that is about to be changed, then start from an empty registry.
$saveWindows_c:=Storage.Fnd.Wnd.windows.copy()
$saveClosing_b:=Bool(Storage.Fnd.Wnd.closing)

Use (Storage.Fnd.Wnd.windows)
	Storage.Fnd.Wnd.windows.clear()
End use 
Use (Storage.Fnd.Wnd)
	Storage.Fnd.Wnd.closing:=False
End use 

// A window reference that does not exist, which the purge always drops.
$ghostWindow_i:=999999999

// Headless 4D (the build scripts' test run) cannot open a window: Open window returns 0. The
//   sections that need real windows are then skipped rather than failed.
$windowA_i:=Open window(-1000; -1000; -900; -900; Plain window; "Test_Fnd_Wnd probe")
$windowsOpen_b:=($windowA_i#0)

If ($windowsOpen_b)
	CLOSE WINDOW
End if 

// A process number that is not running.
$ghost_i:=32000
While ((Process state($ghost_i)>=0) && ($ghost_i>20000))
	$ghost_i:=$ghost_i-1
End while 

//MARK:- the cascade: slots are reserved as they are handed out

$element_i:=Fnd_Wnd_GetNextStackElement
Fnd_Test_Assert($element_i=1; "the first call should hand out slot 1 but hands out "+String($element_i))

// FND-54: changed from 1 to 2. The old stack handed an unclaimed slot out again; the slot is now reserved in the registry at once, so two processes can never get the same one.
$element_i:=Fnd_Wnd_GetNextStackElement
Fnd_Test_Assert($element_i=2; "slot 1 is reserved by the first call, so the second call should give 2 but gives "+String($element_i))

$windows_c:=Fnd_Wnd_Windows()
Fnd_Test_Assert($windows_c.length=2; "the registry should hold the two reservations but holds "+String($windows_c.length))
Fnd_Test_Assert(($windows_c[0].slot=1) && ($windows_c[0].window=0) && ($windows_c[0].process=Current process); "a reservation should be slot 1, window 0, this process but is "+JSON Stringify($windows_c[0]))
Fnd_Test_Assert(($windows_c[1].slot=2) && ($windows_c[1].window=0); "the second reservation should be slot 2, window 0 but is "+JSON Stringify($windows_c[1]))

// A reservation whose process has gone is dropped by the purge.
Use (Storage.Fnd.Wnd.windows)
	Storage.Fnd.Wnd.windows.clear()
	Storage.Fnd.Wnd.windows.push(New shared object("window"; 0; "process"; $ghost_i; "slot"; 7))
End use 
Fnd_Test_Assert(Fnd_Wnd_Windows().length=0; "a reservation for a process that is not running should be purged but "+String(Fnd_Wnd_Windows().length)+" remain")

//MARK:- the cascade: positions follow the slot, through Fnd_Wnd_OpenWindow

Use (Storage.Fnd.Wnd.windows)
	Storage.Fnd.Wnd.windows.clear()
End use 

Fnd_Wnd_Title("Test_Fnd_Wnd first")
Fnd_Wnd_Position(Fnd_Wnd_Stacked)
$windowA_i:=Fnd_Wnd_OpenWindow(200; 150)
Fnd_Test_Assert((Not($windowsOpen_b)) || ($windowA_i#0); "the first stacked window should have opened but the reference is 0")

If ($windowA_i#0)
	GET WINDOW RECT($firstLeft_i; $firstTop_i; $right_i; $bottom_i; $windowA_i)
	
	Fnd_Wnd_Position(Fnd_Wnd_Stacked)
	$windowB_i:=Fnd_Wnd_OpenWindow(200; 150)
	Fnd_Test_Assert($windowB_i#0; "the second stacked window should have opened but the reference is 0")
	
	If ($windowB_i#0)
		GET WINDOW RECT($secondLeft_i; $secondTop_i; $right_i; $bottom_i; $windowB_i)
		Fnd_Test_Assert(($secondLeft_i-$firstLeft_i)=Fnd_Wnd_StackHOffset; "the second window should sit "+String(Fnd_Wnd_StackHOffset)+" right of the first but is "+String($secondLeft_i-$firstLeft_i))
		Fnd_Test_Assert(($secondTop_i-$firstTop_i)=Fnd_Wnd_StackVOffset; "the second window should sit "+String(Fnd_Wnd_StackVOffset)+" below the first but is "+String($secondTop_i-$firstTop_i))
		
		$windows_c:=Fnd_Wnd_Windows()
		Fnd_Test_Assert($windows_c.length=2; "OpenWindow should leave one entry per window, and no reservation, but the registry holds "+String($windows_c.length))
		
		$entry_o:=Fnd_Wnd_Windows(New object("window"; $windowA_i)).first()
		Fnd_Test_Assert($entry_o#Null; "the first window should be registered")
		
		If ($entry_o#Null)
			Fnd_Test_Assert(($entry_o.slot=1) && ($entry_o.process=Current process) && ($entry_o.processName=Current process name); "the first window should be in slot 1 of this process but is "+JSON Stringify($entry_o))
			Fnd_Test_Assert(($entry_o.title="Test_Fnd_Wnd first") && Not($entry_o.inMenu) && Not($entry_o.closeable) && Not($entry_o.prime) && Not($entry_o.disposable) && ($entry_o.onClose=""); "a new window should carry its title and stay out of the menu and Close All but is "+JSON Stringify($entry_o))
		End if 
		
		Fnd_Test_Assert(Fnd_Wnd_Windows(New object("window"; $windowB_i)).first().slot=2; "the second window should be in slot 2")
		
		CLOSE WINDOW  // B
	End if 
	
	CLOSE WINDOW  // A
End if 

Fnd_Test_Assert(Fnd_Wnd_Windows().length=0; "with both windows closed the purge should leave nothing but "+String(Fnd_Wnd_Windows().length)+" remain")

//MARK:- the cascade: the next slot is the highest one held, plus one

// A window in slot 1, a hole in slot 2 (a window that has closed) and a window in slot 3.
$windowA_i:=Open window(100; 100; 300; 250; Plain window; "Test_Fnd_Wnd A")
Fnd_Test_Assert((Not($windowsOpen_b)) || ($windowA_i#0); "window A should have opened but the reference is 0")

If ($windowA_i#0)
	$windowB_i:=Open window(120; 120; 320; 270; Plain window; "Test_Fnd_Wnd B")
	Fnd_Test_Assert($windowB_i#0; "window B should have opened but the reference is 0")
	
	If ($windowB_i#0)
		Use (Storage.Fnd.Wnd.windows)
			Storage.Fnd.Wnd.windows.push(New shared object("window"; $windowA_i; "process"; Current process; "slot"; 1))
			Storage.Fnd.Wnd.windows.push(New shared object("window"; $ghostWindow_i; "process"; Current process; "slot"; 2))
			Storage.Fnd.Wnd.windows.push(New shared object("window"; $windowB_i; "process"; Current process; "slot"; 3))
		End use 
		
		// FND-54: unchanged in effect. The old code also took the last stack element still in use, plus one, so a hole is not refilled.
		$element_i:=Fnd_Wnd_GetNextStackElement
		Fnd_Test_Assert($element_i=4; "with slots 1 and 3 in use and 2 closed the next slot should be 4 but is "+String($element_i))
		Fnd_Test_Assert(Fnd_Wnd_Windows().length=3; "the dead entry in slot 2 should be purged and slot 4 reserved, leaving 3 entries, but "+String(Fnd_Wnd_Windows().length)+" remain")
		
		CLOSE WINDOW  // B
		
		// Slot 4 is still reserved. Drop the reservation, as OpenWindow does when Open window fails, so the next slot is worked out from the windows alone.
		Use (Storage.Fnd.Wnd.windows)
			For ($i; Storage.Fnd.Wnd.windows.length-1; 0; -1)
				If (Storage.Fnd.Wnd.windows[$i].window=0)
					Storage.Fnd.Wnd.windows.remove($i)
				End if 
			End for 
		End use 
		
		$element_i:=Fnd_Wnd_GetNextStackElement
		Fnd_Test_Assert($element_i=2; "with B closed and only A in slot 1 the next slot should be 2 but is "+String($element_i))
	End if 
	
	CLOSE WINDOW  // A
	
	Use (Storage.Fnd.Wnd.windows)
		Storage.Fnd.Wnd.windows.clear()
	End use 
	
	$element_i:=Fnd_Wnd_GetNextStackElement
	Fnd_Test_Assert($element_i=1; "with every window closed the first slot (1) should be handed out again but the call gives "+String($element_i))
End if 

Use (Storage.Fnd.Wnd.windows)
	Storage.Fnd.Wnd.windows.clear()
End use 

//MARK:- Fnd_Wnd_MoveOnScreen: the screen it measures against

// The method reads the screens live on macOS (the main screen's rectangle,
//   the corner test choosing the screen) and Screen width/height from the origin 0
//   on Windows. The expectations come from the same sources, so they hold on any monitor.
If (Is macOS)
	$screenCount_i:=Count screens
	ARRAY LONGINT($screenMap_ai; 4; $screenCount_i)
	For ($i; 1; $screenCount_i)
		SCREEN COORDINATES($left_i; $top_i; $right_i; $bottom_i; $i)
		$screenMap_ai{1}{$i}:=$left_i
		$screenMap_ai{2}{$i}:=$top_i
		$screenMap_ai{3}{$i}:=$right_i
		$screenMap_ai{4}{$i}:=$bottom_i
	End for 
	$originX_i:=$screenMap_ai{1}{1}
	$originY_i:=$screenMap_ai{2}{1}
	$screenWidth_i:=$screenMap_ai{3}{1}-$originX_i
	$screenHeight_i:=$screenMap_ai{4}{1}-$originY_i
Else 
	$originX_i:=0
	$originY_i:=0
	$screenWidth_i:=Screen width
	$screenHeight_i:=Screen height
End if 

$menuBar_i:=Menu bar height+Fnd_Wnd_ToolbarHeight

// Window type -1 (what the four-pointer form implies): borders 21/0 on macOS, 30/8 on Windows.
If (Is macOS)
	$topBorder_i:=21
	$sideBorder_i:=0
Else 
	$topBorder_i:=30
	$sideBorder_i:=8
End if 

// One pixel of margin. Note that the bottom edge uses the side border, not the top one.
$minLeft_i:=$originX_i+1+$sideBorder_i
$maxRight_i:=($originX_i+$screenWidth_i)-1-$sideBorder_i
$minTop_i:=$originY_i+1+$menuBar_i+$topBorder_i
$maxBottom_i:=($originY_i+$screenHeight_i)-1-$sideBorder_i
$width_i:=200
$height_i:=150

//MARK:- Fnd_Wnd_MoveOnScreen by pointer: already on screen

$left_i:=$minLeft_i+100
$top_i:=$minTop_i+100
$right_i:=$left_i+$width_i
$bottom_i:=$top_i+$height_i
Fnd_Wnd_MoveOnScreen(->$left_i; ->$top_i; ->$right_i; ->$bottom_i)
Fnd_Test_Assert(($left_i=($minLeft_i+100)) && ($top_i=($minTop_i+100)) && ($right_i=($minLeft_i+100+$width_i)) && ($bottom_i=($minTop_i+100+$height_i)); "a rect already on screen should not move but is "+String($left_i)+","+String($top_i)+","+String($right_i)+","+String($bottom_i))

//MARK:- Fnd_Wnd_MoveOnScreen by pointer: off the right and bottom

$left_i:=$maxRight_i-50
$top_i:=$maxBottom_i-50
$right_i:=$left_i+$width_i
$bottom_i:=$top_i+$height_i
Fnd_Wnd_MoveOnScreen(->$left_i; ->$top_i; ->$right_i; ->$bottom_i)
Fnd_Test_Assert(($right_i=$maxRight_i) && ($left_i=($maxRight_i-$width_i)); "off the right the rect should be pulled back with its width kept, right "+String($maxRight_i)+" but is "+String($left_i)+".."+String($right_i))
Fnd_Test_Assert(($bottom_i=$maxBottom_i) && ($top_i=($maxBottom_i-$height_i)); "off the bottom the rect should be pulled up with its height kept, bottom "+String($maxBottom_i)+" but is "+String($top_i)+".."+String($bottom_i))

//MARK:- Fnd_Wnd_MoveOnScreen by pointer: off the left

// Left of the main screen can be another monitor, which is then the screen the method measures
//   against. So this uses the leftmost screen's own rectangle. The top-right corner is on that
//   screen, so the macOS corner test accepts it.
$leftScreen_i:=1
If (Is macOS)
	For ($i; 2; $screenCount_i)
		If (($screenMap_ai{1}{$i}) < ($screenMap_ai{1}{$leftScreen_i}))
			$leftScreen_i:=$i
		End if 
	End for 
	$leftOriginX_i:=$screenMap_ai{1}{$leftScreen_i}
	$leftOriginY_i:=$screenMap_ai{2}{$leftScreen_i}
	$leftMenuBar_i:=($leftScreen_i=1) ? Menu bar height : 0
Else 
	$leftOriginX_i:=0
	$leftOriginY_i:=0
	$leftMenuBar_i:=Menu bar height
End if 
$leftMinLeft_i:=$leftOriginX_i+1+$sideBorder_i
$leftMinTop_i:=$leftOriginY_i+1+($leftMenuBar_i+Fnd_Wnd_ToolbarHeight)+$topBorder_i

$left_i:=$leftOriginX_i-100
$top_i:=$leftMinTop_i+100
$right_i:=$left_i+$width_i
$bottom_i:=$top_i+$height_i
Fnd_Wnd_MoveOnScreen(->$left_i; ->$top_i; ->$right_i; ->$bottom_i)
Fnd_Test_Assert(($left_i=$leftMinLeft_i) && ($right_i=($leftMinLeft_i+$width_i)); "off the left the rect should be pushed to "+String($leftMinLeft_i)+" with its width kept but is "+String($left_i)+".."+String($right_i))
Fnd_Test_Assert(($top_i=($leftMinTop_i+100)) && ($bottom_i=($leftMinTop_i+100+$height_i)); "off the left the vertical position should not change but is "+String($top_i)+".."+String($bottom_i))

//MARK:- Fnd_Wnd_MoveOnScreen by pointer: off the top

$left_i:=$minLeft_i+100
$top_i:=$originY_i-100
$right_i:=$left_i+$width_i
$bottom_i:=$top_i+$height_i

Fnd_Wnd_MoveOnScreen(->$left_i; ->$top_i; ->$right_i; ->$bottom_i)

If (Is macOS)
	// Neither top corner is on any screen, so the rect is relocated near the main screen's top left (+21), then held below the menu bar.
	Fnd_Test_Assert(($left_i=($originX_i+21)) && ($top_i=$minTop_i); "off the top on macOS the rect should be relocated to "+String($originX_i+21)+","+String($minTop_i)+" but is at "+String($left_i)+","+String($top_i))
Else 
	Fnd_Test_Assert(($left_i=($minLeft_i+100)) && ($top_i=$minTop_i); "off the top the rect should drop to "+String($minTop_i)+" with left unchanged but is at "+String($left_i)+","+String($top_i))
End if 
Fnd_Test_Assert((($right_i-$left_i)=$width_i) && (($bottom_i-$top_i)=$height_i); "off the top the size should be kept but is "+String($right_i-$left_i)+"x"+String($bottom_i-$top_i))

//MARK:- Fnd_Wnd_MoveOnScreen by pointer: larger than the screen

// Top-left stays visible; the right and bottom edges are left off screen.
$left_i:=$minLeft_i
$top_i:=$minTop_i
$right_i:=$left_i+$screenWidth_i+200
$bottom_i:=$top_i+$screenHeight_i+200
$width_i:=$right_i-$left_i
$height_i:=$bottom_i-$top_i
Fnd_Wnd_MoveOnScreen(->$left_i; ->$top_i; ->$right_i; ->$bottom_i)
Fnd_Test_Assert(($left_i=$minLeft_i) && ($top_i=$minTop_i); "an oversized rect should keep its top left visible at "+String($minLeft_i)+","+String($minTop_i)+" but is at "+String($left_i)+","+String($top_i))
Fnd_Test_Assert(($right_i=($minLeft_i+$width_i)) && ($bottom_i=($minTop_i+$height_i)); "an oversized rect should keep its size and overflow right and bottom but is "+String($right_i)+","+String($bottom_i))

//MARK:- Fnd_Wnd_MoveOnScreen by pointer: the window type parameter

// Plain window: borders 19/0 on macOS, 30/1 on Windows. Only the top and side borders move.
$width_i:=200
$height_i:=150
If (Is macOS)
	$topBorder_i:=19
	$sideBorder_i:=0
Else 
	$topBorder_i:=30
	$sideBorder_i:=1
End if 
$minTop_i:=$originY_i+1+$menuBar_i+$topBorder_i
$maxBottom_i:=($originY_i+$screenHeight_i)-1-$sideBorder_i
$left_i:=($originX_i+$sideBorder_i+1)+100
$top_i:=$maxBottom_i-50
$right_i:=$left_i+$width_i
$bottom_i:=$top_i+$height_i
Fnd_Wnd_MoveOnScreen(->$left_i; ->$top_i; ->$right_i; ->$bottom_i; Plain window)
Fnd_Test_Assert(($bottom_i=$maxBottom_i) && ($top_i=($maxBottom_i-$height_i)); "with a Plain window the bottom should be held at "+String($maxBottom_i)+" but is "+String($top_i)+".."+String($bottom_i))

//MARK:- Fnd_Wnd_MoveOnScreen by object

// The parameters are read as .Left .Top .Right .Bottom (capitalised; 4D property names are case sensitive)
//   and .windowType, and written back to the same properties.
If (Is macOS)
	$topBorder_i:=21
	$sideBorder_i:=0
Else 
	$topBorder_i:=30
	$sideBorder_i:=8
End if 
$minLeft_i:=$originX_i+1+$sideBorder_i
$maxRight_i:=($originX_i+$screenWidth_i)-1-$sideBorder_i
$minTop_i:=$originY_i+1+$menuBar_i+$topBorder_i
$maxBottom_i:=($originY_i+$screenHeight_i)-1-$sideBorder_i

$block_o:=New object("Left"; $minLeft_i+100; "Top"; $minTop_i+100; "Right"; $minLeft_i+100+$width_i; "Bottom"; $minTop_i+100+$height_i)
Fnd_Wnd_MoveOnScreen($block_o)
Fnd_Test_Assert(($block_o.Left=($minLeft_i+100)) && ($block_o.Top=($minTop_i+100)) && ($block_o.Right=($minLeft_i+100+$width_i)) && ($block_o.Bottom=($minTop_i+100+$height_i)); "an object rect already on screen should not change but is "+JSON Stringify($block_o))

$block_o:=New object("Left"; $maxRight_i-50; "Top"; $maxBottom_i-50; "Right"; $maxRight_i-50+$width_i; "Bottom"; $maxBottom_i-50+$height_i)
Fnd_Wnd_MoveOnScreen($block_o)
Fnd_Test_Assert(($block_o.Right=$maxRight_i) && ($block_o.Left=($maxRight_i-$width_i)) && ($block_o.Bottom=$maxBottom_i) && ($block_o.Top=($maxBottom_i-$height_i)); "an object rect off the right and bottom should be pulled back but is "+JSON Stringify($block_o))

$block_o:=New object("Left"; $leftOriginX_i-100; "Top"; $leftMinTop_i+100; "Right"; $leftOriginX_i-100+$width_i; "Bottom"; $leftMinTop_i+100+$height_i)
Fnd_Wnd_MoveOnScreen($block_o)
Fnd_Test_Assert(($block_o.Left=$leftMinLeft_i) && ($block_o.Right=($leftMinLeft_i+$width_i)); "an object rect off the left should be pushed to "+String($leftMinLeft_i)+" but is "+JSON Stringify($block_o))

$block_o:=New object("Left"; $minLeft_i; "Top"; $minTop_i; "Right"; $minLeft_i+$screenWidth_i+200; "Bottom"; $minTop_i+$screenHeight_i+200)
Fnd_Wnd_MoveOnScreen($block_o)
Fnd_Test_Assert(($block_o.Left=$minLeft_i) && ($block_o.Top=$minTop_i) && (($block_o.Right-$block_o.Left)=($screenWidth_i+200)); "an oversized object rect should keep its top left and size but is "+JSON Stringify($block_o))

// windowType inside the object is honoured: Plain window borders (19/0 macOS, 30/1 Windows).
$block_o:=New object("Left"; $minLeft_i+100; "Top"; $originY_i-100; "Right"; $minLeft_i+100+$width_i; "Bottom"; $originY_i-100+$height_i; "windowType"; Plain window)
Fnd_Wnd_MoveOnScreen($block_o)
If (Is macOS)
	Fnd_Test_Assert($block_o.Top=($originY_i+1+$menuBar_i+19); "an object rect above the screen with a Plain window should settle at "+String($originY_i+1+$menuBar_i+19)+" but is at "+String($block_o.Top))
Else 
	Fnd_Test_Assert($block_o.Top=($originY_i+1+$menuBar_i+30); "an object rect above the screen with a Plain window should settle at "+String($originY_i+1+$menuBar_i+30)+" but is at "+String($block_o.Top))
End if 

// Lowercase keys, as the header documents them, are not read: .Left is Null, so the rect becomes 0,0,0,0 and is then moved.
//   The result is written to the capitalised properties; the lowercase ones are left as they were.
//   Property names are case-sensitive; the header documents the capitalised keys (FND-54 defect 13).
$block_o:=New object("left"; $minLeft_i+100; "top"; $minTop_i+100; "right"; $minLeft_i+100+$width_i; "bottom"; $minTop_i+100+$height_i)
Fnd_Wnd_MoveOnScreen($block_o)
Fnd_Test_Assert(($block_o.left=($minLeft_i+100)) && ($block_o.Left#Null); "lowercase keys should be left untouched and capitalised ones written, but the object is "+JSON Stringify($block_o))

//MARK:- Fnd_Wnd_MoveOnScreen with no parameters

// Reads and writes Fnd.Wnd.Left_i .. Fnd.Wnd.Bottom_i and Fnd.Wnd.WindowType_i.
Fnd_Wnd_Init
Fnd.Wnd.WindowType_i:=-1
Fnd.Wnd.Left_i:=$maxRight_i-50
Fnd.Wnd.Top_i:=$minTop_i+100
Fnd.Wnd.Right_i:=Fnd.Wnd.Left_i+$width_i
Fnd.Wnd.Bottom_i:=Fnd.Wnd.Top_i+$height_i
Fnd_Wnd_MoveOnScreen
Fnd_Test_Assert((Fnd.Wnd.Right_i=$maxRight_i) && (Fnd.Wnd.Left_i=($maxRight_i-$width_i)); "the no-parameter form should pull Fnd.Wnd back from the right but they are "+String(Fnd.Wnd.Left_i)+".."+String(Fnd.Wnd.Right_i))
Fnd.Wnd.Left_i:=0
Fnd.Wnd.Top_i:=0
Fnd.Wnd.Right_i:=0
Fnd.Wnd.Bottom_i:=0

//MARK:- Fnd_Wnd_SendCloseRequests: before the process has a window

Fnd_Wnd_SendCloseRequests
Fnd_Test_Assert(Fnd_Wnd_Windows().length=0; "with no window yet, nothing should be listed but the registry holds "+String(Fnd_Wnd_Windows().length))

$windowA_i:=Fnd_Wnd_OpenWindow(200; 150)
If ($windowA_i#0)
	$entry_o:=Fnd_Wnd_Windows(New object("window"; $windowA_i)).first()
	Fnd_Test_Assert(($entry_o#Null) && $entry_o.closeable && $entry_o.prime; "the next window opened should be closeable and claimed as prime but is "+JSON Stringify($entry_o))

	$windowB_i:=Fnd_Wnd_OpenWindow(200; 150)
	If ($windowB_i#0)
		$entry_o:=Fnd_Wnd_Windows(New object("window"; $windowB_i)).first()
		Fnd_Test_Assert(($entry_o#Null) && Not($entry_o.closeable); "only the next window should be marked, not the one after, but it is "+JSON Stringify($entry_o))
		CLOSE WINDOW  // B
	End if

	CLOSE WINDOW  // A
End if

//MARK:- Fnd_Wnd_SendCloseRequests: marks the frontmost window of the process

// This process's own window stands in for the window of a process that has registered itself.
$windowA_i:=Open window(100; 100; 300; 250; Plain window; "Test_Fnd_Wnd A")
Fnd_Test_Assert((Not($windowsOpen_b)) || ($windowA_i#0); "window A should have opened but the reference is 0")

If ($windowA_i#0)
	Fnd_Wnd_SendCloseRequests
	$windows_c:=Fnd_Wnd_Windows()
	Fnd_Test_Assert($windows_c.length=1; "one request should leave one entry but leaves "+String($windows_c.length))
	
	If ($windows_c.length=1)
		Fnd_Test_Assert(($windows_c[0].window=$windowA_i) && $windows_c[0].closeable && ($windows_c[0].process=Current process); "the entry should be window A, closeable, this process but is "+JSON Stringify($windows_c[0]))
		Fnd_Test_Assert($windows_c[0].processName=Current process name; "the entry should carry the process name ("+Current process name+") but carries "+String($windows_c[0].processName))
		Fnd_Test_Assert($windows_c[0].prime; "a window registered at process level, with no form running, should be claimed as prime")
		Fnd_Test_Assert(Not($windows_c[0].inMenu); "marking a window closeable should not put it in the menu")
	End if 
	
	Fnd_Wnd_SendCloseRequests
	Fnd_Wnd_SendCloseRequests(Current process)
	Fnd_Test_Assert(Fnd_Wnd_Windows().length=1; "repeating the request, with or without the number, should not add a duplicate but the registry holds "+String(Fnd_Wnd_Windows().length))
	
	//MARK:- Fnd_Wnd_SendCloseRequests: a process that is not running
	
	Fnd_Wnd_SendCloseRequests($ghost_i)
	Fnd_Test_Assert(Fnd_Wnd_Windows().length=1; "a process that is not running should not be listed but the registry holds "+String(Fnd_Wnd_Windows().length))
	
	//MARK:- Fnd_Wnd_SendCloseRequests: another process's number
	
	// Process 1 is the main process. Its frontmost window, if it has one, is only recorded: the close worker is not started here.
	If (Process state(1)>=0)
		$processOneWindow_i:=Fnd_Wnd_GetProcessWindowRef(1)
		Fnd_Wnd_SendCloseRequests(1)
		
		If ($processOneWindow_i=0)
			Fnd_Test_Assert(Fnd_Wnd_Windows().length=1; "process 1 has no window, so nothing should be added but the registry holds "+String(Fnd_Wnd_Windows().length))
		Else 
			Fnd_Test_Assert(Fnd_Wnd_Windows().length=2; "process 1's window should have been added as a second entry but the registry holds "+String(Fnd_Wnd_Windows().length))
			
			// FND-54 defect 4: the entry now carries the target's own name, not the caller's.
			$entry_o:=Fnd_Wnd_Windows(New object("window"; $processOneWindow_i)).first()
			Fnd_Test_Assert(($entry_o#Null) && ($entry_o.process=1) && ($entry_o.processName=Fnd_Shell_ProcessName(1)); "the entry for process 1 should carry its own name ("+Fnd_Shell_ProcessName(1)+") but is "+JSON Stringify($entry_o))
			Fnd_Test_Assert(($entry_o#Null) && Not($entry_o.prime); "the prime heuristic should not claim another process's window but the entry is "+JSON Stringify($entry_o))
			
			Fnd_Wnd_Unregister($processOneWindow_i)
			Fnd_Test_Assert(Fnd_Wnd_Windows().length=1; "Unregister with a window should remove just that entry but the registry holds "+String(Fnd_Wnd_Windows().length))
		End if 
	End if 
	
	//MARK:- Fnd_Wnd_Register: the prime rule
	
	$windowB_i:=Open window(120; 120; 320; 270; Plain window; "Test_Fnd_Wnd B")
	Fnd_Test_Assert($windowB_i#0; "window B should have opened but the reference is 0")
	
	If ($windowB_i#0)
		
		// A already holds the process's prime, so B's claim is refused.
		Fnd_Wnd_Register($windowB_i)
		$entry_o:=Fnd_Wnd_Windows(New object("window"; $windowB_i)).first()
		Fnd_Test_Assert(($entry_o#Null) && Not($entry_o.prime); "a second claim in a process that has a live prime should be recorded as not prime but is "+JSON Stringify($entry_o))
		
		Fnd_Wnd_Register($windowB_i; New object("prime"; True))
		Fnd_Test_Assert(Not(Fnd_Wnd_Windows(New object("window"; $windowB_i)).first().prime); "declaring prime does not allow a second live prime in a process")
		
		Fnd_Test_Assert(Fnd_Wnd_Windows(New object("process"; Current process; "prime"; True)).length=1; "exactly one window of this process should be prime")
		
		// Filters.
		Fnd_Test_Assert(Fnd_Wnd_Windows(New object("process"; Current process)).length=2; "the filter {process} should match both windows but matches "+String(Fnd_Wnd_Windows(New object("process"; Current process)).length))
		Fnd_Test_Assert(Fnd_Wnd_Windows(New object("process"; $ghost_i)).length=0; "the filter {process} for a process with no window should match nothing")
		Fnd_Test_Assert(Fnd_Wnd_Windows(New object("closeable"; True; "process"; Current process)).length=1; "a filter with two properties should need both: one window is closeable")
		Fnd_Test_Assert(Fnd_Wnd_Windows(New object("inMenu"; True)).length=0; "nothing is in the menu yet")
		
		// The result is a copy.
		$windows_c:=Fnd_Wnd_Windows()
		$windows_c[0].title:="changed in the copy"
		Fnd_Test_Assert(Not(OB Is shared($windows_c[0])); "the entries returned should not be shared")
		$windows_c:=Fnd_Wnd_Windows()
		Fnd_Test_Assert($windows_c[0].title#"changed in the copy"; "changing the returned copy should not change the registry")
		
		// Withdrawing A lets B claim the prime.
		Fnd_Wnd_Unregister($windowA_i)
		Fnd_Test_Assert(Fnd_Wnd_Windows(New object("window"; $windowA_i)).length=0; "Unregister should remove window A")
		
		Fnd_Wnd_Register($windowB_i)
		Fnd_Test_Assert(Fnd_Wnd_Windows(New object("window"; $windowB_i)).first().prime; "with no live prime the next claim should succeed")
		
		Fnd_Wnd_Register($windowB_i; New object("prime"; False))
		Fnd_Test_Assert(Not(Fnd_Wnd_Windows(New object("window"; $windowB_i)).first().prime); "a declared prime:False should win over the heuristic")
		
		//MARK:- Fnd_Wnd_Register: the options
		
		Fnd_Wnd_Register($windowB_i; New object("title"; "Test_Fnd_Wnd menu"; "inMenu"; True; "closeable"; True; "disposable"; True; "onClose"; "Fnd_Wnd_Info"))
		$entry_o:=Fnd_Wnd_Windows(New object("window"; $windowB_i)).first()
		Fnd_Test_Assert(($entry_o.title="Test_Fnd_Wnd menu") && $entry_o.inMenu && $entry_o.closeable && $entry_o.disposable && ($entry_o.onClose="Fnd_Wnd_Info"); "the options should be merged into the entry but it is "+JSON Stringify($entry_o))
		Fnd_Test_Assert(Fnd_Wnd_Windows(New object("inMenu"; True)).length=1; "the filter {inMenu} should now match one window")
		Fnd_Test_Assert(Fnd_Wnd_Windows().length=1; "registering the same window again should not add an entry but the registry holds "+String(Fnd_Wnd_Windows().length))
		
		// A window that does not exist cannot be registered.
		Fnd_Wnd_Register($ghostWindow_i)
		Fnd_Test_Assert(Fnd_Wnd_Windows().length=1; "a window that does not exist should not be registered")
		
		//MARK:- Fnd_Wnd_Unregister: with no parameter
		
		Fnd_Wnd_Unregister
		Fnd_Test_Assert(Fnd_Wnd_Windows().length=0; "Unregister with no parameter should remove this process's latest entry but the registry holds "+String(Fnd_Wnd_Windows().length))
		
		Fnd_Wnd_Unregister
		Fnd_Test_Assert(Fnd_Wnd_Windows().length=0; "Unregister with nothing to remove should do nothing")
		
		//MARK:- the purge: a closed window drops out
		
		Fnd_Wnd_Register($windowB_i)
		Fnd_Test_Assert(Fnd_Wnd_Windows(New object("window"; $windowB_i)).length=1; "window B should be registered before it closes")
		
		CLOSE WINDOW  // B
		
		Fnd_Test_Assert(Fnd_Wnd_Windows(New object("window"; $windowB_i)).length=0; "the entry of a window that has closed should be purged")
	End if 
	
	CLOSE WINDOW  // A
End if 

Use (Storage.Fnd.Wnd.windows)
	Storage.Fnd.Wnd.windows.clear()
End use 

//MARK:- Fnd_Wnd_CloseNow and Fnd_Wnd_CancelCloseAll

Use (Storage.Fnd.Wnd)
	Storage.Fnd.Wnd.closing:=True
End use 
Fnd_Test_Assert(Fnd_Wnd_CloseNow; "CloseNow should be True while a close-all is in progress")

// CancelCloseAll clears the flag only: the registry is left alone.
Use (Storage.Fnd.Wnd.windows)
	Storage.Fnd.Wnd.windows.push(New shared object("window"; $ghostWindow_i; "process"; Current process; "closeable"; True; "slot"; 0))
End use 

Fnd_Wnd_CancelCloseAll
Fnd_Test_Assert(Not(Fnd_Wnd_CloseNow); "CancelCloseAll should make CloseNow False")
Fnd_Test_Assert(Not(Bool(Storage.Fnd.Wnd.closing)); "CancelCloseAll should clear the flag")

Fnd_Wnd_CancelCloseAll
Fnd_Test_Assert(Not(Fnd_Wnd_CloseNow); "CancelCloseAll with nothing in progress should leave CloseNow False")

Fnd_Test_Assert(Storage.Fnd.Wnd.windows.length=1; "CancelCloseAll should not empty the registry but it holds "+String(Storage.Fnd.Wnd.windows.length))

//MARK:- Fnd_Wnd_CloseWindow and Fnd_Wnd_BringToFront: a window that does not exist

Fnd_Wnd_CloseWindow($ghostWindow_i)
Fnd_Wnd_BringToFront($ghostWindow_i)
Fnd_Test_Assert(Storage.Fnd.Wnd.windows.length=1; "asking a window that does not exist to close, or to come forward, should do nothing")

//MARK:- Fnd_Wnd_CloseAllWindows

// The registry holds one closeable entry for a window that does not exist, so the worker has
//   nobody to ask: it purges the entry and finishes. The test waits for it.
$completed_b:=Fnd_Wnd_CloseAllWindows(True)
Fnd_Test_Assert($completed_b; "CloseAllWindows(True) should report completion once nothing closeable is left")
Fnd_Test_Assert(Fnd_Wnd_Windows().length=0; "the worker should have purged the dead entry but the registry holds "+String(Fnd_Wnd_Windows().length))
Fnd_Test_Assert(Not(Fnd_Wnd_CloseNow); "the worker should have cleared the flag on finishing")

//MARK:- restore

Use (Storage.Fnd.Wnd.windows)
	Storage.Fnd.Wnd.windows.clear()
	For each ($entry_o; $saveWindows_c)
		Storage.Fnd.Wnd.windows.push(OB Copy($entry_o; ck shared))
	End for each 
End use 
Use (Storage.Fnd.Wnd)
	Storage.Fnd.Wnd.closing:=$saveClosing_b
End use 
