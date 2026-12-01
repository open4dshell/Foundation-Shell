//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_WriteBuffer
//
// Write one batch using the repaired Foundation physical writer or ORDA record sink.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($key_t : Text)
Fnd_Log_Init
var $buffer_o; $entry_o : Object
var $text_t : Text
var $written_b : Boolean
$written_b:=True
$buffer_o:=Fnd.Log.buffers[$key_t]
If ($buffer_o#Null)
    If ($buffer_o.entries.length>0)
        $entry_o:=$buffer_o.entries[0]
        If ($entry_o.destinations=4)
            For each ($entry_o; $buffer_o.entries)
                Fnd_Log_WriteRecord($entry_o)
            End for each
        Else
            For each ($entry_o; $buffer_o.entries)
                $text_t:=$text_t+$entry_o.renderedLine
            End for each
            $written_b:=Fnd_Log_This($text_t; Folder($entry_o.folder; fk platform path).platformPath; $entry_o.file)
        End if
    End if
    If ($written_b)
        OB REMOVE(Fnd.Log.buffers; $key_t)
    End if
End if
