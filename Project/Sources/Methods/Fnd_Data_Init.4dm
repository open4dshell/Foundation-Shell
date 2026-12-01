//%attributes = {"invisible":true,"folder":"Fnd_Data","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Data_Init

// Initializes the state used by the data entry routines. Every Fnd_Data method
//   calls it, so it runs often and is safe to repeat.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Apr 27, 2004
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the Fnd_Data_Info method.
// Modified by Wayne Stewart, 2018-04-16 - Remove Fnd_Gen_ComponentCheck
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release

// ----------------------------------------------------

var $language_t; $listName_t : Text
var $element_i : Integer

ARRAY TEXT($titles_at; 0)
ARRAY LONGINT($listRefs_ai; 0)
ARRAY TEXT($listNames_at; 0)

Fnd_Init  // All Init methods must include this method


//MARK:- shared, once per launch

If ((Storage.Fnd.Data=Null) || (Not(Bool(Storage.Fnd.Data.Initialized))))
	
	// The titles used by Fnd_Data_ParseName. Foundation ships EN and FR, so a
	//   host running in any other language falls back to English rather than
	//   asking for a list that is not there.
	$language_t:=Fnd_Gen_ComponentInfo("Fnd_Loc"; "language")
	$listName_t:="Fnd_Data_NameTitles_EN"
	
	If (Length($language_t)=2)
		LIST OF CHOICE LISTS($listRefs_ai; $listNames_at)
		
		If (Count in array($listNames_at; "Fnd_Data_NameTitles_"+$language_t)>0)
			$listName_t:="Fnd_Data_NameTitles_"+$language_t
			
		End if 
		
	End if 
	
	// Read outside the lock, so only the assembly below holds it.
	LIST TO ARRAY($listName_t; $titles_at)
	
	// Each shared value is created against the property it lands on, inside a
	//   Use of the object being modified — Storage.Fnd to add Data, then
	//   Storage.Fnd.Data to add the collection and fill it. A Use of the parent
	//   alone does not cover the child, and the omission surfaces as -10723 at
	//   End use rather than at the line that caused it.
	Use (Storage.Fnd)
		
		// Re-tested inside the lock, because the test above is not one. Another
		//   process may have built the object while this one read the list.
		If ((Storage.Fnd.Data=Null) || (Not(Bool(Storage.Fnd.Data.Initialized))))
			
			Storage.Fnd.Data:=New shared object("bypassKey"; Option key mask)
			Use (Storage.Fnd.Data)
				Storage.Fnd.Data.nameTitles:=New shared collection
				
				For ($element_i; 1; Size of array($titles_at))
					Storage.Fnd.Data.nameTitles.push(" "+$titles_at{$element_i}+" ")
					
				End for 
				
				// Written last, so "ready" is something a reader can test for.
				//   Existence will not do: the collection has to be added after
				//   the object exists, and a reader takes no lock, so a plain
				//   Null test would call a half built object ready.
				Storage.Fnd.Data.Initialized:=True
			End use 
			
		End if 
		
	End use 
End if 


//MARK:- per process

If (Fnd.Data=Null)
	// One expression builds it and no other process can see it, so the Null
	//   test is enough here — unlike the shared object above.
	Fnd.Data:=New object("formatError"; 0)
	
End if 
