//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_MoveOnScreen (->left; ->top; ->right; ->bottom; {window type})

// Modifies the window coordinates so the window will be opened completely onscreen.
// Alternate syntax #1: pass no parameters and the per-process properties Fnd.Wnd.Left_i, Fnd.Wnd.Top_i,
//   Fnd.Wnd.Right_i, Fnd.Wnd.Bottom_i and Fnd.Wnd.WindowType_i are used and updated
// Alternate syntax #2: pass an object with the desired parameters; the property names are
//   capitalised, as below, and the object is updated in place

// Access: Shared

// Parameters:
//   $numberOne_v : Pointer : Pointer to the left side of the window
//   $top_ptr : Pointer : Pointer to the top of the window
//   $right_ptr : Pointer : Pointer to the right side of the window
//   $bottom_ptr : Pointer : Pointer to the bottom of the window
//   $windowType_i : Longint : The window type (optional)

//   $numberOne_v : Object : Object containing parameters
//   $numberOne_v.Left : Longint : Left side of the window
//   $numberOne_v.Top : Longint : Top of the window
//   $numberOne_v.Right : Longint : Right side of the window
//   $numberOne_v.Bottom : Longint : Bottom of the window
//   $numberOne_v.windowType : Longint : The window type (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 6, 2003
// Modified by Dave Batton on Dec 6, 2005
//   This code is now skipped on Mac if there are multiple monitors.
// Modified on March 2, 2006 by Jack Delay
//   Setup handling for multi-screen Mac systems (see also Fnd_Wnd_Init)
// Modified on Sept 2, 2006 by Jack Delay
//   Added a minor fix.
// WBS 8 November 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($numberOne_v : Variant; $top_ptr : Pointer; $right_ptr : Pointer; $bottom_ptr : Pointer; $windowType_i : Integer)

var $left_i; $top_i; $right_i; $bottom_i; $width_i; $height_i; $scrnMagin_i; $sideBorder_i; $topBorder_i; \
$screen_width_i; $screen_height_i; $menu_bar_height_i; $screenNum_i; $screen_left_origin; $screen_top_origin; $screenCount_i; $i; $scrLeft_i; $scrTop_i; $scrRight_i; $scrBottom_i : Integer
var $onScreen_b; $mainScreenCoordinates_b : Boolean
var $parameterBlock_o : Object
var $screens_c : Collection
var $left_ptr : Pointer

Fnd_Wnd_Init

$scrnMagin_i:=1  // How many pixels should be left between the window and the screen's edge?

Case of 
	: (Count parameters=0)
		$left_i:=Fnd.Wnd.Left_i
		$top_i:=Fnd.Wnd.Top_i
		$right_i:=Fnd.Wnd.Right_i
		$bottom_i:=Fnd.Wnd.Bottom_i
		$windowType_i:=Fnd.Wnd.WindowType_i
		
	: (Count parameters=1)
		$parameterBlock_o:=$numberOne_v
		$left_i:=$parameterBlock_o.Left
		$top_i:=$parameterBlock_o.Top
		$right_i:=$parameterBlock_o.Right
		$bottom_i:=$parameterBlock_o.Bottom
		If ($parameterBlock_o.windowType#Null)
			$windowType_i:=$parameterBlock_o.windowType
		Else 
			$windowType_i:=-1
		End if 
		
	Else 
		$left_ptr:=$numberOne_v
		$left_i:=$left_ptr->  // According to the 4D Compiler manual, this is faster than working directly
		$top_i:=$top_ptr->  // with the pointers.
		$right_i:=$right_ptr->
		$bottom_i:=$bottom_ptr->
		If (Count parameters<5)
			$windowType_i:=-1
		End if 
End case 

$width_i:=$right_i-$left_i
$height_i:=$bottom_i-$top_i

Case of 
	: (($windowType_i=-1)\
		 & (Is macOS))  // If nothing was specified on Mac OS X.
		$topBorder_i:=21
		$sideBorder_i:=0
		
	: ($windowType_i=-1)  // Handle the worst case on Windows
		$topBorder_i:=30
		$sideBorder_i:=8
		
	: (($windowType_i=Plain no zoom box window)\
		 | ($windowType_i=Plain fixed size window)\
		 | ($windowType_i=Plain window)\
		 | ($windowType_i=Round corner window))  // These window types have titles.
		If (Is Windows)
			$topBorder_i:=30  // DB050721 - Changed from 19.
			$sideBorder_i:=1
		Else 
			$topBorder_i:=19  // Mac
			$sideBorder_i:=0
		End if 
		
	: ($windowType_i=Modal dialog box)
		$topBorder_i:=8
		$sideBorder_i:=8
		
	: ($windowType_i=Movable dialog box)  //& (Is macOS))  // Moveable modal dialogs.
		If (Is Windows)
			$topBorder_i:=30  // DB050721 - Changed from 23.
			$sideBorder_i:=8
		Else 
			$topBorder_i:=21
			$sideBorder_i:=0
		End if 
		
	: ($windowType_i=Palette window)
		$topBorder_i:=11
		$sideBorder_i:=-1  // Yes, really.
		
	: (Abs($windowType_i)>=700)  // Floating palettes.
		$topBorder_i:=11
		$sideBorder_i:=1
		
	Else   // Most other window types don't need any extra room.
		$topBorder_i:=1
		$sideBorder_i:=1
End case 

// macOS and Windows SDI mode both place windows in main-screen coordinates, so both take
//   the multi-screen branch. In SDI mode the MDI window rect (-1) comes back as 0;0;0;0.
If (Is macOS)
	$mainScreenCoordinates_b:=True
Else 
	$scrLeft_i:=-1
	$scrTop_i:=-1
	$scrRight_i:=-1
	$scrBottom_i:=-1
	GET WINDOW RECT($scrLeft_i; $scrTop_i; $scrRight_i; $scrBottom_i; -1)
	$mainScreenCoordinates_b:=(($scrLeft_i=0) && ($scrTop_i=0) && ($scrRight_i=0) && ($scrBottom_i=0))
End if 

If ($mainScreenCoordinates_b)
	// 060302 - Jack Delay.
	// If not windows need to consider multi-screen mac adjustment even if screen count is 1 since
	//   any system could have previously have had another screen and even simply rearranging screen 
	//   associated with a projector to the other side of the main monitor (i.e. adapting your screen 
	//   arrangment to a new presentation environment) can leave Mac 4D windows "lost in space."
	//   I know I've done it! - Jack
	$screens_c:=New collection  // Read live, so rearranging monitors while running is picked up.
	$screenCount_i:=Count screens
	For ($i; 1; $screenCount_i)
		SCREEN COORDINATES($scrLeft_i; $scrTop_i; $scrRight_i; $scrBottom_i; $i)
		$screens_c.push(New object("left"; $scrLeft_i; "top"; $scrTop_i; "right"; $scrRight_i; "bottom"; $scrBottom_i))
	End for 
	
	$screenNum_i:=1  //always start with main screen (may be only screen)
	$onScreen_b:=False  //and assume not on any screen as a default
	While ((Not($onScreen_b)) & ($screenNum_i<=$screenCount_i))  // If upper left corner is on any screen use it!
		If (($left_i>=$screens_c[$screenNum_i-1].left) & ($left_i<=$screens_c[$screenNum_i-1].right) & ($top_i>=$screens_c[$screenNum_i-1].top) & ($top_i<=$screens_c[$screenNum_i-1].bottom))  //all "segment" points on this screen?
			$onScreen_b:=True  //OK escape loop & show its on a screen now
		Else 
			$screenNum_i:=$screenNum_i+1  //next (if exists) screen or escape while 
		End if 
	End while 
	If (Not($onScreen_b))  // JD060914 - If upper left corner was not on any screen retry with upper right
		$screenNum_i:=1
		While ((Not($onScreen_b)) & ($screenNum_i<=$screenCount_i))  //if upper left corner was not on any screen, try the upper-right corner.
			If (($right_i>=$screens_c[$screenNum_i-1].left) & ($right_i<=$screens_c[$screenNum_i-1].right) & ($top_i>=$screens_c[$screenNum_i-1].top) & ($top_i<=$screens_c[$screenNum_i-1].bottom))  //all "segment" points on this screen?
				$onScreen_b:=True  //OK escape loop & show its on a screen now
			Else 
				$screenNum_i:=$screenNum_i+1  //next (if exists) screen or escape while 
			End if 
		End while 
	End if   // JD060914
	If (Not($onScreen_b))  //if neither corner was not on any screen simply place near upper left of main screen
		$screenNum_i:=1  //reset to main screen for screen environmental variables
		$left_i:=$screens_c[0].left+21  //since screen swaps a rare occasion and difficult to guess what user "would want"
		$top_i:=$screens_c[0].top+21
		$right_i:=$left_i+$width_i
		$bottom_i:=$top_i+$height_i
	End if 
	// now set up environmental values based on actual screen
	$screen_left_origin:=$screens_c[$screenNum_i-1].left  //for Dave's finesse with window type tweaking need to set origin on Mac's (0 on Wi  `ndoze)
	$screen_top_origin:=$screens_c[$screenNum_i-1].top  //ditto for top!!!
	$screen_width_i:=$screens_c[$screenNum_i-1].right-$screens_c[$screenNum_i-1].left  //right-left of actual screen in use
	$screen_height_i:=$screens_c[$screenNum_i-1].bottom-$screens_c[$screenNum_i-1].top  //bottom-top of actual screen in use
	If ($screenNum_i=1)  //if main screen on mac
		$menu_bar_height_i:=Menu bar height
	Else 
		$menu_bar_height_i:=0  //otherwise no menus bar to contend with so leave where user had if can.
	End if 
	
Else   // Windows MDI users can use previous Foundation direct assignment values
	$screen_left_origin:=0
	$screen_top_origin:=0
	$screen_width_i:=Screen width
	$screen_height_i:=Screen height
	$menu_bar_height_i:=Menu bar height
End if   //special Mac multi-screen additions by Jack Delay

// Wayne Stewart, (2019-11-15) - Allow for Toolbar
$menu_bar_height_i:=$menu_bar_height_i+Fnd_Wnd_ToolbarHeight

// Do right before left and top before bottom so that if the window is larger than
// the screen, the top-left corner of the window will be visible.
If ($right_i>($screen_left_origin+$screen_width_i-$scrnMagin_i-$sideBorder_i))
	$right_i:=$screen_left_origin+$screen_width_i-$scrnMagin_i-$sideBorder_i
	$left_i:=$right_i-$width_i  //
End if 

If ($left_i<($screen_left_origin+$scrnMagin_i+$sideBorder_i))
	$left_i:=$screen_left_origin+$scrnMagin_i+$sideBorder_i
	$right_i:=$left_i+$width_i
End if 

If ($bottom_i>($screen_top_origin+$screen_height_i-$scrnMagin_i-$sideBorder_i))
	$bottom_i:=$screen_top_origin+$screen_height_i-$scrnMagin_i-$sideBorder_i
	$top_i:=$bottom_i-$height_i
End if 

If ($top_i<($screen_top_origin+$scrnMagin_i+$menu_bar_height_i+$topBorder_i))  // Adjust for the menu bar & tool bar too.
	$top_i:=$screen_top_origin+$scrnMagin_i+$menu_bar_height_i+$topBorder_i
	$bottom_i:=$top_i+$height_i
End if 


Case of 
	: (Count parameters=0)
		Fnd.Wnd.Left_i:=$left_i
		Fnd.Wnd.Top_i:=$top_i
		Fnd.Wnd.Right_i:=$right_i
		Fnd.Wnd.Bottom_i:=$bottom_i
		
	: (Count parameters=1)
		$parameterBlock_o.Left:=$left_i
		$parameterBlock_o.Top:=$top_i
		$parameterBlock_o.Right:=$right_i
		$parameterBlock_o.Bottom:=$bottom_i
		
	Else 
		$left_ptr->:=$left_i
		$top_ptr->:=$top_i
		$right_ptr->:=$right_i
		$bottom_ptr->:=$bottom_i
		
End case 

