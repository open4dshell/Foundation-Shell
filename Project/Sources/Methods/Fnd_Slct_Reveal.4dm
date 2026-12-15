//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Reveal

// Shows the Select list, which opens hidden, once its columns have their opening widths,
//   and notes what Fnd_Slct_Dialog needs to work out the size of the next window. Runs in
//   the Select form.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

var $best_i; $height_i; $left_i; $top_i; $right_i; $bottom_i : Integer

OBJECT GET BEST SIZE(*; "Fnd_Slct_Text1_t"; $best_i; $height_i)
Form.headingWidth:=$best_i
GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; Form.windowID)
Form.openWidth:=$right_i-$left_i
Form.fitted:=True
OBJECT SET VISIBLE(*; "Fnd_Slct_List"; True)
