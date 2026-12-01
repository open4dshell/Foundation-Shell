//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_FCS

// Unit tests for Fnd_FCS_VersionCapabilities. Run from the IDE, or headlessly through Fnd_FCS_TestRunner.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-10
// ----------------------------------------------------

var $capabilities_o : Object

//MARK:- 20 LTS has neither form
$capabilities_o:=Fnd_FCS_VersionCapabilities("2007")
Fnd_Test_Assert($capabilities_o.major=20; "major should be 20 but is "+String($capabilities_o.major))
Fnd_Test_Assert($capabilities_o.release=0; "release should be 0 but is "+String($capabilities_o.release))
Fnd_Test_Assert(Not($capabilities_o.ellipsis); "20.7 has no ellipsis form")
Fnd_Test_Assert(Not($capabilities_o.directTyping); "20.7 has no Direct typing")
Fnd_Test_Assert(Not($capabilities_o.uuidVersion); "20.7 Generate UUID takes no version parameter")

//MARK:- 20 R3 is the one version where the two disagree
$capabilities_o:=Fnd_FCS_VersionCapabilities("2030")
Fnd_Test_Assert($capabilities_o.release=3; "release should be 3 but is "+String($capabilities_o.release))
Fnd_Test_Assert($capabilities_o.ellipsis; "20 R3 introduced the ellipsis form")
Fnd_Test_Assert(Not($capabilities_o.directTyping); "Direct typing does not arrive until 20 R4")
Fnd_Test_Assert(Not($capabilities_o.uuidVersion); "20 R3 Generate UUID takes no version parameter")

//MARK:- 20 R4 adds Direct typing
$capabilities_o:=Fnd_FCS_VersionCapabilities("2040")
Fnd_Test_Assert($capabilities_o.ellipsis; "20 R4 has the ellipsis form")
Fnd_Test_Assert($capabilities_o.directTyping; "20 R4 introduced Direct typing")

//MARK:- the R number is hex, so R10 is "A"
$capabilities_o:=Fnd_FCS_VersionCapabilities("20A0")
Fnd_Test_Assert($capabilities_o.release=10; "20 R10 should decode as release 10 but is "+String($capabilities_o.release))
Fnd_Test_Assert($capabilities_o.ellipsis; "20 R10 has the ellipsis form")
Fnd_Test_Assert($capabilities_o.directTyping; "20 R10 has Direct typing")
Fnd_Test_Assert($capabilities_o.uuidVersion; "20 R10 is where Generate UUID gained its version parameter")

//MARK:- a later version carries both, R release or not
$capabilities_o:=Fnd_FCS_VersionCapabilities("2100")
Fnd_Test_Assert($capabilities_o.major=21; "major should be 21 but is "+String($capabilities_o.major))
Fnd_Test_Assert($capabilities_o.ellipsis; "21.0 LTS has the ellipsis form")
Fnd_Test_Assert($capabilities_o.directTyping; "21.0 LTS has Direct typing")
Fnd_Test_Assert($capabilities_o.uuidVersion; "21.0 LTS Generate UUID takes a version parameter")

$capabilities_o:=Fnd_FCS_VersionCapabilities("2140")
Fnd_Test_Assert($capabilities_o.release=4; "release should be 4 but is "+String($capabilities_o.release))
Fnd_Test_Assert($capabilities_o.ellipsis; "21 R4 has the ellipsis form")

$capabilities_o:=Fnd_FCS_VersionCapabilities("2200")
Fnd_Test_Assert($capabilities_o.ellipsis; "22 has the ellipsis form")
Fnd_Test_Assert($capabilities_o.directTyping; "22 has Direct typing")
Fnd_Test_Assert($capabilities_o.uuidVersion; "22 Generate UUID takes a version parameter")

//MARK:- an unrecognised R digit falls back to LTS rather than misreading
$capabilities_o:=Fnd_FCS_VersionCapabilities("20Z0")
Fnd_Test_Assert($capabilities_o.release=0; "an unknown R digit should read as 0 but is "+String($capabilities_o.release))
Fnd_Test_Assert(Not($capabilities_o.ellipsis); "an unknown R digit should be treated as an LTS")

//MARK:- with no parameter it reports the running 4D
$capabilities_o:=Fnd_FCS_VersionCapabilities
Fnd_Test_Assert($capabilities_o.version=Application version; "no parameter should decode the running version")

//MARK:- done
Fnd_Test_End
