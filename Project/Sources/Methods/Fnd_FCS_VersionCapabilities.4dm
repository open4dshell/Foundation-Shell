//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_VersionCapabilities --> Object

// What the running 4D can do about parameter declarations.

// Application version returns four characters: chars 1-2 the version, char 3
// the R-release as a hex digit (0 for an LTS), char 4 the revision. "2007" is
// 20.7, "2130" is 21 R3, "20A0" is 20 R10.

// The ellipsis form of #DECLARE arrived in 20 R3, Direct typing in 20 R4.
// Neither exists on 20 LTS whatever settings.4DSettings says: 4D 20.7 leaves
// compilation_path at "4" untouched, which is why the setting on its own is
// not a safe signal for either decision.

// Access: Private

// Parameters:
//   $version_t : Text : A version string to decode instead of the running 4D's,
//      for testing (optional)

// Returns:
//   $capabilities_o : Object : { version ; major ; release ; key ; ellipsis ;
//      directTyping ; uuidVersion }

// Created by Wayne Stewart (Claude) on 2026-08-10
// ----------------------------------------------------

#DECLARE($version_t : Text)->$capabilities_o : Object

var $major_i; $release_i : Integer

If (Count parameters<1)
	$version_t:=Application version
End if 

$major_i:=Num(Substring($version_t; 1; 2))

// The R-release is a single hex digit, so 20 R10 arrives as "20A0" and Num
//   would read it as zero - an LTS - and choose the wrong declaration form.
$release_i:=Position(Substring($version_t; 3; 1); "0123456789ABCDEF")-1

If ($release_i<0)  // Not a digit we recognise. Treat it as an LTS.
	$release_i:=0
End if 

$capabilities_o:=New object
$capabilities_o.version:=$version_t
$capabilities_o.major:=$major_i
$capabilities_o.release:=$release_i

// The key commands.json files its tables under: "20", "20RA", "21", "21R4".
//   The R digit is carried across as written, so R10 stays "A" as 4D spells it.
$capabilities_o.key:=Substring($version_t; 1; 2)+((Substring($version_t; 3; 1)="0") ? "" : "R"+Substring($version_t; 3; 1))

// A later version carries the feature whether or not it is an R-release.
$capabilities_o.ellipsis:=(($major_i>20) || (($major_i=20) && ($release_i>=3)))
$capabilities_o.directTyping:=(($major_i>20) || (($major_i=20) && ($release_i>=4)))

// Generate UUID took a version parameter in 20 R10, so from there a v4 can be
//   asked for by name rather than assumed. Before that the command has no
//   parameter at all and always produces v4, so the two routes agree — but
//   only one of them compiles on each side of the line.
$capabilities_o.uuidVersion:=(($major_i>20) || (($major_i=20) && ($release_i>=10)))
