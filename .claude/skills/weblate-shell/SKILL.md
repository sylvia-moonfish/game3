---
name: weblate-shell
description: Run something against the local Weblate install: check it's up without starting WSL, run the component script (create, update, check), run a Python snippet in its Django shell, grep its installed source for a setting name, or print one function's source. Use for any step in weblate.md that runs through Weblate's shell.
---

Run, from the repo root:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .claude/skills/weblate-shell/weblate-shell.ps1 <mode>
```

| Mode     | Arguments                         | What it runs                                                                                       |
| -------- | --------------------------------- | -------------------------------------------------------------------------------------------------- |
| `status` |                                   | Whether WSL and Weblate are up. Never starts the distro.                                           |
| `check`  |                                   | `scripts/weblate_component.py` with `WEBLATE_ACTION=check`. Read the last line.                    |
| `update` |                                   | The same script with `WEBLATE_ACTION=update`.                                                      |
| `create` | `-Folder <shared or feature>`     | The same script with `WEBLATE_ACTION=create`.                                                      |
| `python` | `-File <path.py>`                 | That file in Weblate's Django shell. Write it in the scratchpad, with its own imports.             |
| `source` | `-Pattern <regex> [-Under <dir>]` | `grep -rnE` over the installed `weblate` package's `.py` files, from `<dir>` (`trans/models`, say), skipping `migrations/`. |
| `def`    | `-Name <dotted.name>`             | The source of one installed function or class, with its file and line (`weblate.auth.permissions.check_unit_add`, say). |

- **Start with `status`.** Every other mode stops with an error when the distro is stopped. Then ask the user to start Weblate, as [weblate.md](../../../docs/developer/weblate.md) says.
- **Every mode reads files from the Windows checkout**, so the component script runs as it is in the working tree, unpushed edits included. Paths can't hold spaces.
- **Korean in a Python file comes through intact**, with or without a BOM: the file is fed in inside Linux, never through PowerShell's pipe.
- **Read a function with `def`, after `source` finds its name.** One call prints the whole body, with no line ranges to guess.
- **An ERROR line "History entry created without a user" is expected** when a snippet saves a component: the shell has no logged-in user. The save still goes through.
- **A `-Pattern` can't contain double quotes**: Windows PowerShell 5.1 mangles them in native arguments. Use `.` in their place.
