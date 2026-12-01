//%attributes = {"shared":true,"folder":"Fnd_Dev","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dev_WriteDocumentation {($options_o : Object)}

// Writes documentation comments for your project's methods, into your
//   database's Documentation/Methods folder. It assumes your method header
//   comments are formatted the way Foundation's are.

// $options_o is optional; any property left out takes the default shown:
//   methodName     - "" or omitted: all methods; a prefix (Eg. Inv_); or one
//                    specific method name
//   tooltip        - default True. True writes the leading <!-- --> block into
//                    each method's comments; False strips it from every method
//                    it touches
//   excludePrivate - default False. True: exclude Private methods and shared
//                    aaa methods
//   silent         - default False. True: don't show a final "Finished" alert
//   inline         - default False. True: run in the calling process rather than
//                    spawning one. Use in headless/CI contexts

//   Fnd_Dev_WriteDocumentation({methodName: "Inv_"; silent: True})

// Access: Shared

// Parameters:
//   $options_o : Object : Options, as described above (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-25
// ----------------------------------------------------

#DECLARE($options_o : Object)

If ($options_o=Null)
	$options_o:=New object
End if 

Fnd_FCS_WriteDocumentation($options_o)
