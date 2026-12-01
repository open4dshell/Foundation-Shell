//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_LayoutReset () --> $success_b : Boolean

// Discards any edits and returns the current table to the Standard layout -
//   exactly Fnd_Out_LayoutApply("Standard").

// Access: Private

// Parameters: None

// Returns:
//   $success_b : Boolean : False if Standard's own visible set was never
//               captured (Fnd_Out_OpenDialog hasn't run yet this process)

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE()->$success_b : Boolean

$success_b:=Fnd_Out_LayoutApply("Standard")
