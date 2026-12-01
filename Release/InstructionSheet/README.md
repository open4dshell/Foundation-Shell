# Foundation 6.0 for 4D

This disk image holds the compiled Foundation component for one 4D version, `Foundation.4dbase`, code signed and notarised. Foundation is an open-source application shell for 4D (MIT licence). The image name ends in the target it was built for: `20L` (4D 20 LTS), `20R` (4D 20 R), `21L` (4D 21 LTS) or `21R` (4D 21 R). Use the one that matches the 4D that opens your database. The floor is 4D 20 LTS.

## Before you start

**Commit your database to version control, or back it up.** At the first interpreted start-up with the new component, Foundation checks the `Fnd_Host_` methods and the compiler method it installed in your database earlier. If one is out of date, it is rewritten without asking, because your database would not compile otherwise; the previous code is kept below the new code as a comment. Your hook methods, forms and pictures are never replaced, and nothing else is added until you choose Install in the installer.

## Installing into a new database

1. Copy `Foundation.4dbase` into the `Components` folder beside your project.
2. Open the database in 4D, interpreted.
3. Run the method `Fnd_Shell_Installer`, read what it would add, and choose Install or Cancel.
4. Restart the database, so the new tables are available and the new methods compile.

## Replacing an existing Foundation

1. Quit 4D and commit or back up your database.
2. Replace `Foundation.4dbase` in the `Components` folder with the one from this disk image.
3. Open the database interpreted, run `Fnd_Shell_Installer`, and read its page: it lists anything missing, tables that need a primary key or journaling, and forms that differ from the current ones.
4. Choose Install, then restart the database.

A compiled host, a server and a remote client are never changed by Foundation.

## Upgrading from Foundation 5

Read the "From Foundation 5" section at the top of `UPGRADING.md` before opening the database. It lists the removed and renamed methods, the behaviour changes and what the installer does.

## Where to find more

* Upgrade notes: `Release/UPGRADING.md` in the Foundation repository, <https://github.com/open4dshell/Foundation-Shell>, public from 1 December 2026
* Home page, downloads, documentation and the installer page: <https://foundation.open4dshell.com>
* Demo database, Foundation Product Sales: <https://github.com/open4dshell/Foundation-Product-Sales>
* `Installing Foundation.pdf` on this disk image is a one-page summary of the steps for a new database.

Foundation was created by Dave Batton and developed by Walt Nelson; it is maintained by Wayne Stewart. See the About box and `LICENSE`.
