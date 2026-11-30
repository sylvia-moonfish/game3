#!/usr/bin/env python3
"""Print everything a session needs from one issue, in one call.

Run from inside the clone:  python scripts/read_issue.py [--brief] <number>
Needs the gh CLI. Standard library only.

Prints the issue's title, state, labels and body, its comments, the issues
blocking it and the ones it blocks, its sub-issues, and its parent with the
parent's sub-issues (its siblings). --brief names the parent but leaves out
the siblings, for an issue read only as background.
docs/agents/issue-tracker.md says how to work the result.
"""

import json
import subprocess
import sys


def gh(*args):
    """Run gh and return its stdout, or None when the call fails (a 404 parent)."""
    result = subprocess.run(
        ["gh", *args], capture_output=True, text=True, encoding="utf-8"
    )
    if result.returncode != 0:
        return None
    return result.stdout


def gh_json(*args):
    out = gh(*args)
    return json.loads(out) if out else None


def issue_lines(issues):
    return [f"  #{i['number']} {i['state'].lower()} {i['title']}" for i in issues] or ["  (none)"]


def sub_issues(number):
    out = gh(
        "api", f"repos/{{owner}}/{{repo}}/issues/{number}/sub_issues", "--paginate",
        "--jq", ".[] | {number, state, title}",
    )
    return [json.loads(line) for line in (out or "").splitlines() if line]


def main():
    args = sys.argv[1:]
    brief = "--brief" in args
    if brief:
        args.remove("--brief")
    if len(args) != 1 or not args[0].lstrip("#").isdigit():
        sys.exit("usage: python scripts/read_issue.py [--brief] <number>")
    number = args[0].lstrip("#")

    issue = gh_json(
        "issue", "view", number, "--json",
        "number,title,state,labels,body,comments,blockedBy,blocking",
    )
    if issue is None:
        sys.exit(f"gh could not read issue #{number}")

    labels = ", ".join(label["name"] for label in issue["labels"]) or "(none)"
    out = [
        f"# #{issue['number']} {issue['title']}",
        f"State: {issue['state'].lower()}",
        f"Labels: {labels}",
        "",
        issue["body"].strip() or "(no body)",
        "",
        "## Comments",
    ]
    for comment in issue["comments"]:
        out += [f"--- {comment['author']['login']}, {comment['createdAt'][:10]}", comment["body"].strip()]
    if not issue["comments"]:
        out.append("  (none)")

    out += ["", "## Blocked by"] + issue_lines(issue["blockedBy"]["nodes"])
    out += ["", "## Blocks"] + issue_lines(issue["blocking"]["nodes"])
    out += ["", "## Sub-issues"] + issue_lines(sub_issues(number))

    parent = gh_json("api", f"repos/{{owner}}/{{repo}}/issues/{number}/parent")
    out += ["", "## Parent"]
    if parent:
        out.append(f"  #{parent['number']} {parent['state']} {parent['title']}")
        if not brief:
            siblings = [s for s in sub_issues(parent["number"]) if str(s["number"]) != number]
            out += ["", "## Siblings"] + issue_lines(siblings)
    else:
        out.append("  (none)")

    sys.stdout.reconfigure(encoding="utf-8")
    print("\n".join(out))


if __name__ == "__main__":
    main()
