"""Paths and ~/.local/bin links shared by hub-setup and session-start."""
import json
import os

HOME = os.path.expanduser("~")
ROOT = os.path.dirname(os.path.dirname(os.path.realpath(__file__)))  # this install
DATA = os.path.join(HOME, ".claude-hub")
MANIFEST = os.path.join(DATA, ".claudecode-hub.json")  # what setup did
LINKS = os.path.join(HOME, ".local", "bin")


def is_set_up():
    """The manifest outlives an uninstall that keeps data, with active off."""
    try:
        with open(MANIFEST) as f:
            return bool(json.load(f).get("active"))
    except (OSError, ValueError):
        return False


def commands():
    return sorted(n for n in os.listdir(os.path.join(ROOT, "bin")) if n.startswith("hub-"))


def ours(link):
    """True for a symlink into some version of this plugin."""
    if not os.path.islink(link):
        return False
    target = os.readlink(link)
    return os.path.basename(os.path.dirname(target)) == "bin" and "claudecode-hub" in target.split(os.sep)


def foreign():
    """Command names taken by something that is not this plugin."""
    paths = (os.path.join(LINKS, n) for n in commands())
    return [p for p in paths if os.path.lexists(p) and not ours(p)]


def version(root):
    try:
        with open(os.path.join(root, ".claude-plugin", "plugin.json")) as f:
            return tuple(int(x) for x in json.load(f)["version"].split("."))
    except (OSError, ValueError, KeyError):
        return ()


def newer_is_linked():
    """A session started before an update must not move the links back."""
    link = os.path.join(LINKS, "hub-state")
    if not ours(link) or not os.path.exists(link):
        return False
    return version(os.path.dirname(os.path.dirname(os.path.realpath(link)))) > version(ROOT)


def repoint():
    """Point every command at this install. Returns the links changed."""
    os.makedirs(LINKS, exist_ok=True)
    changed = []
    for name in commands():
        link, target = os.path.join(LINKS, name), os.path.join(ROOT, "bin", name)
        if os.path.lexists(link):
            if not ours(link) or os.readlink(link) == target:
                continue
        tmp = "%s.%d.tmp" % (link, os.getpid())
        os.symlink(target, tmp)
        os.replace(tmp, link)  # atomic: a running pane never sees it missing
        changed.append(link)
    return changed
