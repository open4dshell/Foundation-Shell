//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}

// ----------------------------------------------------
// Project Method: Fnd_Log_FormEventAsText --> Text

// Returns Form event Code as text

// Access: Shared

// Returns: 
//   $theFormEvent_t : Type : Description

// Created by Wayne Stewart (2020-04-24)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Thread-safe
// ----------------------------------------------------


#DECLARE($inFormEventCode_i : Integer)->$theFormEvent_t : Text

var $formEventCode_i : Integer

Case of 
	: (Count parameters=1)
		$formEventCode_i:=$inFormEventCode_i
		
	: (Fnd_Shell_IsPreemptive)
		$formEventCode_i:=0  // A preemptive process has no forms, so no event.
		
	Else 
		//%T-
		$formEventCode_i:=Form event code
		//%T+
End case 

Case of 
		
	: ($formEventCode_i=1)
		$theFormEvent_t:="On Load"
		
	: ($formEventCode_i=2)
		$theFormEvent_t:="On Mouse Up"
		
	: ($formEventCode_i=3)
		$theFormEvent_t:="On Validate"
		
	: ($formEventCode_i=4)
		$theFormEvent_t:="On Clicked"
		
	: ($formEventCode_i=5)
		$theFormEvent_t:="On Header"
		
	: ($formEventCode_i=6)
		$theFormEvent_t:="On Printing Break"
		
	: ($formEventCode_i=7)
		$theFormEvent_t:="On Printing Footer"
		
	: ($formEventCode_i=8)
		$theFormEvent_t:="On Display Detail"
		
	: ($formEventCode_i=9)
		$theFormEvent_t:="On VP Ready"
		
	: ($formEventCode_i=10)
		$theFormEvent_t:="On Outside Call"
		
	: ($formEventCode_i=11)
		$theFormEvent_t:="On Activate"
		
	: ($formEventCode_i=12)
		$theFormEvent_t:="On Deactivate"
		
	: ($formEventCode_i=13)
		$theFormEvent_t:="On Double Clicked"
		
	: ($formEventCode_i=14)
		$theFormEvent_t:="On Losing Focus"
		
	: ($formEventCode_i=15)
		$theFormEvent_t:="On Getting Focus"
		
	: ($formEventCode_i=16)
		$theFormEvent_t:="On Drop"
		
	: ($formEventCode_i=17)
		$theFormEvent_t:="On Before Keystroke"
		
	: ($formEventCode_i=18)
		$theFormEvent_t:="On Menu Selected"
		
	: ($formEventCode_i=19)
		$theFormEvent_t:="On Plug in Area"
		
	: ($formEventCode_i=21)
		$theFormEvent_t:="On Drag Over"
		
	: ($formEventCode_i=22)
		$theFormEvent_t:="On Close Box"
		
	: ($formEventCode_i=23)
		$theFormEvent_t:="On Printing Detail"
		
	: ($formEventCode_i=24)
		$theFormEvent_t:="On Unload"
		
	: ($formEventCode_i=25)
		$theFormEvent_t:="On Open Detail"
		
	: ($formEventCode_i=26)
		$theFormEvent_t:="On Close Detail"
		
	: ($formEventCode_i=27)
		$theFormEvent_t:="On Timer"
		
	: ($formEventCode_i=28)
		$theFormEvent_t:="On After Keystroke"
		
	: ($formEventCode_i=29)
		$theFormEvent_t:="On Resize"
		
	: ($formEventCode_i=30)
		$theFormEvent_t:="On After Sort"
		
	: ($formEventCode_i=31)
		$theFormEvent_t:="On Selection Change"
		
	: ($formEventCode_i=32)
		$theFormEvent_t:="On Column Moved"
		
	: ($formEventCode_i=33)
		$theFormEvent_t:="On Column Resize"
		
	: ($formEventCode_i=34)
		$theFormEvent_t:="On Row Moved"
		
	: ($formEventCode_i=35)
		$theFormEvent_t:="On Mouse Enter"
		
	: ($formEventCode_i=36)
		$theFormEvent_t:="On Mouse Leave"
		
	: ($formEventCode_i=37)
		$theFormEvent_t:="On Mouse Move"
		
	: ($formEventCode_i=38)
		$theFormEvent_t:="On Alternative Click"
		
	: ($formEventCode_i=39)
		$theFormEvent_t:="On Long Click"
		
	: ($formEventCode_i=40)
		$theFormEvent_t:="On Load Record"
		
	: ($formEventCode_i=41)
		$theFormEvent_t:="On Before Data Entry"
		
	: ($formEventCode_i=42)
		$theFormEvent_t:="On Header Click"
		
	: ($formEventCode_i=43)
		$theFormEvent_t:="On Expand"
		
	: ($formEventCode_i=44)
		$theFormEvent_t:="On Collapse"
		
	: ($formEventCode_i=45)
		$theFormEvent_t:="On After Edit"
		
	: ($formEventCode_i=46)
		$theFormEvent_t:="On Begin Drag Over"
		
	: ($formEventCode_i=47)
		$theFormEvent_t:="On Begin URL Loading"
		
	: ($formEventCode_i=48)
		$theFormEvent_t:="On URL Resource Loading"
		
	: ($formEventCode_i=49)
		$theFormEvent_t:="On End URL Loading"
		
	: ($formEventCode_i=50)
		$theFormEvent_t:="On URL Loading Error"
		
	: ($formEventCode_i=51)
		$theFormEvent_t:="On URL Filtering"
		
	: ($formEventCode_i=52)
		$theFormEvent_t:="On Open External Link"
		
	: ($formEventCode_i=53)
		$theFormEvent_t:="On Window Opening Denied"
		
	: ($formEventCode_i=54)
		$theFormEvent_t:="On bound variable change"
		
	: ($formEventCode_i=56)
		$theFormEvent_t:="On Page Change"
		
	: ($formEventCode_i=57)
		$theFormEvent_t:="On Footer Click"
		
	: ($formEventCode_i=58)
		$theFormEvent_t:="On Delete Action"
		
	: ($formEventCode_i=59)
		$theFormEvent_t:="On Scroll"
		
	: ($formEventCode_i=60)
		$theFormEvent_t:="On Row Resize"
		
	Else 
		
		$theFormEvent_t:="Unknown Form Event"
		
End case 