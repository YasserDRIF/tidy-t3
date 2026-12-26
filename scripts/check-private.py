#!/usr/bin/env python3
"""Maintainer: stops private words and keys from being shared.

  scripts/check-private.py patch            the lines the patch adds
  scripts/check-private.py history          every text file and message in this repo's history

The private words are regular expressions, one per line, in ~/.config/tidy-t3/private-words.
That file never leaves the maintainer's computer. Lines starting with "allow:" are exceptions.
"""
import os
import re
import subprocess
import sys
from pathlib import Path

here = Path(__file__).resolve().parent.parent
words_file = Path(os.environ.get("TIDY_PRIVATE_WORDS") or Path.home() / ".config/tidy-t3/private-words")

KEYS = [
    r"-----BEGIN [A-Z ]*PRIVATE KEY",
    r"\bgh[pousr]_[A-Za-z0-9]{30,}",
    r"\bgithub_pat_[A-Za-z0-9_]{30,}",
    r"\bsk-[A-Za-z0-9_-]{24,}",
    r"\bxox[abcdeprs]-[A-Za-z0-9-]{10,}",
    r"\bAKIA[0-9A-Z]{16}\b",
    r"\bAIza[0-9A-Za-z_-]{35}",
    r"\beyJ[A-Za-z0-9_-]{15,}\.eyJ[A-Za-z0-9_-]{15,}",
]


def load():
    lines = [l.strip() for l in words_file.read_text().splitlines()] if words_file.is_file() else []
    allow = [re.compile(l[6:].strip(), re.I) for l in lines if l.startswith("allow:")]
    words = [re.compile(l, re.I) for l in lines if l and not l.startswith(("#", "allow:"))]
    if not words:
        sys.exit(f"No list of private words at {words_file}.")
    return words + [re.compile(k) for k in KEYS], allow


def git(*args):
    return subprocess.run(["git", "-C", str(here), *args], check=True, capture_output=True).stdout


def added_lines(patch):
    """Added lines and file names. Binary parts are skipped: they are encoded, not text."""
    binary = False
    for number, line in enumerate(patch.split("\n"), 1):
        if line.startswith("diff --git "):
            binary = False
            yield number, line
        elif line.startswith("GIT binary patch"):
            binary = True
        elif line.startswith("+") and not binary:
            yield number, line[1:]


def check(name, lines, patterns, allow):
    found = 0
    for number, line in lines:
        for ok in allow:
            line = ok.sub("", line)
        for pattern in patterns:
            match = pattern.search(line)
            if match:
                found += 1
                start = max(0, match.start() - 40)
                print(f"{name}:{number}: {line[start:match.end() + 40].strip()}", file=sys.stderr)
    return found


def main():
    patterns, allow = load()
    found = scanned = 0
    if sys.argv[1:] == ["patch"]:
        for name in ("frontend.patch", "lockfile.patch"):
            text = (here / "patch" / name).read_text("utf-8", "replace")
            scanned += 1
            found += check(name, added_lines(text), patterns, allow)
    elif sys.argv[1:] == ["history"]:
        messages = git("log", "--all", "--format=%an %ae %cn %ce %B").decode("utf-8", "replace")
        found += check("messages", enumerate(messages.split("\n"), 1), patterns, allow)
        for entry in git("rev-list", "--all", "--objects").decode().splitlines():
            sha, _, name = entry.partition(" ")
            if not name or name.endswith(".png") or git("cat-file", "-t", sha).strip() != b"blob":
                continue
            text = git("cat-file", "blob", sha).decode("utf-8", "replace")
            lines = added_lines(text) if name.endswith(".patch") else enumerate(text.split("\n"), 1)
            scanned += 1
            found += check(f"{sha[:7]} {name}", lines, patterns, allow)
    else:
        sys.exit(__doc__)
    print(f"Checked {scanned} files: {found or 'no'} private matches.")
    sys.exit(1 if found else 0)


main()
