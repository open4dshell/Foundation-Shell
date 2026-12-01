//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffHead ($leftTitle_t : Text; $rightTitle_t : Text) --> $html_t : Text

// Opens a side-by-side diff table: the <table class="fnd-diff"> tag, its columns and the heading row.

// Access: Private

// Parameters:
//   $leftTitle_t  : Text : Left heading (escaped here)
//   $rightTitle_t : Text : Right heading (escaped here)

// Returns:
//   $html_t : Text : The opening of the table

// Created by Wayne Stewart (Claude) on 2026-11-23
// ----------------------------------------------------

#DECLARE($leftTitle_t : Text; $rightTitle_t : Text) -> $html_t : Text

$html_t:="<table class=\"fnd-diff\"><colgroup><col class=\"fnd-diff-cn\"><col><col class=\"fnd-diff-cn\"><col></colgroup>"
$html_t+=("<tr><th colspan=\"2\">"+Fnd_Gen_DiffEsc($leftTitle_t)+"</th><th colspan=\"2\" class=\"fnd-diff-div\">"+Fnd_Gen_DiffEsc($rightTitle_t)+"</th></tr>"+Char(Line feed))
