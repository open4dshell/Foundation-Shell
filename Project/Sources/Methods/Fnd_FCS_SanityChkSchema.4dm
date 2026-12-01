//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_SanityChkSchema ($context_o : Object)

// The sanity check "schema": every form must parse, and must validate against 4D's forms
//   schema. Adds an error finding for a form that does not parse and one for each distinct
//   schema error (at most 20 a form, then one saying how many more), or a single note when
//   the schema is missing. An object is judged against the schema for its own type only, and
//   a property given as a reference ({"$ref": …}) is not judged.

// Access: Private

// Parameters:
//   $context_o : Object : The context from Fnd_FCS_SanityCheck: forms, schema, schemaPath;
//      findings are pushed onto its findings collection

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($context_o : Object)

var $form_o; $result_o; $error_o; $done_o; $object_o; $copy_o; $sub_o; $subResult_o; $subError_o; $reference_o : Object
var $oldHandler_t; $path_t; $prefix_t; $rest_t; $name_t; $key_t; $subPath_t : Text
var $i; $shown_i; $at_i; $dot_i; $page_i : Integer
var $messages_c : Collection
var $value_v : Variant

If ($context_o.schema=Null)
	$context_o.findings.push(New object("check"; "schema"; "severity"; "note"; "where"; "(forms schema)"; \
		"message"; "Expected 4D's forms schema at "+String($context_o.schemaPath)+" but it is missing or does not parse, so no form was validated against it."))
End if

For each ($form_o; $context_o.forms)

	Case of
		: ($form_o.json=Null)
			$context_o.findings.push(New object("check"; "schema"; "severity"; "error"; "where"; $form_o.label; \
				"message"; "Expected a form 4D can open, but "+$form_o.parseError))

		: ($context_o.schema#Null)
			$result_o:=Null
			$oldHandler_t:=Method called on error
			ON ERR CALL("Fnd_Gen_SilentError")
			$result_o:=JSON Validate($form_o.json; $context_o.schema)
			ON ERR CALL($oldHandler_t)

			Case of
				: ($result_o=Null)
					$context_o.findings.push(New object("check"; "schema"; "severity"; "note"; "where"; $form_o.label; \
						"message"; "Expected JSON Validate to apply 4D's forms schema to this form, but it raised an error, so the form was not validated."))

				: (($result_o.success=False) && (Value type($result_o.errors)=Is collection))
					$messages_c:=New collection
					$done_o:=New object  // object path: "done" once judged on its own, "keep" when it cannot be

					For each ($error_o; $result_o.errors)
						$path_t:=String($error_o.jsonPath)

						// pages[n].objects.<name>…: an error inside one form object
						$prefix_t:=""
						$at_i:=Position("].objects."; $path_t)
						If ((Position("pages["; $path_t)=1) && ($at_i>0))
							$page_i:=Num(Substring($path_t; 7; ($at_i-7)))
							$rest_t:=Substring($path_t; ($at_i+10))
							$dot_i:=Position("."; $rest_t)
							$name_t:=($dot_i>0) ? Substring($rest_t; 1; ($dot_i-1)) : $rest_t
							$prefix_t:=Substring($path_t; 1; ($at_i+9))+$name_t
						End if

						Case of
							: ($prefix_t="")
								$messages_c.push($path_t+": "+String($error_o.message))

							: ($done_o[$prefix_t]="keep")
								$messages_c.push($path_t+": "+String($error_o.message))

							: ($done_o[$prefix_t]#Null)
								// Already judged on its own

							Else
								// The form schema tries the object against every object type, and reports each
								//   type it fails; judged against its own type, only the real errors are left
								$object_o:=Null
								If ((Value type($form_o.json.pages)=Is collection) && ($page_i<$form_o.json.pages.length))
									If (Value type($form_o.json.pages[$page_i])=Is object)
										If (Value type($form_o.json.pages[$page_i].objects)=Is object)
											If (Value type($form_o.json.pages[$page_i].objects[$name_t])=Is object)
												$object_o:=$form_o.json.pages[$page_i].objects[$name_t]
											End if
										End if
									End if
								End if

								$subResult_o:=Null
								If ($object_o#Null)
									If ((Value type($object_o.type)=Is text) && (Value type($context_o.schema.definitions)=Is object))
										If (Value type($context_o.schema.definitions[$object_o.type])=Is object)
											// A reference such as {"$ref": "/SOURCES/filters.json#/…"} is what 4D writes, and its
											//   own schema cannot follow it
											$copy_o:=OB Copy($object_o)
											For each ($key_t; OB Keys($copy_o))
												$value_v:=$copy_o[$key_t]
												If (Value type($value_v)=Is object)
													$reference_o:=$value_v
													If (OB Is defined($reference_o; "$ref"))
														OB REMOVE($copy_o; $key_t)
													End if
												End if
											End for each

											// The type's definition through allOf, as the schema's own root does; a $ref at the root does not resolve
											$sub_o:=New object("definitions"; $context_o.schema.definitions; "allOf"; New collection(New object("$ref"; "#/definitions/"+$object_o.type)))
											If (Value type($context_o.schema["$schema"])=Is text)
												$sub_o["$schema"]:=$context_o.schema["$schema"]
											End if

											$oldHandler_t:=Method called on error
											ON ERR CALL("Fnd_Gen_SilentError")
											$subResult_o:=JSON Validate($copy_o; $sub_o)
											ON ERR CALL($oldHandler_t)
										End if
									End if
								End if

								If ($subResult_o=Null)
									$done_o[$prefix_t]:="keep"
									$messages_c.push($path_t+": "+String($error_o.message))
								Else
									$done_o[$prefix_t]:="done"
									If (($subResult_o.success=False) && (Value type($subResult_o.errors)=Is collection))
										For each ($subError_o; $subResult_o.errors)
											$subPath_t:=String($subError_o.jsonPath)
											If (Position("$."; $subPath_t)=1)
												$subPath_t:=Substring($subPath_t; 3)
											End if
											If (($subPath_t="") || ($subPath_t="$"))
												$messages_c.push($prefix_t+": "+String($subError_o.message))
											Else
												$messages_c.push($prefix_t+"."+$subPath_t+": "+String($subError_o.message))
											End if
										End for each
									End if
								End if
						End case
					End for each

					$messages_c:=$messages_c.distinct()
					$shown_i:=($messages_c.length>20) ? 20 : $messages_c.length

					For ($i; 0; ($shown_i-1))
						$context_o.findings.push(New object("check"; "schema"; "severity"; "error"; "where"; $form_o.label; \
							"message"; "4D's forms schema rejects "+$messages_c[$i]))
					End for

					If ($messages_c.length>20)
						$context_o.findings.push(New object("check"; "schema"; "severity"; "error"; "where"; $form_o.label; \
							"message"; "4D's forms schema reports "+String($messages_c.length-20)+" more errors in this form than are listed."))
					End if
			End case
	End case

End for each
