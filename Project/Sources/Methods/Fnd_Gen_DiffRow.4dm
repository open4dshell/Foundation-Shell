//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffRow ($leftKind_t : Text; $leftNo_i : Integer; $leftText_t : Text; $rightKind_t : Text; $rightNo_i : Integer; $rightText_t : Text) --> $row_t : Text

// One row of a side-by-side diff table. A kind is "eq", "del", "add", "ours" or "fill"; "fill"
//   is an empty cell where one side has no line. A line number of 0 is left blank.

// Access: Private

// Parameters:
//   $leftKind_t  : Text    : Kind of the left cell
//   $leftNo_i    : Integer : Left line number (1-based, 0 for none)
//   $leftText_t  : Text    : Left line (escaped here)
//   $rightKind_t : Text    : Kind of the right cell
//   $rightNo_i   : Integer : Right line number
//   $rightText_t : Text    : Right line (escaped here)

// Returns:
//   $row_t : Text : The <tr> element

// Created by Wayne Stewart (Claude) on 2026-11-23
// ----------------------------------------------------

#DECLARE($leftKind_t : Text; $leftNo_i : Integer; $leftText_t : Text; $rightKind_t : Text; $rightNo_i : Integer; $rightText_t : Text) -> $row_t : Text

var $leftShown_b; $rightShown_b : Boolean

$leftShown_b:=(Compare strings($leftKind_t; "fill"; sk char codes)#0)
$rightShown_b:=(Compare strings($rightKind_t; "fill"; sk char codes)#0)

$row_t:=("<tr><td class=\"fnd-diff-n fnd-diff-"+$leftKind_t+"\">"+Choose(($leftNo_i>0) && $leftShown_b; String($leftNo_i); "")+"</td>")
$row_t+=("<td class=\"fnd-diff-c fnd-diff-"+$leftKind_t+"\">"+Choose($leftShown_b; Fnd_Gen_DiffEsc($leftText_t); "")+"</td>")
$row_t+=("<td class=\"fnd-diff-n fnd-diff-div fnd-diff-"+$rightKind_t+"\">"+Choose(($rightNo_i>0) && $rightShown_b; String($rightNo_i); "")+"</td>")
$row_t+=("<td class=\"fnd-diff-c fnd-diff-"+$rightKind_t+"\">"+Choose($rightShown_b; Fnd_Gen_DiffEsc($rightText_t); "")+"</td></tr>"+Char(Line feed))
