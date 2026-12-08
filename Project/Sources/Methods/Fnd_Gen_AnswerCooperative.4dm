//%attributes = {"invisible":true}
// ----------------------------------------------------
// Project Method: Fnd_Gen_AnswerCooperative (key)

// Runs the method that Fnd_Gen_AskCooperative was asked for, in a cooperative process, and
//   leaves its answer in Storage. Started only by Fnd_Gen_AskCooperative. Never mark it as
//   capable: that is what makes its process cooperative.

// Access: Private

// Parameters:
//   $key_t : Text : The property of Storage.Fnd.cooperative that holds the request

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-08
// ----------------------------------------------------

#DECLARE($key_t : Text)

var $request_o : Object
var $answer_v : Variant

$request_o:=Storage.Fnd.cooperative[$key_t]
$answer_v:=Formula from string($request_o.method).apply(Null; $request_o.parameters)

Use ($request_o)
	Case of 
		: (Value type($answer_v)=Is object)
			$request_o.answer:=OB Copy($answer_v; ck shared; $request_o)
		: (Value type($answer_v)=Is collection)
			$request_o.answer:=$answer_v.copy(ck shared; $request_o)
		Else 
			$request_o.answer:=$answer_v
	End case 
	$request_o.done:=True
End use 
