//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_RecordProblem
//
// Validate the host record destination without creating or modifying schema.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE()->$problem_t : Text
var $class_o; $attribute_o : Object
var $name_t : Text
var $fields_c : Collection
$class_o:=ds["Fnd_Log"]
If ($class_o=Null)
    $problem_t:="The host Fnd_Log table is missing. Run Fnd_Log_CreateTable explicitly with the host interpreted, then restart/reopen the database."
Else
    $fields_c:=New collection("ID"; "logTimestamp"; Fnd_Log_OptionLabel; Fnd_Log_OptionLevel; "destinationMask"; "processName"; "message"; "renderedLine")
    For each ($name_t; $fields_c)
        $attribute_o:=$class_o[$name_t]
        If ($attribute_o=Null)
            $problem_t:=$problem_t+" Missing Fnd_Log."+$name_t+"."
        Else
            If (($name_t=Fnd_Log_OptionLevel) || ($name_t="destinationMask"))
                If ($attribute_o.type#"number")
                    $problem_t:=$problem_t+" Fnd_Log."+$name_t+" must be numeric."
                End if
            Else
                If ($attribute_o.type#"string")
                    $problem_t:=$problem_t+" Fnd_Log."+$name_t+" must be text."
                End if
            End if
        End if
    End for each
End if
