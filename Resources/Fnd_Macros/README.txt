Fnd AutoHeader
==============

What it does: when you create a method, it inserts a Foundation header at the top.
The header is chosen from the kind of method: project method, object method, form
method or class. Other kinds of method (database methods, triggers) get nothing.

It is opt-in. Foundation does not install it for you.

To enable it, copy "Fnd AutoHeader.xml" into the 4D "Macros v2" folder in the active
4D folder (on macOS, ~/Library/Application Support/4D/Macros v2/), or into a
project's own "Macros v2" folder.

4D reloads macros when it is next brought to the front.

Caveat: a copy in the shared 4D folder also fires in projects that do not contain
Foundation. There the call to Fnd_Dev_Macro fails. Use a project's own "Macros v2"
folder if you work in such projects.
