//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Nav

// Unit tests for the button list Fnd_Nav keeps on Storage.Fnd.Nav.buttons: adding
//   method and table buttons, updating one by label, deleting, the window height,
//   and the labels Fnd_Nav_WindowWidth copies onto Fnd.Nav for the palette form.
// Nothing here opens the palette.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-10
// ----------------------------------------------------

var $button_o : Object
var $width_i : Integer

Fnd_Nav_Init

//MARK:- Storage.Fnd.Nav and Fnd.Nav exist
Fnd_Test_Assert(Storage.Fnd.Nav#Null; "Storage.Fnd.Nav should exist after Fnd_Nav_Init")
Fnd_Test_Assert(Bool(Storage.Fnd.Nav.Initialized); "Storage.Fnd.Nav.Initialized should be True")
Fnd_Test_Assert(Value type(Storage.Fnd.Nav.buttons)=Is collection; "Storage.Fnd.Nav.buttons should be a collection")
Fnd_Test_Assert(Num(Storage.Fnd.Nav.maxButtons)=40; "maxButtons should be 40 but is "+String(Num(Storage.Fnd.Nav.maxButtons)))
Fnd_Test_Assert(Fnd.Nav#Null; "Fnd.Nav should exist after Fnd_Nav_Init")
Fnd_Test_Assert(Value type(Fnd.Nav.label40)=Is text; "Fnd.Nav.label40 should be text, ready for the form")

//MARK:- start empty
Fnd_Nav_Delete
Fnd_Test_Assert(Storage.Fnd.Nav.buttons.length=0; "Fnd_Nav_Delete with no label should empty the buttons; "+String(Storage.Fnd.Nav.buttons.length)+" remain")
Fnd_Test_Assert(Fnd_Nav_WindowHeight=0; "the window height of an empty palette should be 0 but is "+String(Fnd_Nav_WindowHeight))

//MARK:- a method button
Fnd_Nav_AddButtonMethod("Fnd_Nav_Display"; "Test Alpha")
Fnd_Test_Assert(Storage.Fnd.Nav.buttons.length=1; "one button should exist but "+String(Storage.Fnd.Nav.buttons.length)+" do")
$button_o:=Storage.Fnd.Nav.buttons[0]
Fnd_Test_Assert(String($button_o.label)="Test Alpha"; "the label should be Test Alpha but is \""+String($button_o.label)+"\"")
Fnd_Test_Assert(String($button_o.methodName)="Fnd_Nav_Display"; "the method should be Fnd_Nav_Display but is \""+String($button_o.methodName)+"\"")
Fnd_Test_Assert(Num($button_o.tableNumber)=0; "a method button should have no table but has "+String(Num($button_o.tableNumber)))
Fnd_Test_Assert(Bool(Storage.Fnd.Nav.needsRedraw); "adding a button should set needsRedraw")

//MARK:- the same label again updates, not adds
Fnd_Nav_AddButtonMethod("Fnd_Nav_Display"; "Test Alpha"; 0x00FF0000; 0x000000FF)
Fnd_Test_Assert(Storage.Fnd.Nav.buttons.length=1; "re-adding Test Alpha should not add a button; "+String(Storage.Fnd.Nav.buttons.length)+" exist")
Fnd_Test_Assert(Num(Storage.Fnd.Nav.buttons[0].foregroundColor)=0x00FF0000; "the foreground colour should be updated to red")
Fnd_Test_Assert(Num(Storage.Fnd.Nav.buttons[0].backgroundColor)=0x000000FF; "the background colour should be updated to blue")

//MARK:- a table button
Fnd_Nav_AddButtonTable(->[Fnd_Pref]; "Test Table")
Fnd_Test_Assert(Storage.Fnd.Nav.buttons.length=2; "two buttons should exist but "+String(Storage.Fnd.Nav.buttons.length)+" do")
$button_o:=Storage.Fnd.Nav.buttons[1]
Fnd_Test_Assert(Num($button_o.tableNumber)=Table(->[Fnd_Pref]); "the table number should be Fnd_Pref's but is "+String(Num($button_o.tableNumber)))
Fnd_Test_Assert(String($button_o.methodName)=""; "a table button should have no method but has \""+String($button_o.methodName)+"\"")
Fnd_Test_Assert(Num($button_o.foregroundColor)=Foreground color; "a button added without colours should use the default foreground")

//MARK:- the window and the labels for the form
Fnd_Test_Assert(Fnd_Nav_WindowHeight=40; "two buttons should give a height of 40 but give "+String(Fnd_Nav_WindowHeight))
$width_i:=Fnd_Nav_WindowWidth
Fnd_Test_Assert($width_i>16; "the window width should exceed the 16 pixel margin but is "+String($width_i))
Fnd_Test_Assert(String(Fnd.Nav.label1)="Test Alpha"; "Fnd.Nav.label1 should be Test Alpha but is \""+String(Fnd.Nav.label1)+"\"")
Fnd_Test_Assert(String(Fnd.Nav.label2)="Test Table"; "Fnd.Nav.label2 should be Test Table but is \""+String(Fnd.Nav.label2)+"\"")

//MARK:- delete by label, then all
Fnd_Nav_Delete("Test Alpha")
Fnd_Test_Assert(Storage.Fnd.Nav.buttons.length=1; "deleting Test Alpha should leave one button; "+String(Storage.Fnd.Nav.buttons.length)+" remain")
Fnd_Test_Assert(String(Storage.Fnd.Nav.buttons[0].label)="Test Table"; "the remaining button should be Test Table but is \""+String(Storage.Fnd.Nav.buttons[0].label)+"\"")
Fnd_Nav_Delete("No Such Button")
Fnd_Test_Assert(Storage.Fnd.Nav.buttons.length=1; "deleting an unknown label should change nothing")
Fnd_Nav_Delete
Fnd_Test_Assert(Storage.Fnd.Nav.buttons.length=0; "Fnd_Nav_Delete should leave no buttons; "+String(Storage.Fnd.Nav.buttons.length)+" remain")

//MARK:- done
Fnd_Test_End
