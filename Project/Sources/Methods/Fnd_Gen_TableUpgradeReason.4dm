//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_TableUpgradeReason ($tableName_t : Text) --> Text

// Says why a table Foundation made in the host needs upgrading: "key" when it has no
//   primary key, "journal" when it has a key but is excluded from the host's journal, or "" when
//   it needs nothing. The journal is judged from the host's catalogue file, so a host without
//   one (a binary host) is judged by the primary key alone. Call it for a table that exists.

// Access: Private

// Parameters:
//   $tableName_t : Text : The table name, without brackets

// Returns:
//   $reason_t : Text : "key", "journal" or ""

// Created by Wayne Stewart (Claude) on 2026-11-16
// ----------------------------------------------------

#DECLARE($tableName_t : Text)->$reason_t : Text

var $keyCount_i; $position_i; $length_i : Integer
var $oldHandler_t; $catalog_t; $name_t : Text
var $catalog_file : 4D.File

$name_t:=$tableName_t  // Begin SQL binds a local variable, not a declared parameter
$keyCount_i:=-1  // Stays -1 if the query fails, which counts as nothing to upgrade

$oldHandler_t:=Method called on error
ON ERR CALL("Fnd_Gen_SilentError")
Begin SQL
	SELECT COUNT(*) FROM _USER_CONSTRAINTS WHERE TABLE_NAME = :$name_t AND CONSTRAINT_TYPE = 'P' INTO :$keyCount_i;
End SQL
ON ERR CALL($oldHandler_t)

If ($keyCount_i=0)
	$reason_t:="key"

Else
	$catalog_file:=File("/PROJECT/Sources/catalog.4DCatalog"; *)

	If ((Not(Is compiled mode(*))) && $catalog_file.exists)
		$catalog_t:=$catalog_file.getText("UTF-8")

		// The table's opening tag; the attribute sits inside it
		If (Match regex("<table\\s[^>]*\\bname=\""+$tableName_t+"\"[^>]*>"; $catalog_t; 1; $position_i; $length_i))

			If (Position("prevent_journaling=\"true\""; Substring($catalog_t; $position_i; $length_i))>0)
				$reason_t:="journal"
			End if

		End if
	End if
End if
