//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgPageHtml ({$item_o : Object {; $results_c : Collection}}) --> Text

// Builds the page the Configurator's web area shows, from the files in
//   Resources/Fnd_Dev_Configurator: page.html, which holds the styling, around the body to
//   show. With results, the body is results.html with one line for each result, a check mark for
//   one that went well and a warning sign for one that failed, with its reason. Otherwise it is the
//   page of the item, headed by the reason when there is nothing to do or the item is not
//   available; with no item it is
//   welcome.html. The hooks page says how many hook methods wait for review: the item's hookCount when
//   it has one, "Checking" while its checking is True, otherwise counted there and then. The icon
//   converter's page lists the host's own toolbar pictures, when it set a folder for them.

// Access: Private

// Parameters:
//   $item_o    : Object     : An item of Fnd_Gen_CfgItems (optional, default none)
//   $results_c : Collection : The results of Fnd_Gen_CfgInstall (optional, default none)

// Returns:
//   $html_t : Text : The page

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($item_o : Object; $results_c : Collection)->$html_t : Text

var $body_t; $lines_t; $status_t; $mark_t; $class_t : Text
var $count_i : Integer
var $result_o; $set_o : Object
var $escape_f : 4D.Function

$escape_f:=Formula(Replace string(Replace string(Replace string(Replace string($1; "&"; "&amp;"; *); "<"; "&lt;"; *); ">"; "&gt;"; *); Char(Double quote); "&quot;"; *))

Case of
	: ($results_c#Null)
		$lines_t:=""

		For each ($result_o; $results_c)
			$mark_t:=Choose(Bool($result_o.ok); "✅"; "⚠️")
			$class_t:=Choose(Bool($result_o.ok); ""; " class=\"bad\"")
			$lines_t:=$lines_t+"<li"+$class_t+">"+$mark_t+" <strong>"+$escape_f.call(Null; String($result_o.name))+"</strong>: "+$escape_f.call(Null; String($result_o.message))+"</li>"+Char(Line feed)
		End for each

		$body_t:=Replace string(File("/RESOURCES/Fnd_Dev_Configurator/results.html").getText("UTF-8"); "{{results}}"; $lines_t; *)

	: ($item_o=Null)
		$body_t:=File("/RESOURCES/Fnd_Dev_Configurator/welcome.html").getText("UTF-8")

	Else
		$body_t:=File("/RESOURCES/Fnd_Dev_Configurator/"+String($item_o.page)).getText("UTF-8")

		If ($item_o.id="hooks")
			// The Configurator counts after showing the page (Fnd_Gen_CfgHookCount) and keeps the count
			Case of
				: ($item_o.hookCount#Null)
					$count_i:=Num($item_o.hookCount)
				: (Bool($item_o.checking))
					$count_i:=-1
				Else
					$count_i:=Fnd_Gen_HookStates.query("offer # :1"; "replace").length
			End case

			Case of
				: ($count_i<0)
					$status_t:="Checking the hook methods…"
				: ($count_i=0)
					$status_t:="No hook method needs review now. Either you have not changed the ones Foundation made, or Foundation has nothing new for them."
				Else
					$status_t:=String($count_i)+" hook method"+Choose($count_i=1; " holds"; "s hold")+" your own code, which Foundation has since changed."
			End case

			$body_t:=Replace string($body_t; "{{status}}"; $escape_f.call(Null; $status_t); *)
		End if

		If ($item_o.id="iconConverter")
			$set_o:=Fnd_Gen_CfgIconHostSet

			If ($set_o.path#"")
				$body_t:=$body_t+Char(Line feed)+"<p>This database has its own toolbar pictures in <code>"+$escape_f.call(Null; String($set_o.relative))+"</code>: "+String($set_o.icons)+" icon"+Choose($set_o.icons=1; ""; "s")+", "+String($set_o.icons-$set_o.converted)+" not yet converted.</p>"
			End if
		End if

		Case of
			: (Bool($item_o.done))
				$body_t:=Replace string($body_t; "</h1>"; "</h1>"+Char(Line feed)+"<p class=\"good\">Nothing to do: "+$escape_f.call(Null; String($item_o.reason))+"</p>"; *)
			: (Not(Bool($item_o.available)))
				$body_t:=Replace string($body_t; "</h1>"; "</h1>"+Char(Line feed)+"<p class=\"bad\">Not available: "+$escape_f.call(Null; String($item_o.reason))+"</p>"; *)
		End case
End case

$html_t:=Replace string(File("/RESOURCES/Fnd_Dev_Configurator/page.html").getText("UTF-8"); "{{body}}"; $body_t; *)
