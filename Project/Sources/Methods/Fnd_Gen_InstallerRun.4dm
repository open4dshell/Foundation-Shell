//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_InstallerRun ({$showAlways_b : Boolean {; $showChanges_b : Boolean}}) --> Boolean

// Shows the installer dialog (form Fnd_Shell_Installer) listing what is missing from the host
//   database and, if the developer chooses Install, adds all of it at once: hook methods, host
//   methods, the compiler method, the tables Fnd_Pref, Fnd_List and Fnd_SqNo, and the five forms
//   Foundation's windows are built on (with the pictures they use), with the classic and modern
//   toolbars stored for Fnd_Dev_ToolbarMode. A form already in the host
//   is never replaced. Tables an earlier Foundation made (Fnd_Pref, Fnd_List, Fnd_SqNo, Fnd_Log,
//   Fnd_Reg) that lack a primary key or journaling are listed too, and Install upgrades them;
//   the closing alert names any table that could not be upgraded and any form that could not
//   be written. The page ends with a read-only section naming the forms and pictures already in
//   the host that differ from the ones Foundation carries, each marked superseded or edited
//   (see Fnd_Gen_HostFileStates); Install changes none of them. Before it, a section says how
//   many hook methods already in the host Foundation has changed (see Fnd_Gen_HookStates). They
//   are not listed here. When the dialog closes without a cancelled Install, those the developer
//   never edited are replaced by the current template, each backed up first (see
//   Fnd_Gen_HookApply), and those holding the developer's own code are left as they are and
//   shown in a review window that opens in its own process (see Fnd_Gen_HookReview). Hook
//   updates never open the dialog by themselves. Returns True if the developer chose Install,
//   or if nothing was missing.
//   Shows nothing and returns False in a compiled host or when Foundation is not running in a
//   host. Called with True, it opens the dialog even when nothing is missing: the page then says
//   so, offers only Done and installs nothing. With $showChanges_b also True, the page opens with
//   "What has changed in this release" (from Resources/Fnd_Shell_Installer/changes.json, left out
//   if this release has no entry). The Database methods section and the footer appear only when
//   Install is offered. When Install is offered and the host lacks its On Startup or On Exit
//   database method, the dialog also offers a ticked box, "Start Foundation when this database
//   opens": Install then creates each missing one with a single line calling Fnd_Shell_OnStartup
//   or Fnd_Shell_OnExit. A database method the host already has is never read or changed.
//   The page always shows the modern toolbar's icon sets (Classic, Modern and Modern Light),
//   a tab of examples for each, with a box for each below the page, ticked for a set already in the host; when Install or Done
//   closes the page, each ticked set is copied into the host's Resources/Foundation/Toolbar
//   (see Fnd_Dev_ToolbarIcons), bringing an installed one up to date.
//   Whenever it returns True, the running release is recorded as answered, so the start-up
//   notice (Fnd_Gen_UpdateNotice) does not offer it again. Call it only after Fnd_Gen_Init has run.

// Access: Private

// Parameters:
//   $showAlways_b : Boolean : True to show the page even when nothing is missing (optional, default False)
//   $showChanges_b : Boolean : True to open the page with what has changed in this release (optional, default False)

// Returns:
//   $installed_b : Boolean : True if the developer chose Install (or nothing was missing)

// Created by Wayne Stewart (Claude) on 2026-11-15
// Wayne Stewart (Claude), 2026-12-11 - toolbar icon sets
// Wayne Stewart (Claude), 2026-12-12 - the stored classic and modern toolbars
// ----------------------------------------------------

#DECLARE($showAlways_b : Boolean; $showChanges_b : Boolean)->$installed_b : Boolean

var $window_i; $progress_i; $done_i : Integer
var $oldHandler_t; $version_t; $json_t; $language_t; $html_t; $intro_t; $sections_t; $list_t; $key_t; $paragraph_t; $name_t; $message_t; $logo_t : Text
var $logo_x : Blob
var $logo_pic : Picture
var $tablesMissing_b; $nothingToInstall_b; $offerStartup_b : Boolean
var $changes_c; $missing_c; $kinds_c; $kindItems_c; $failed_c; $changed_c; $hooks_c; $parts_c : Collection
var $strings_o; $all_o; $form_o; $kind_o; $item_o; $entry_o; $record_o : Object
var $startup_file; $exit_file : 4D.File
var $iconSets_c; $iconsCopied_c : Collection
var $set_o : Object
var $created_c : Collection
var $changes_file : 4D.File
var $escape_f : 4D.Function

If (Fnd_Gen_RunningInHost && (Not(Is compiled mode(*))))
	$missing_c:=Fnd_Gen_InstallerItems(True)

	$nothingToInstall_b:=($missing_c.length=0)

	If ($nothingToInstall_b && Not($showAlways_b))
		$installed_b:=True  // Nothing to add, so nothing to ask

	Else
		$escape_f:=Formula(Replace string(Replace string(Replace string(Replace string($1; "&"; "&amp;"; *); "<"; "&lt;"; *); ">"; "&gt;"; *); Char(Double quote); "&quot;"; *))

		// All the languages in one file; English fills any string a language lacks
		$json_t:=File("/RESOURCES/Fnd_Shell_Installer/strings.json").getText("UTF-8")
		$all_o:=JSON Parse($json_t)
		$strings_o:=OB Copy($all_o.en)
		$language_t:=Lowercase(Substring(Get database localization(User system localization); 1; 2))

		If (($language_t#"en") && ($all_o[$language_t]#Null))
			For each ($key_t; $all_o[$language_t])
				$strings_o[$key_t]:=$all_o[$language_t][$key_t]
			End for each
		End if

		// The page: intro paragraphs, then one section per kind with something missing
		$intro_t:=""

		If ($nothingToInstall_b)
			$intro_t:="<p>"+$escape_f.call(Null; $strings_o.alreadyInstalled)+"</p>"+Char(Line feed)

		Else
			For each ($paragraph_t; $strings_o.intro)
				$intro_t:=$intro_t+"<p>"+$escape_f.call(Null; $paragraph_t)+"</p>"+Char(Line feed)
			End for each

		End if

		$kinds_c:=New collection
		$kinds_c.push(New object("kind"; "table"; "heading"; "tablesHeading"; "why"; "tablesWhy"))
		$kinds_c.push(New object("kind"; "hook"; "heading"; "hooksHeading"; "why"; "hooksWhy"))
		$kinds_c.push(New object("kind"; "host"; "heading"; "hostHeading"; "why"; "hostWhy"))
		$kinds_c.push(New object("kind"; "compiler"; "heading"; "compilerHeading"; "why"; "compilerWhy"))
		$kinds_c.push(New object("kind"; "form"; "heading"; "formsHeading"; "why"; "formsWhy"))
		$kinds_c.push(New object("kind"; "upgrade"; "heading"; "upgradeHeading"; "why"; "upgradeWhy"; "listClass"; "wide"))  // Each line carries a reason, too long for the columns
		$sections_t:=""

		// Existence is read from the host's project files; the code of a database method is never read
		If (Not($nothingToInstall_b))
			$startup_file:=Folder(Get 4D folder(Database folder; *); fk platform path).file("Project/Sources/DatabaseMethods/onStartup.4dm")
			$exit_file:=Folder(Get 4D folder(Database folder; *); fk platform path).file("Project/Sources/DatabaseMethods/onExit.4dm")
			$offerStartup_b:=((Not($startup_file.exists)) || (Not($exit_file.exists)))
		End if

		// First whenever Install is offered: Foundation starts and quits only when the host's On Startup and On Exit database methods call it
		If (Not($nothingToInstall_b))
			$sections_t:=$sections_t+"<section><h2>"+$escape_f.call(Null; $strings_o.startupHeading)+"</h2><p>"+$escape_f.call(Null; $strings_o.startupWhy)+"</p><p>"+$escape_f.call(Null; $strings_o.startupLabel)+": <code>Fnd_Shell_OnStartup</code><br>"+$escape_f.call(Null; $strings_o.exitLabel)+": <code>Fnd_Shell_OnExit</code></p>"+Choose($offerStartup_b; "<p>"+$escape_f.call(Null; $strings_o.startupCreate)+"</p>"; "")+"</section>"+Char(Line feed)
		End if

		// When asked for: what this release changed. A missing or unreadable file just leaves it out
		If ($showChanges_b)
			$version_t:=Fnd_Info("version")
			$changes_file:=File("/RESOURCES/Fnd_Shell_Installer/changes.json")

			If ($changes_file.exists)
				$oldHandler_t:=Method called on error
				ON ERR CALL("Fnd_Gen_SilentError")
				$changes_c:=JSON Parse($changes_file.getText("UTF-8"))
				ON ERR CALL($oldHandler_t)
			End if

			If ($changes_c#Null)
				$entry_o:=$changes_c.query("version = :1"; $version_t).first()  // Null if this release has no entry

				If (($entry_o#Null) && ($entry_o.items#Null) && ($entry_o.items.length>0))
					$list_t:=""

					For each ($name_t; $entry_o.items)
						$list_t:=$list_t+"<li>"+$escape_f.call(Null; $name_t)+"</li>"
					End for each

					$sections_t:=$sections_t+"<section><h2>"+$escape_f.call(Null; $strings_o.changesHeading)+"</h2><ul class=\"changes\">"+$list_t+"</ul></section>"+Char(Line feed)
				End if

			End if
		End if

		For each ($kind_o; $kinds_c)
			$kindItems_c:=$missing_c.query("kind = :1"; $kind_o.kind).orderBy("name asc")

			If ($kindItems_c.length>0)
				$list_t:=""

				For each ($item_o; $kindItems_c)
					$name_t:=$item_o.name

					If ($item_o.reason#Null)  // A table upgrade says which of the two it lacks
						$name_t:=$name_t+" ("+String($strings_o["upgradeReason_"+$item_o.reason])+")"
					End if

					$list_t:=$list_t+"<li>"+$escape_f.call(Null; $name_t)+"</li>"
				End for each

				$sections_t:=$sections_t+"<section><h2>"+$escape_f.call(Null; $strings_o[$kind_o.heading])+"</h2><p>"+$escape_f.call(Null; $strings_o[$kind_o.why])+"</p><ul class=\""+String($kind_o.listClass)+"\">"+$list_t+"</ul></section>"+Char(Line feed)
			End if

		End for each

		// The toolbar icon sets, always offered: each is copied into the host's Resources when its box is ticked
		$iconSets_c:=New collection
		$iconSets_c.push(New object("set"; "Classic"; "tab"; "tabClassic"; "box"; "iconClassic"; "text"; "iconsClassic"; "size"; "iconsSizeClassic"))
		$iconSets_c.push(New object("set"; "Lucide"; "tab"; "tabModern"; "box"; "iconModern"; "text"; "iconsModern"; "size"; "iconsSizeModern"))
		$iconSets_c.push(New object("set"; "Phosphor"; "tab"; "tabLight"; "box"; "iconLight"; "text"; "iconsLight"; "size"; "iconsSizeLight"))
		For each ($set_o; $iconSets_c)
			$set_o.installed:=Folder("/RESOURCES/Foundation/Toolbar/"+$set_o.set; *).exists
		End for each 
		
		$sections_t:=$sections_t+Fnd_Gen_InstallerIconHtml($iconSets_c; $strings_o; $escape_f)
		
		// Hook methods already in the host that Foundation has changed: only counted here, reviewed in their own window after this one closes
		$hooks_c:=Fnd_Gen_HookStates

		If ($hooks_c.length>0)
			$paragraph_t:=""
			$done_i:=$hooks_c.query("offer = :1"; "replace").length
			
			If ($done_i>0)
				$paragraph_t:=$paragraph_t+Replace string($strings_o.hookReplaceWhy; "{{count}}"; String($done_i); *)+" "
			End if 
			
			If ($hooks_c.length>$done_i)
				$paragraph_t:=$paragraph_t+Replace string($strings_o.hookReviewWhy; "{{count}}"; String($hooks_c.length-$done_i); *)+" "
			End if 
			
			$sections_t:=$sections_t+"<section><h2>"+$escape_f.call(Null; $strings_o.hookReviewHeading)+"</h2><p>"+$escape_f.call(Null; $paragraph_t+$strings_o.hookBackupWhy)+"</p></section>"+Char(Line feed)
		End if

		// Last, and for information only: Install never touches these
		$changed_c:=Fnd_Gen_HostFileStates.query("state # :1"; "current")

		If ($changed_c.length>0)
			$list_t:=""

			For each ($item_o; $changed_c)
				$list_t:=$list_t+"<li>"+$escape_f.call(Null; $item_o.name)+" ("+$escape_f.call(Null; $strings_o[$item_o.state+"Label"])+")</li>"
			End for each

			$sections_t:=$sections_t+"<section><h2>"+$escape_f.call(Null; $strings_o.changedHeading)+"</h2><p>"+$escape_f.call(Null; $strings_o.changedWhy)+"</p><ul>"+$list_t+"</ul></section>"+Char(Line feed)
		End if

		$html_t:=File("/RESOURCES/Fnd_Shell_Installer/installer.html").getText("UTF-8")
		$html_t:=Replace string($html_t; "{{lang}}"; $escape_f.call(Null; $language_t); *)
		$html_t:=Replace string($html_t; "{{heading}}"; $escape_f.call(Null; $strings_o.heading); *)  // Page title and h1
		// The footer speaks to Install, so a page offering none has no footer
		If ($nothingToInstall_b)
			$html_t:=Replace string($html_t; "<p class=\"footer\">{{footer}}</p>"; ""; *)
		Else
			$html_t:=Replace string($html_t; "{{footer}}"; $escape_f.call(Null; $strings_o.footer); *)
		End if
		$html_t:=Replace string($html_t; "{{intro}}"; $intro_t; *)

		// The logo travels inside the page: a base URL only works on macOS
		DOCUMENT TO BLOB(File("/RESOURCES/logo.png").platformPath; $logo_x)
		BASE64 ENCODE($logo_x; $logo_t)
		$html_t:=Replace string($html_t; "{{logo}}"; "data:image/png;base64,"+$logo_t; *)

		// Last, so that a placeholder written in a hook's code is not taken for one
		$html_t:=Replace string($html_t; "{{sections}}"; $sections_t; *)

		$form_o:=New object("strings"; $strings_o; "html"; $html_t; "nothingToInstall"; $nothingToInstall_b; "offerStartup"; $offerStartup_b; "startFoundation"; $offerStartup_b)
		
		For each ($set_o; $iconSets_c)  // An installed set starts ticked, so installing again brings it up to date
			$form_o[$set_o.box]:=$set_o.installed
		End for each 

		// Counted before the dialog, so Fnd_Shell_Installer can tell whether it was shown
		Use (Storage.Fnd.Gen)
			Storage.Fnd.Gen.installerShown:=Num(Storage.Fnd.Gen.installerShown)+1
		End use

		$window_i:=Open form window("Fnd_Shell_Installer"; Movable form dialog box; Horizontally centered; Vertically centered)
		DIALOG("Fnd_Shell_Installer"; $form_o)
		CLOSE WINDOW  // No reference: one raises error 69 for a window opened by Open form window
		$installed_b:=((OK=1) || $nothingToInstall_b)  // Nothing missing: True whichever button closed it
		
		// The icon sets ticked, whether Install or Done closed the page
		$iconsCopied_c:=New collection
		
		If (OK=1)
			For each ($set_o; $iconSets_c)
				If (Bool($form_o[$set_o.box]))
					If (Fnd_Dev_ToolbarIcons($set_o.set)>0)
						$iconsCopied_c.push($strings_o[$set_o.box])
					End if 
				End if 
			End for each 
		End if 

		// The developer has now dealt with this release, so the start-up notice is not due for it; a "Never ask" is kept
		If ($installed_b)
			$record_o:=Fnd_Gen_UpdateRecord

			If ($record_o=Null)
				$record_o:=New object("notice"; True)
			End if

			$record_o.lastSeenVersion:=Fnd_Info("version")
			Fnd_Gen_UpdateRecord($record_o)
		End if

		If ((OK=1) && (Not($nothingToInstall_b)))
			// The generators ask Fnd_Gen_ConfirmHostChanges, which must already say yes
			Use (Storage.Fnd.Gen)
				Storage.Fnd.Gen.hostChangesAllowed:=True
			End use

			// Tables take a few seconds each, so say what is happening
			$progress_i:=Progress New
			READ PICTURE FILE(File("/RESOURCES/logo.png").platformPath; $logo_pic)
			Progress SET ICON($progress_i; $logo_pic)
			Progress SET TITLE($progress_i; $strings_o.installing; 0; ""; True)

			For each ($item_o; $missing_c)

				If (($item_o.kind#"table") && ($item_o.kind#"upgrade") && ($item_o.kind#"form"))
					$done_i:=$done_i+1
					Progress SET TITLE($progress_i; $strings_o.installing; $done_i/$missing_c.length; $item_o.name; True)
				End if

				Case of
					: ($item_o.kind="hook")
						Fnd_Gen_RequiredHookMethod($item_o.name)

					: ($item_o.kind="host")
						Fnd_Gen_RequiredHostMethod($item_o.name)

					: ($item_o.kind="compiler")
						Fnd_Gen_RequiredCompilerMethod

					: ($item_o.kind="table")
						$tablesMissing_b:=True  // Created below, after the methods
				End case

			End for each

			For each ($item_o; $missing_c.query("kind = :1"; "table"))
				$done_i:=$done_i+1
				Progress SET TITLE($progress_i; $strings_o.installing; $done_i/$missing_c.length; $item_o.name; True)

				Case of
					: ($item_o.name="Fnd_Pref")
						Fnd_Pref_CreateTable

					: ($item_o.name="Fnd_List")
						Fnd_List_CreateTable

					: ($item_o.name="Fnd_SqNo")
						Fnd_SqNo_CreateTable
				End case

			End for each

			// After the tables, so a table made above is never mistaken for one to upgrade
			$failed_c:=New collection

			For each ($item_o; $missing_c.query("kind = :1"; "upgrade"))
				$done_i:=$done_i+1
				Progress SET TITLE($progress_i; $strings_o.installing; $done_i/$missing_c.length; $item_o.name; True)

				If (Not(Fnd_Gen_UpgradeTable($item_o.name)))
					$failed_c.push($item_o.name)
				End if

			End for each

			For each ($item_o; $missing_c.query("kind = :1"; "form"))
				$done_i:=$done_i+1
				Progress SET TITLE($progress_i; $strings_o.installing; $done_i/$missing_c.length; $item_o.name; True)

				If (Not(Fnd_Gen_InstallHostForm($item_o.name)))
					$failed_c.push($item_o.name)
				End if

			End for each

			// The database methods, each only when the host still has none; confirmed by the file existing afterwards
			$created_c:=New collection

			If (($offerStartup_b) && (Bool($form_o.startFoundation)))
				If (Not($startup_file.exists))
					$oldHandler_t:=Method called on error
					ON ERR CALL("Fnd_Gen_SilentError")
					METHOD SET CODE(METHOD Get path(Path database method; "onStartup"; *); "Fnd_Shell_OnStartup"; *)
					ON ERR CALL($oldHandler_t)

					If ($startup_file.exists)
						$created_c.push("On Startup")
					Else
						$failed_c.push("On Startup")
					End if
				End if

				If (Not($exit_file.exists))
					$oldHandler_t:=Method called on error
					ON ERR CALL("Fnd_Gen_SilentError")
					METHOD SET CODE(METHOD Get path(Path database method; "onExit"; *); "Fnd_Shell_OnExit"; *)
					ON ERR CALL($oldHandler_t)

					If ($exit_file.exists)
						$created_c.push("On Exit")
					Else
						$failed_c.push("On Exit")
					End if
				End if
			End if

			Progress QUIT($progress_i)

			$parts_c:=New collection

			Case of
				: ($tablesMissing_b)
					$parts_c.push($strings_o.installed)

				: ($missing_c.query("kind # :1 AND kind # :2"; "upgrade"; "form").length>0)
					$parts_c.push($strings_o.installedNoTables)

				: ($missing_c.query("kind = :1"; "form").length>0)
					$parts_c.push($strings_o.installedForms)

				Else
					$parts_c.push($strings_o.upgraded)
			End case

			If ($failed_c.length>0)
				$parts_c.push($strings_o.notCompleted+" "+$failed_c.join(", "))
			End if

			If ($created_c.length>0)
				$parts_c.push($strings_o.startupCreated+" "+$created_c.join(", "))
			End if
			
			If ($iconsCopied_c.length>0)
				$parts_c.push($strings_o.iconsCopied+" "+$iconsCopied_c.join(", "))
			End if 

			// Both created: nothing is left to add. Otherwise some method of the developer's still needs its line
			If ($created_c.length<2)
				$parts_c.push($strings_o.startupReminder)
			End if

			$message_t:=$parts_c.join("\n\n")

			ALERT($message_t)

		End if

		// Hooks Foundation has changed, unless the developer cancelled an Install: one never edited takes the
		//   new template; the others wait for the developer in the review window, which opens in its own process
		If ($installed_b && ($hooks_c.length>0))
			
			For each ($item_o; $hooks_c.query("offer = :1"; "replace"))
				Fnd_Gen_HookApply($item_o)
			End for each 
			
			If ($hooks_c.query("offer # :1"; "replace").length>0)
				Fnd_Gen_HookReview
			End if 
		End if
	End if
End if
