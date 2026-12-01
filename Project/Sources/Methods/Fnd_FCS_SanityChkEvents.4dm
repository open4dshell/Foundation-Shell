//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_SanityChkEvents ($context_o : Object)

// The sanity check "events": the events a form and its objects enable, against the events
//   their methods test. Adds a warning for an event a method tests that can never reach it,
//   because the form (for the form method) or the object (for an object method) does not
//   enable it, or because 4D never sends it to an object method; a note instead when the
//   form's code calls OBJECT SET EVENTS, which may enable it at run time. Adds a note for an
//   event an object enables when its method tests events but never that one. A method that
//   tests no event at all is not judged, and an event without a known form name is skipped.
//   A form that another form inherits, or that has neither a form method nor events of its
//   own, is taken to be inherited: whether its objects get On Load and On Unload is then up
//   to the inheriting form, so that is not judged.

// Access: Private

// Parameters:
//   $context_o : Object : The context from Fnd_FCS_SanityCheck: forms and events; findings are
//      pushed onto its findings collection

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($context_o : Object)

var $form_o; $entry_o; $event_o; $byConstant_o; $byJson_o : Object
var $formEvents_c; $objectEvents_c; $tested_c; $formOnly_c : Collection
var $constant_t; $json_t; $key_t; $where_t; $code_t; $severity_t; $dynamic_t; $method_t : Text
var $dynamic_b; $inherited_b : Boolean
var $inherited_c : Collection

// 4D sends these to the form method only, never to an object method
$formOnly_c:=New collection("onActivate"; "onDeactivate"; "onOutsideCall"; "onPageChange"; "onMenuSelect"; \
	"onBoundVariableChange"; "onCloseBox"; "onResize"; "onLoadRecord"; "onTimer")

$byConstant_o:=New object
$byJson_o:=New object
For each ($event_o; $context_o.events)
	If ($event_o.json#"")
		$byConstant_o[$event_o.constant]:=$event_o.json
		$byJson_o[$event_o.json]:=$event_o.constant
	End if
End for each

// The forms other forms inherit, by name
$inherited_c:=New collection
For each ($form_o; $context_o.forms)
	If ($form_o.json#Null)
		If (Value type($form_o.json.inheritedForm)=Is text)
			$inherited_c.push($form_o.json.inheritedForm)
		End if
	End if
End for each

For each ($form_o; $context_o.forms)
	If ($form_o.json#Null)

		$inherited_b:=((($form_o.table=0) && ($inherited_c.indexOf($form_o.form)>=0)) || ((Value type($form_o.formMethod)#Is text) && Not(OB Is defined($form_o.json; "events"))))

		$formEvents_c:=(Value type($form_o.json.events)=Is collection) ? $form_o.json.events : New collection

		// Events turned on at run time cannot be seen here, so a finding becomes a note
		$dynamic_b:=(Value type($form_o.formMethod)=Is text) && (Position("OBJECT SET EVENTS"; Fnd_IO_StripComments($form_o.formMethod))>0)
		For each ($key_t; $form_o.objectMethods)
			$dynamic_b:=$dynamic_b || (Position("OBJECT SET EVENTS"; Fnd_IO_StripComments($form_o.objectMethods[$key_t]))>0)
		End for each
		$severity_t:=$dynamic_b ? "note" : "warning"
		$dynamic_t:=$dynamic_b ? " unless OBJECT SET EVENTS enables it at run time" : ""

		//MARK: The form method
		If (Value type($form_o.formMethod)=Is text)
			$where_t:=$form_o.label+", form method"
			$tested_c:=Fnd_FCS_SanityEventsTested($form_o.formMethod; $context_o.events)

			For each ($constant_t; $tested_c)
				$json_t:=String($byConstant_o[$constant_t])
				If (($json_t#"") && ($formEvents_c.indexOf($json_t)<0))
					$context_o.findings.push(New object("check"; "events"; "severity"; $severity_t; "where"; $where_t; \
						"message"; "The form method tests "+$constant_t+" but the form does not enable "+$json_t+", so that branch can never run"+$dynamic_t+"."))
				End if
			End for each
		End if

		//MARK: Object methods
		// Only objects on this form: an inherited form's objects, and method files no object
		//   names, are not this check's business
		For each ($entry_o; Fnd_FCS_SanityObjects($form_o.json))
			If (Value type($entry_o.object.method)=Is text)
				// "ObjectMethods/<name>.4dm" names a file of this form; anything else is a project method
				$method_t:=$entry_o.object.method
				$key_t:=""
				If ((Position("ObjectMethods/"; $method_t)=1) && (Length($method_t)>18))
					$key_t:=Substring($method_t; 15; (Length($method_t)-18))
				End if

				If (($key_t#"") && (Value type($form_o.objectMethods[$key_t])=Is text))
					$code_t:=$form_o.objectMethods[$key_t]
					$where_t:=$form_o.label+", object "+$entry_o.name
					$objectEvents_c:=(Value type($entry_o.object.events)=Is collection) ? $entry_o.object.events : New collection
					$tested_c:=Fnd_FCS_SanityEventsTested($code_t; $context_o.events)

					// Handled but not enabled
					For each ($constant_t; $tested_c)
						$json_t:=String($byConstant_o[$constant_t])

						If ($json_t#"")
							Case of
								: ($formOnly_c.indexOf($json_t)>=0)
									$context_o.findings.push(New object("check"; "events"; "severity"; "warning"; "where"; $where_t; \
										"message"; "The method of "+$entry_o.name+" tests "+$constant_t+", which 4D sends only to the form method, so that branch can never run."))

								: ($objectEvents_c.indexOf($json_t)<0)
									$context_o.findings.push(New object("check"; "events"; "severity"; $severity_t; "where"; $where_t; \
										"message"; "The method of "+$entry_o.name+" tests "+$constant_t+" but the object does not enable "+$json_t+", so that branch can never run"+$dynamic_t+"."))

								: ((($json_t="onLoad") || ($json_t="onUnload")) && ($formEvents_c.indexOf($json_t)<0) && Not($inherited_b))
									$context_o.findings.push(New object("check"; "events"; "severity"; $severity_t; "where"; $where_t; \
										"message"; "The method of "+$entry_o.name+" tests "+$constant_t+" and the object enables "+$json_t+", but the form does not, and an object gets "+$constant_t+" only when its form enables it too, so that branch can never run"+$dynamic_t+"."))
							End case
						End if
					End for each

					// Enabled but not handled, judged only for a method that tests events at all
					If ($tested_c.length>0)
						For each ($json_t; $objectEvents_c)
							$constant_t:=String($byJson_o[$json_t])

							If (($constant_t#"") && ($formOnly_c.indexOf($json_t)<0) && ($tested_c.indexOf($constant_t)<0))
								$context_o.findings.push(New object("check"; "events"; "severity"; "note"; "where"; $where_t; \
									"message"; $entry_o.name+" enables "+$json_t+" and its method tests events, but never "+$constant_t+", so that event runs the method for nothing."))
							End if
						End for each
					End if
				End if
			End if
		End for each

	End if
End for each
