//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_SanityEventMap ({$schema_o : Object}) --> Collection

// Lists 4D's form event constants with the name each has in a form's "events" (form.4DForm).
//   Given 4D's forms schema, a name the schema's events enum does not list comes back as "",
//   so that event is left out of any check that needs its form name.

// Access: Private

// Parameters:
//   $schema_o : Object : 4D's forms schema, from Fnd_FCS_SanitySchema (optional)

// Returns:
//   $events_c : Collection : one object per constant: constant (as written in code, such as
//      "On Clicked") and json (as written in a form, such as "onClick", or "")

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($schema_o : Object)->$events_c : Collection

var $pairs_c; $enum_c : Collection
var $i : Integer
var $anyOf_v : Variant

// Constant names from 4D's list of form events; form names from the events enum of 4D 20.9's
//   formsSchema.json. The two lists are one to one. Most pairs follow the obvious rule; the
//   exceptions are On Clicked, On Double Clicked, On Alternative Click, On Column Moved,
//   On Row Moved and On Menu Selected.
$pairs_c:=New collection(\
"On Activate"; "onActivate"; \
"On After Edit"; "onAfterEdit"; \
"On After Keystroke"; "onAfterKeystroke"; \
"On After Sort"; "onAfterSort"; \
"On Alternative Click"; "onAlternateClick"; \
"On Before Data Entry"; "onBeforeDataEntry"; \
"On Before Keystroke"; "onBeforeKeystroke"; \
"On Begin Drag Over"; "onBeginDragOver"; \
"On Begin URL Loading"; "onBeginURLLoading"; \
"On Bound Variable Change"; "onBoundVariableChange"; \
"On Clicked"; "onClick"; \
"On Close Box"; "onCloseBox"; \
"On Close Detail"; "onCloseDetail"; \
"On Collapse"; "onCollapse"; \
"On Column Moved"; "onColumnMove"; \
"On Column Resize"; "onColumnResize"; \
"On Data Change"; "onDataChange"; \
"On Deactivate"; "onDeactivate"; \
"On Delete Action"; "onDeleteAction"; \
"On Display Detail"; "onDisplayDetail"; \
"On Double Clicked"; "onDoubleClick"; \
"On Drag Over"; "onDragOver"; \
"On Drop"; "onDrop"; \
"On End URL Loading"; "onEndURLLoading"; \
"On Expand"; "onExpand"; \
"On Footer Click"; "onFooterClick"; \
"On Getting focus"; "onGettingFocus"; \
"On Header"; "onHeader"; \
"On Header Click"; "onHeaderClick"; \
"On Load"; "onLoad"; \
"On Load Record"; "onLoadRecord"; \
"On Long Click"; "onLongClick"; \
"On Losing focus"; "onLosingFocus"; \
"On Menu Selected"; "onMenuSelect"; \
"On Mouse Enter"; "onMouseEnter"; \
"On Mouse Leave"; "onMouseLeave"; \
"On Mouse Move"; "onMouseMove"; \
"On Mouse Up"; "onMouseUp"; \
"On Open Detail"; "onOpenDetail"; \
"On Open External Link"; "onOpenExternalLink"; \
"On Outside Call"; "onOutsideCall"; \
"On Page Change"; "onPageChange"; \
"On Plug in Area"; "onPluginArea"; \
"On Printing Break"; "onPrintingBreak"; \
"On Printing Detail"; "onPrintingDetail"; \
"On Printing Footer"; "onPrintingFooter"; \
"On Resize"; "onResize"; \
"On Row Moved"; "onRowMove"; \
"On Row Resize"; "onRowResize"; \
"On Scroll"; "onScroll"; \
"On Selection Change"; "onSelectionChange"; \
"On Timer"; "onTimer"; \
"On Unload"; "onUnload"; \
"On URL Filtering"; "onURLFiltering"; \
"On URL Loading Error"; "onURLLoadingError"; \
"On URL Resource Loading"; "onURLResourceLoading"; \
"On Validate"; "onValidate"; \
"On VP Range Changed"; "onVPRangeChanged"; \
"On VP Ready"; "onVPReady"; \
"On Window Opening Denied"; "onWindowOpeningDenied")

If (Count parameters>0)
	If ($schema_o#Null)
		$anyOf_v:=$schema_o.definitions.types.events.properties.events.items.anyOf
		If ((Value type($anyOf_v)=Is collection) && ($anyOf_v.length>0) && (Value type($anyOf_v[0])=Is object))
			If (Value type($anyOf_v[0].enum)=Is collection)
				$enum_c:=$anyOf_v[0].enum
			End if
		End if
	End if
End if

$events_c:=New collection

For ($i; 0; ($pairs_c.length-1); 2)
	If (($enum_c#Null) && ($enum_c.indexOf($pairs_c[$i+1])<0))
		$events_c.push(New object("constant"; $pairs_c[$i]; "json"; ""))
	Else
		$events_c.push(New object("constant"; $pairs_c[$i]; "json"; $pairs_c[$i+1]))
	End if
End for
