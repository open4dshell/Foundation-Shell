//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_zProbeHostLists ($listName_t : Text) --> Object

// A diagnostic, kept deliberately: the answer varies by host, and knowing which
//   route works in a particular database decides how that host is migrated off
//   4D lists.

// Reports, from inside the component, which routes to a host's choice list
//   actually work. Call it from a host with the name of one of the host's own
//   lists.

// ```
//   Fnd_VS_zProbeHostLists("VS_Table002_EN")
// ```

// Each route is reported as an object with a "worked" Boolean and what it
//   found, so one call answers all of them and a failure in one does not hide
//   the rest. A route that raises is silenced and reports worked:False with no
//   further detail: Try...Catch...End try, which could report the error, is
//   20 R5 and this component still builds on 20.x LTS.

// Access: Shared

// Parameters:
//   $listName_t : Text : The name of a list belonging to the HOST database

// Returns:
//   $result_o : Object : One property per route attempted

// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------

#DECLARE($listName_t : Text)->$result_o : Object

var $route_o : Object
var $listRef_i; $itemRef_i : Integer
var $itemText_t : Text
var $file : 4D.File
var $lists_o : Object
var $names_c : Collection
var $currentOnErrMethod_t : Text

ARRAY TEXT($items_at; 0)

$result_o:=New object("listName"; $listName_t; "componentVersion"; Fnd_VS_Info("version"))

//MARK:- route 1: Load list

// The classic route. Returns 0 rather than raising when the list is not
//   visible, so the reference is the evidence, not the absence of an error.
$route_o:=New object("worked"; False)

$listRef_i:=0
$currentOnErrMethod_t:=Method called on error
ON ERR CALL("Fnd_Gen_SilentError")
$listRef_i:=Load list($listName_t)
ON ERR CALL($currentOnErrMethod_t)

$route_o.reference:=$listRef_i

If ($listRef_i#0)
	$route_o.worked:=True
	$route_o.itemCount:=Count list items($listRef_i)

	If ($route_o.itemCount>0)
		GET LIST ITEM($listRef_i; 1; $itemRef_i; $itemText_t)
		$route_o.firstItem:=$itemText_t

	End if

	CLEAR LIST($listRef_i)

Else
	$route_o.note:="Load list returned 0 - the list was not found from here"

End if

$result_o.loadList:=$route_o

//MARK:- route 2: LIST TO ARRAY

// The route Fnd_VS_CreateNameLists says a component cannot use, per a comment
//   from 2009. This is the claim under test.
$route_o:=New object("worked"; False)

$currentOnErrMethod_t:=Method called on error
ON ERR CALL("Fnd_Gen_SilentError")
LIST TO ARRAY($listName_t; $items_at)
ON ERR CALL($currentOnErrMethod_t)

$route_o.itemCount:=Size of array($items_at)
$route_o.worked:=($route_o.itemCount>0)

If ($route_o.itemCount>0)
	$route_o.firstItem:=$items_at{1}

End if

$result_o.listToArray:=$route_o

//MARK:- route 3: the host's lists.json

// Project format keeps choice lists in a JSON file. In 2009 the binary format
//   had no such file, so this route did not exist to be ruled out.
$route_o:=New object("worked"; False)

$file:=File("/PROJECT/Sources/lists.json"; *)  // * reads the HOST, not the component
$route_o.path:=$file.path
$route_o.exists:=$file.exists

If ($file.exists)

	// Only the read and the parse can raise, so only they are silenced.
	$lists_o:=Null
	$currentOnErrMethod_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	$lists_o:=JSON Parse($file.getText("UTF-8"))
	ON ERR CALL($currentOnErrMethod_t)

	If ($lists_o#Null)
		$names_c:=OB Keys($lists_o)
		$route_o.listsInFile:=$names_c.length
		$route_o.hasRequestedList:=($lists_o[$listName_t]#Null)

		If ($lists_o[$listName_t]#Null)
			$route_o.worked:=True
			$route_o.itemCount:=$lists_o[$listName_t].items.length

			If ($route_o.itemCount>0)
				$route_o.firstItem:=$lists_o[$listName_t].items[0].text

			End if

		End if

	End if

End if

$result_o.hostListsJson:=$route_o
