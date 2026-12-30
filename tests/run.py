#!/usr/bin/env python3
"""Run from any checkout. Only deploy into temporary homes."""
import argparse
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

try:
    import tomllib
except ImportError:  # Apple Command Line Tools Python
    from pip._vendor import tomli as tomllib

ROOT = Path(__file__).resolve().parents[1]
MAC = sys.platform == "darwin"
PLATFORM = "macos" if MAC else "linux"


def validate():
    for path in ROOT.rglob("*"):
        if ".git" in path.parts or path.name.endswith(".local.toml"):
            continue
        if path.suffix == ".toml":
            tomllib.loads(path.read_text())
        elif path.suffix == ".json":
            json.loads(path.read_text())

    def mappings(name):
        return tomllib.loads((ROOT / "mise" / name).read_text())["dotfiles"]

    shared = mappings("config.toml")
    for system in ("macos", "linux"):
        module = mappings(f"config.{system}.toml")
        overlap = shared.keys() & module.keys()
        assert not overlap, f"Duplicate targets: {overlap}"
        for target, entry in {**shared, **module}.items():
            source = Path(entry["source"]).relative_to("~/dev/dotfiles")
            assert source.parts[0] in ("shared", system), source
            assert (ROOT / source).is_file(), source
            assert entry["mode"] == "copy" and target.startswith("~/"), target

    subprocess.run(["sh", "-n", "setup.sh"], cwd=ROOT, check=True)
    for file in ("shared/zprofile", "shared/zshrc"):
        subprocess.run(["zsh", "-n", file], cwd=ROOT, check=True)
    if shutil.which("shellcheck"):
        subprocess.run(["shellcheck", "setup.sh"], cwd=ROOT, check=True)
    else:
        print("Skipping ShellCheck (not installed)")


def check_conflicts(home, repo, env):
    # A conflict at the last destination must prevent even the first link.
    custom = home / "custom/mise"
    custom.mkdir(parents=True)
    env = {**env, "XDG_CONFIG_HOME": str(custom.parent)}
    for name in ("miserc.toml", "config.toml"):
        conflict = custom / name
        if name == "miserc.toml":
            conflict.write_text("keep")
        else:
            conflict.symlink_to("missing")
        result = subprocess.run(["./setup.sh"], cwd=repo, capture_output=True, env=env)
        assert result.returncode and str(conflict) in result.stderr.decode(), name
        assert list(custom.iterdir()) == [conflict]
        if name == "miserc.toml":
            assert conflict.read_text() == "keep"
        else:
            assert os.readlink(conflict) == "missing"
        conflict.unlink()

    legacy = custom / "conf.d/dotfiles.toml"
    legacy.parent.mkdir()
    legacy.symlink_to("unrelated")
    subprocess.run(["./setup.sh"], cwd=repo, env=env, check=True)
    assert os.readlink(legacy) == "unrelated"
    assert (custom / "config.toml").is_symlink()


def test(home, desktop, preview):
    repo = home / "dev/dotfiles"
    repo.mkdir(parents=True)
    shutil.copy2(ROOT / "setup.sh", repo)
    for folder in ("mise", "shared", PLATFORM):
        if (ROOT / folder).exists():
            shutil.copytree(ROOT / folder, repo / folder,
                            ignore=shutil.ignore_patterns("*.local.toml"))

    env = dict(HOME=str(home), PATH=os.environ["PATH"], TERM="xterm", NO_COLOR="1")
    if desktop:
        env["MISE_ENV"] = "desktop"

    def run(*args):
        result = subprocess.run(args, cwd=repo, env=env,
                                stdout=subprocess.PIPE, text=True, check=True)
        return result.stdout

    check_conflicts(home, repo, env)
    config = home / ".config/mise"
    legacy = config / "conf.d/dotfiles.toml"
    legacy.parent.mkdir(parents=True)
    legacy.symlink_to(repo / f"mise/{PLATFORM}.toml")
    local = config / "miserc.local.toml"
    local.write_text("# keep\n")
    # Exercise profile selection even while the Linux module has no entries.
    if not MAC:
        with (repo / "mise/config.linux.toml").open("a") as file:
            file.write('\n"~/.probe" = { source = "~/dev/dotfiles/shared/zshrc", '
                       'mode = "copy", variants = [{ profile = "desktop" }] }\n')

    for attempt in range(2):
        run("./setup.sh")
        assert not legacy.is_symlink()
        assert local.read_text() == "# keep\n"
        for source in (repo / "mise").glob("*.toml"):
            assert os.readlink(config / source.name) == str(source)
        active = json.loads(run("mise", "config", "ls", "--json"))
        names = {Path(c["path"]).name for c in active}
        assert names == {"config.toml", f"config.{PLATFORM}.toml"}, active
        diff = run("mise", "dot", "diff")
        assert bool(diff) == (attempt == 0), diff
        run("mise", "-q", "dot", "apply")
        assert not run("mise", "dot", "diff")
        files = json.loads(run("mise", "dot", "status", "--json"))["files"]
        for entry in files:
            target = home / Path(entry["target"]).relative_to("~")
            assert entry["state"] == "applied" and not target.is_symlink(), entry
            assert target.read_bytes() == Path(entry["origin"]["source"]).read_bytes(), target

    for name in (".zshrc", ".zprofile", ".gitconfig", ".atuin/config.toml",
                 ".config/emacs/init.el", ".config/emacs/templates"):
        assert (home / name).is_file(), name
    for name in ("emacs/lisp/init-macos.el", "aerospace/aerospace.toml",
                 "karabiner/karabiner.json", "rex/init.lua"):
        assert (home / ".config" / name).exists() == MAC, name
    assert (home / ".probe").exists() == desktop
    assert (home / ".gitconfig").stat().st_mode & 0o777 == 0o600
    run("git", "config", "--global", "--list")

    check_shell(home, env)
    if preview:
        check_packages(run)


def check_shell(home, env):
    # Keep basic utilities available without exposing optional tools.
    basic = home / "bin"
    basic.mkdir()
    for tool in ("ls", "mv"):
        (basic / tool).symlink_to(shutil.which(tool))
    for flags, command, path in [
        ("-dlc", "true", env["PATH"]),
        ("-dic", '[[ -z $aliases[ls] ]] && ls / >/dev/null', str(basic)),
    ]:
        shell = subprocess.run([shutil.which("zsh"), flags, command], cwd=home,
                               env={**env, "PATH": path}, capture_output=True)
        assert shell.returncode == 0 and not shell.stdout and not shell.stderr, shell


def check_packages(run):
    managers = json.loads(run("mise", "bootstrap", "packages", "status", "--json"))
    packages = {p["package"] for m in managers.values() for p in m["packages"]}
    assert "starship" in packages, managers
    assert ("karabiner-elements" in packages) == MAC, managers
    if not MAC:
        assert not {"brew", "brew-cask"}.intersection(managers), managers
        if shutil.which("pacman"):
            assert "github-cli" in packages, managers
    run("mise", "bootstrap", "--dry-run")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--preview", action="store_true", help="include online package previews")
    options = parser.parse_args()
    if not __debug__:
        parser.error("Tests require Python assertions")
    validate()
    for profile in (["macos"] if MAC else ["server", "desktop"]):
        print(f"Testing {profile}", flush=True)
        with tempfile.TemporaryDirectory() as directory:
            test(Path(directory).resolve(), profile == "desktop", options.preview)
        print(f"Passed {profile}")
