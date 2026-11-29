"""Print the source of one installed function or class, for weblate-shell's def mode.

Runs in Weblate's Django shell, with the dotted name in WEBLATE_DEF.
"""

import inspect
import os
import pydoc

name = os.environ["WEBLATE_DEF"]
obj = pydoc.locate(name)
if obj is None:
    raise SystemExit(f"{name} not found")
obj = inspect.unwrap(obj)
lines, start = inspect.getsourcelines(obj)
print(f"# {inspect.getsourcefile(obj)}:{start}")
print("".join(lines), end="")
