# Window class sketch

An unfinished fluent window builder, `_wnd_sketch`, was removed from `Classes/` before 6.0 rc.1 on 2026-11-23, because a half-built public class frustrates developers. It is kept here as the starting point for FND-114, which would flatten `Fnd_Wnd_OpenWindow` behind a finished class, with `Fnd_Wnd_OpenWindow` kept as the shared method. The class extended `fnd`. The original source follows verbatim.

```4d
Class extends fnd  // cs.fnd._wnd_sketch

// Unfinished sketch of a window class; not for use.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release


property _title_t : Text
property _width_i; _height_i; _position_i; _type_i : Integer
property _hasCloseBox_b : Boolean
//property _title_t : Text
//property _title_t : Text


Class constructor
	Super()
	This._title_t:=""
	This._type_i:=Plain window
	This._hasCloseBox_b:=True
	This._position_i:=Fnd_Wnd_CenterOnScreen
	This._width_i:=0
	This._height_i:=0
	//This._preferences_o:=New object
	
	
	
	//This.StackHOffset_i:=20
	//This.StackVOffset_i:=20
	
Function title($title_t : Text) : Text
	
	If (Count parameters>0)
		This._title_t:=$title_t
	End if 
	
	return This._title_t
	
	
	
Function type($type_i : Integer)->$result_i : Integer
	If (Count parameters>0)
		This.type_i:=$type_i
	End if 
	$result_i:=This.type_i
	
Function position($position_i : Integer)->$result_i : Integer
	If (Count parameters>0)
		This.position_i:=$position_i
	End if 
	$result_i:=This.position_i
	
Function closeBox($enabled_b : Boolean)->$result_b : Boolean
	If (Count parameters>0)
		This.hasCloseBox_b:=$enabled_b
	End if 
	$result_b:=This.hasCloseBox_b
	
Function openWindow($width_i : Integer; $height_i : Integer)->$result_i : Integer
	var $left_i; $top_i; $right_i; $bottom_i : Integer
	
	Case of 
		: (This.position_i=Fnd_Wnd_CenterOnScreen)
			// Center on screen calculation
			
		: (This.position_i=Fnd_Wnd_CenterOnWindow)
			// Center on window calculation
			
	End case 
	
	$result_i:=Open window($left_i; $top_i; $right_i; $bottom_i; This.type_i; This.title_t)
	
Function openFormWindow($table_ptr : Pointer; $formName_t : Text)->$result_i : Integer
	var $form_o : Object
	$form_o:=This._getFormProperties($table_ptr; $formName_t)
	$result_i:=This.openWindow($form_o.width; $form_o.height)
	
Function useSavedPosition($name_t : Text)->$result_b : Boolean
	If (Count parameters=0)
		$name_t:=Current process name
	End if 
	var $prefs_o : Object
	$prefs_o:=This.preferences_o[$name_t]
	If ($prefs_o#Null)
		$result_b:=True
	Else 
		$result_b:=False
	End if 
	
Function closeNow->$result_b : Boolean
	//$result_b:=Process_IsClosing
	
Function _getFormProperties($table_ptr : Pointer; $formName_t : Text)->$result_o : Object
	$result_o:=New object
```
