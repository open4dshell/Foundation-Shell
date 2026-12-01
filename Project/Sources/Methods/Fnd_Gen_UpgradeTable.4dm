//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_UpgradeTable ($tableName_t : Text) --> Boolean

// Upgrades a table Foundation made in the host (see Fnd_Gen_TableUpgradeReason): gives it
//   ID as its primary key and puts it in the host's journal. A row whose ID is empty, or the same
//   as an earlier row's, is given a new ID above the table's highest; no other row is changed.
//   The table's sequence number is raised to that highest ID if it was behind. Returns True when the table needs nothing further. On False the table is left as it
//   was, apart from any rows already renumbered. Call it for a table that exists, in an
//   interpreted host.

// Access: Private

// Parameters:
//   $tableName_t : Text : The table name, without brackets

// Returns:
//   $upgraded_b : Boolean : True if the table now has a primary key and is journaled

// Created by Wayne Stewart (Claude) on 2026-11-16
// ----------------------------------------------------

#DECLARE($tableName_t : Text)->$upgraded_b : Boolean

var $table_i; $field_i; $tableNumber_i; $idField_i; $index_i; $type_i; $highest_i : Integer
var $failed_b : Boolean
var $sql_t; $oldHandler_t : Text
var $table_ptr; $idField_ptr : Pointer
var $offenders_c : Collection
var $used_o : Object
ARRAY LONGINT($ids_ai; 0)

For ($table_i; 1; Fnd_Shell_CommandWrapper("Get last table number"))

	If (Is table number valid($table_i))

		If (Table name($table_i)=$tableName_t)
			$tableNumber_i:=$table_i
		End if

	End if

End for

If ($tableNumber_i>0)

	For ($field_i; 1; Fnd_Shell_CommandWrapper("Get last field number"; $tableNumber_i))

		If (Is field number valid($tableNumber_i; $field_i))

			If (Field name($tableNumber_i; $field_i)="ID")
				$idField_i:=$field_i
			End if

		End if

	End for

	If (($idField_i>0) && (Fnd_Gen_TableUpgradeReason($tableName_t)="key"))
		$table_ptr:=Table($tableNumber_i)
		$idField_ptr:=Field($tableNumber_i; $idField_i)
		$type_i:=Type($idField_ptr->)

		// A key needs distinct, non-empty IDs. Only a number can be renumbered from the sequence.
		If (($type_i=Is longint) || ($type_i=Is integer) || ($type_i=Is real))
			READ WRITE($table_ptr->)
			ALL RECORDS($table_ptr->)
			SELECTION TO ARRAY($idField_ptr->; $ids_ai)

			// The first row of each ID keeps it; an empty ID or a repeat marks the row for a new one
			$used_o:=New object
			$offenders_c:=New collection

			For ($index_i; 1; Size of array($ids_ai))

				If ($ids_ai{$index_i}>$highest_i)
					$highest_i:=$ids_ai{$index_i}
				End if

				If (($ids_ai{$index_i}#0) && ($used_o[String($ids_ai{$index_i})]=Null))
					$used_o[String($ids_ai{$index_i})]:=True
				Else
					$offenders_c.push($index_i)
				End if

			End for

			For each ($index_i; $offenders_c)

				If (Not($failed_b))
					GOTO SELECTED RECORD($table_ptr->; $index_i)

					If (Locked($table_ptr->))
						$failed_b:=True

					Else

						$highest_i:=$highest_i+1
						$idField_ptr->:=$highest_i
						SAVE RECORD($table_ptr->)
					End if

				End if

			End for each

			// Saving a record does not advance the sequence, and a new row takes its ID from it
			If (Get database parameter($table_ptr->; Table sequence number)<$highest_i)
				SET DATABASE PARAMETER($table_ptr->; Table sequence number; $highest_i)
			End if

			UNLOAD RECORD($table_ptr->)
			REDUCE SELECTION($table_ptr->; 0)
		End if

		If (Not($failed_b))
			$sql_t:="ALTER TABLE "+$tableName_t+" ADD PRIMARY KEY (ID)"
			$oldHandler_t:=Method called on error
			ON ERR CALL("Fnd_Gen_SilentError")
			Begin SQL
				EXECUTE IMMEDIATE :$sql_t;
			End SQL
			ON ERR CALL($oldHandler_t)
		End if
	End if

	// Journaling needs the key, so it is tried only once the table has one
	If (Fnd_Gen_TableUpgradeReason($tableName_t)="journal")
		$sql_t:="ALTER TABLE "+$tableName_t+" ENABLE LOG"
		$oldHandler_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")
		Begin SQL
			EXECUTE IMMEDIATE :$sql_t;
		End SQL
		ON ERR CALL($oldHandler_t)
	End if

	$upgraded_b:=(Fnd_Gen_TableUpgradeReason($tableName_t)="")
End if
