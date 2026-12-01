//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CanCallHostMethod --> Boolean

// True when EXECUTE METHOD, called from the component, will actually reach the
//   named host method: the method exists and carries "Shared by components and
//   host database". One that exists unshared raises -10508 when called.

// Not thread safe, because METHOD Get attribute is not - probe once and cache
//   the answer rather than asking per call.

// The name must be literal. METHOD GET NAMES honours the @ wildcard, so a name
//   containing one answers for whatever it happens to match.

// Access: Shared

// Parameters:
//   $methodName_t : Text : Name of the host method

// Returns:
//   $callable_b : Boolean : True when the method exists and is shared

// Created by Wayne Stewart (Claude) on 2026-08-26
// ----------------------------------------------------

#DECLARE($methodName_t : Text)->$callable_b : Boolean

ARRAY TEXT($names_at; 0)

METHOD GET NAMES($names_at; $methodName_t; *)  // * means look in the host

// Existence first: METHOD Get attribute raises error 317 on a name it does not
//   know, so the short-circuit here is load-bearing, not a style choice.
$callable_b:=(Find in array($names_at; $methodName_t)#-1) && (METHOD Get attribute($methodName_t; Attribute shared; *))
