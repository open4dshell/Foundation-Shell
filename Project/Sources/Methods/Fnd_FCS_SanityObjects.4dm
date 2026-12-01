//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_SanityObjects ($form_o : Object) --> Collection

// Lists every object of a parsed form (form.4DForm) on every page, with each list box
//   column and each column's header and footer. Objects of an inherited form are not listed.

// Access: Private

// Parameters:
//   $form_o : Object : The parsed form

// Returns:
//   $entries_c : Collection : one object per entry: name, kind ("object", "column", "header"
//      or "footer"), page (number) and object (the entry's JSON object)

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($form_o : Object)->$entries_c : Collection

var $page_v; $column_v : Variant
var $object_o; $page_o; $column_o : Object
var $name_t; $part_t : Text
var $page_i : Integer

$entries_c:=New collection

If ($form_o#Null)
	If (Value type($form_o.pages)=Is collection)
		$page_i:=0

		For each ($page_v; $form_o.pages)
			If (Value type($page_v)=Is object)
				$page_o:=$page_v
				If (Value type($page_o.objects)=Is object)

					For each ($name_t; $page_o.objects)
						$object_o:=$page_o.objects[$name_t]

						If ($object_o#Null)
							$entries_c.push(New object("name"; $name_t; "kind"; "object"; "page"; $page_i; "object"; $object_o))

							If (Value type($object_o.columns)=Is collection)
								For each ($column_v; $object_o.columns)
									If (Value type($column_v)=Is object)
										$column_o:=$column_v
										$entries_c.push(New object("name"; String($column_o.name); "kind"; "column"; "page"; $page_i; "object"; $column_o))

										For each ($part_t; New collection("header"; "footer"))
											If (Value type($column_o[$part_t])=Is object)
												$entries_c.push(New object("name"; String($column_o[$part_t].name); "kind"; $part_t; "page"; $page_i; "object"; $column_o[$part_t]))
											End if
										End for each
									End if
								End for each
							End if
						End if
					End for each

				End if
			End if

			$page_i:=$page_i+1
		End for each
	End if
End if
