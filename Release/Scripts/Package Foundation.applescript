-- Package Foundation
-- Double-click to run Release/Scripts/package.sh in Terminal for the version in
-- Resources/InfoPlist.json. The app must sit in the repository's Builds folder;
-- the repository is the folder above it.
--
-- Rebuild the app from this source with:
--   osacompile -o "Builds/Package Foundation.app" "Release/Scripts/Package Foundation.applescript"

set appPath to POSIX path of (path to me)
set repoPath to do shell script "cd " & quoted form of appPath & "/../.. && pwd"

set versionCommand to "python3 -c 'import json; print(json.load(open(\"Resources/InfoPlist.json\", encoding=\"utf-8-sig\"))[\"CFBundleShortVersionString\"])'"
set foundationVersion to do shell script "cd " & quoted form of repoPath & " && " & versionCommand

set answer to display dialog "Make, sign and notarise the four DMGs for Foundation " & foundationVersion & "?" & return & return & "The components must already be built in Builds/Components." buttons {"Cancel", "Package"} default button "Package" with title "Package Foundation"

if button returned of answer is "Package" then
	tell application "Terminal"
		activate
		do script "cd " & quoted form of repoPath & " && Release/Scripts/package.sh " & quoted form of foundationVersion
	end tell
end if
