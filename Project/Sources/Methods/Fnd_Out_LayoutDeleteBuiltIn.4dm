//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_LayoutDeleteBuiltIn ($inName_t : Text) --> $status_o : Object

// Developer-mode only: removes a built-in layout from the current table's
//   developer configuration and writes Resources/Foundation/Fnd_Out/<Table>.json through
//   Fnd_Out_DevConfigSave. Refused when the host is compiled
//   (Is compiled mode(*)), same as Fnd_Out_LayoutSaveBuiltIn. The name
//   "Standard" removes the table's own saved Standard layout (the standard
//   property of that file), when it has one, and applies the programmed
//   Standard in its place; with none saved it is refused like any other
//   name that is not a built-in layout.

// Access: Private

// Parameters:
//   $inName_t : Text : The built-in layout to delete, or "Standard"

// Returns:
//   $status_o : Object : success:Boolean, error:Text

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inName_t : Text)->$status_o : Object

var $devConfig_o : Object
var $before_i : Integer

$status_o:=New object("success"; False; "error"; "")

If (Is compiled mode(*))

	$status_o.error:="Built-in layouts can only be deleted from the interpreted host."

Else

	$devConfig_o:=Fnd_Out_DevConfigForTable(Fnd.out.currentTable)

	If (($inName_t="Standard") && ($devConfig_o.standard#Null))

		$devConfig_o.standard:=Null
		Fnd_Out_DevConfigSave(Fnd.out.currentTable; $devConfig_o)
		$status_o.success:=Fnd_Out_LayoutApply("Standard")

	Else

		$before_i:=$devConfig_o.builtInLayouts.length

		$devConfig_o.builtInLayouts:=$devConfig_o.builtInLayouts.filter(Formula($1.value.name#$inName_t))

		If ($devConfig_o.builtInLayouts.length=$before_i)

			$status_o.error:="No built-in layout named \""+$inName_t+"\"."

		Else

			Fnd_Out_DevConfigSave(Fnd.out.currentTable; $devConfig_o)
			$status_o.success:=True

		End if

	End if

End if
