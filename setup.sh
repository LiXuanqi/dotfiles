#!/bin/sh
set -eu
src="$HOME/dev/dotfiles/mise"
dest="${XDG_CONFIG_HOME:-$HOME/.config}/mise"
mkdir -p "$dest"

# Check every destination before making changes. Leave local preferences alone.
set -- "$src/config.toml" "$src"/config.*.toml "$src/miserc.toml"
for file do
    case "$file" in *.local.toml) continue ;; esac
    target="$dest/${file##*/}"
    if [ -L "$target" ] && [ "$(readlink "$target")" = "$file" ]; then continue; fi
    if [ -e "$target" ] || [ -L "$target" ]; then
        echo "Review and move existing $target before retrying." >&2
        exit 1
    fi
    test -f "$file"
done
for file do
    case "$file" in *.local.toml) continue ;; esac
    target="$dest/${file##*/}"
    if [ ! -L "$target" ]; then ln -s "$file" "$target"; fi
done

# Retire only the symlink created by the earlier setup script.
legacy="$dest/conf.d/dotfiles.toml"
if [ -L "$legacy" ]; then
    case "$(readlink "$legacy")" in
        "$src/macos.toml"|"$src/linux.toml") unlink "$legacy" ;;
    esac
fi
