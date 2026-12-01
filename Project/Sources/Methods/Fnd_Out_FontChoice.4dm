//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_FontChoice ($inFontName_t : Text) --> $choice_o : Object

// Builds the dropdown object for a Font popup: "Default" first, then the
//   system's font families. An empty name selects Default; a name that is
//   not among the system's fonts (a layout saved on another machine) is
//   added at the end and selected. Headless.

// Access: Private

// Parameters:
//   $inFontName_t : Text : The font in force, or "" for the default

// Returns:
//   $choice_o : Object : values (Collection of Text), index (Integer, the selected entry)

// Created by Wayne Stewart (Claude) on 2026-11-06
// ----------------------------------------------------

#DECLARE($inFontName_t : Text)->$choice_o : Object

var $fonts_c : Collection

If (Fnd.out.fontNames=Null)  // FONT LIST runs once per process
	ARRAY TEXT($fonts_at; 0)
	FONT LIST($fonts_at)
	$fonts_c:=New collection
	ARRAY TO COLLECTION($fonts_c; $fonts_at)
	Fnd.out.fontNames:=New collection("Default").concat($fonts_c)
End if

$choice_o:=New object("values"; Fnd.out.fontNames.copy(); "index"; 0)  // A copy, so the cache never gains an unknown name

If ($inFontName_t#"")
	$choice_o.index:=$choice_o.values.indexOf($inFontName_t)
	If ($choice_o.index<0)
		$choice_o.values.push($inFontName_t)
		$choice_o.index:=($choice_o.values.length-1)
	End if
End if
