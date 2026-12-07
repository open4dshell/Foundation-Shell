//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_BufferEntry
//
// Buffer routed entries inside their owning worker; immediate and size triggers flush here.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($entry_o : Object)
Fnd_Log_Init
var $key_t; $path_t : Text
var $buffer_o : Object
$path_t:=Folder($entry_o.folder; fk platform path).platformPath+$entry_o.file
$key_t:=Generate digest(Lowercase(File($path_t; fk platform path).platformPath)+String($entry_o.destinations); MD5 digest)
$buffer_o:=Fnd.Log.buffers[$key_t]
If ($buffer_o=Null)
    $buffer_o:=New object("entries"; New collection; "characters"; 0; "started"; Milliseconds; "settings"; $entry_o.settings; "path"; $path_t)
    Fnd.Log.buffers[$key_t]:=$buffer_o
End if
// For aliases sharing a file, the stricter interval applies to pending entries.
$buffer_o.settings.flushInterval:=(($buffer_o.settings.flushInterval<$entry_o.settings.flushInterval) ? $buffer_o.settings.flushInterval : $entry_o.settings.flushInterval)
$buffer_o.entries.push($entry_o)
$buffer_o.characters:=$buffer_o.characters+Length($entry_o.renderedLine)
If ($entry_o.flushNow || Not($entry_o.settings.useBatch) || ($entry_o.settings.flushInterval=0) || ($buffer_o.entries.length>=$entry_o.settings.flushEntryLimit) || ($buffer_o.characters>=$entry_o.settings.flushCharLimit))
    Fnd_Log_WriteBuffer($key_t)
End if
