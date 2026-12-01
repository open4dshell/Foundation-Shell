# Hook templates

One file per hook method Foundation generates in a host, exactly as
`Fnd_Gen_HookTemplate` writes it, with `{{date}}` where the creation date goes.
Edit them in VS Code or any text editor.

Extracted 2026-12-01 from `Fnd_Gen_HookTemplate`, identical to element 0 of
`Resources/Fnd_Shell_Installer/HookTemplates.json` at the time.

**Not yet the source of truth.** Until the 4D tooling (FND-136) exists, an edit here has
to be carried into `Fnd_Gen_HookTemplate` (by hand or with an agent), and
`Release/Scripts/build-hooktemplates.py <release>` re-run to refresh the JSON.
