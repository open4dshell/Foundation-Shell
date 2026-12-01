//Fnd_Wnd_Init

//$o:=New object
//GET WINDOW RECT($left;$top;$right;$bottom)
//FORM GET PROPERTIES("___TestForm";$width;$height)

//$o.Left:=$left
//$o.Top:=$top
//$o.Right:=$right
//$o.Bottom:=$bottom
//$o.windowWidth:=$right-$left
//$o.windowHeight:=$bottom-$top
//$o.formWidth:=$width
//$o.formHeight:=$height
//$o.screenWidth:=Screen width
//$o.screenHeight:=Screen height
//$o.menuBar:=Menu bar height
//$o.toolbarHeight:=Fnd.Wnd.toolbarHeight
////$o.titleBarHeight:=$o.formHeight-($top-$bottom)

//SET TEXT TO PASTEBOARD(JSON Stringify($o;*))