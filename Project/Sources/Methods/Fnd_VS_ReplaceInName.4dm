//%attributes = {"invisible":true,"folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_ReplaceInName ($name_t : Text; $old_t : Text; $new_t : Text; $keepFirst_b : Boolean) --> Text

// Replaces one string in one virtual-structure title, for Fnd_VS_ReplaceString.
// When replacing with a space and the title starts with the old string, the first
//   character is preserved (Wayne Stewart, 25 May 2011).

// Access: Private

// Parameters:
//   $name_t : Text : A table or field title
//   $old_t : Text : The string to replace
//   $new_t : Text : Its replacement
//   $keepFirst_b : Boolean : Leave the first character alone when it is $old_t (the replace-with-space case)

// Returns:
//   $result_t : Text : The title with the replacement made

// Created by Wayne Stewart (Claude) on 2026-11-10 - FND-35
// ----------------------------------------------------

#DECLARE($name_t : Text; $old_t : Text; $new_t : Text; $keepFirst_b : Boolean)->$result_t : Text

If ($keepFirst_b & (Substring($name_t; 1; 1)=$old_t))
	$result_t:=Substring($name_t; 1; 1)+Replace string(Substring($name_t; 2); $old_t; $new_t)
Else
	$result_t:=Replace string($name_t; $old_t; $new_t)
End if
