# Dotfiles

**[Terminal cheat sheet](docs/terminal.md)** — shortcuts, history search, directory jumps, packages and Git aliases.

Personal macOS and Linux configuration managed with [chezmoi](https://www.chezmoi.io/).
**Configs are shared by default.** Check [platforms.yaml](.chezmoidata/platforms.yaml)
to see which files and directories belong to one operating system.

## Set up a new machine

1. Install Git and [chezmoi](https://www.chezmoi.io/install/). On a Mac with
   Homebrew, run `brew install git chezmoi`. On Linux, use your distribution's
   packages where available.
2. Clone the repository over HTTPS and preview the changes.

   ```sh
   chezmoi init https://github.com/LiXuanqi/dotfiles.git
   chezmoi diff
   ```

3. Review the diff, then apply the changes and check for anything outstanding.

   ```sh
   chezmoi apply
   chezmoi status
   ```

An empty diff means there's nothing to apply. On macOS, start a new login
shell after applying the dotfiles. If the Brewfile is present, run
`brew bundle --global --no-upgrade`, then `exec zsh -l` to activate the tools.

If GitHub SSH is already configured, you can use `chezmoi init --ssh LiXuanqi`
in step 2 instead. Run only one init command.

### Rex font on macOS

After installing the Brewfile, open Rex and run **Apply JetBrains Mono font**
from the command palette once per Mac. If Rex was already running during
setup, run `rex config reload` first. The [Rex action](dot_config/rex/init.lua)
sets JetBrainsMono Nerd Font Mono to Regular at 14 pt. Rex saves the choice
locally, so subsequent config reloads preserve any manual adjustments.

## Repository layout

Run `chezmoi cd` to open a shell in the source directory (normally
`~/.local/share/chezmoi`). Run `exit` to return.

```text
.
├── .chezmoidata/
│   └── platforms.yaml       # OS-specific paths, relative to $HOME
├── .chezmoiignore.tmpl      # Reads the platform list and skips repo docs
├── docs/terminal.md         # Everyday commands and shortcuts
├── dot_zprofile             # Login environment
├── dot_zshrc                # Interactive shell
├── private_dot_gitconfig    # Shared Git settings
├── dot_config/              # ~/.config/
│   ├── homebrew/            # macOS packages and fonts
│   ├── rex/                 # macOS terminal actions
│   ├── ghostty/             # Linux terminal settings
│   └── hypr/                # Linux desktop settings
│       ├── hyprland.conf
│       ├── waybar/
│       └── wofi/
├── .gitignore
└── README.md
```

Chezmoi encodes a leading dot as `dot_` in source names. For example,
`dot_config/ghostty/config.ghostty` becomes `~/.config/ghostty/config.ghostty`.

## Add a config

| What should use it? | Where to put it |
| --- | --- |
| Every machine | Add the file with `chezmoi add`. Leave it out of the platform list. |
| One operating system | Add the file and list its target file or directory under one OS in `platforms.yaml`. |
| Every machine, with small differences | Use a shared `.tmpl` file with conditions on `.chezmoi.os`. |

### Shared file

For example, to share an existing Git config, review it for personal details
and credentials first. This repository is public. Keep private overrides in
an untracked file such as `~/.gitconfig.local`.

```sh
chezmoi add ~/.gitconfig
chezmoi source-path ~/.gitconfig
```

Here the source is `private_dot_gitconfig` because of the file permissions. No YAML change is needed.

### Platform-specific file or directory

For example, once `~/.config/rex/init.lua` exists on a Mac, run:

```sh
chezmoi add ~/.config/rex/init.lua
```

Rex and Homebrew already have macOS entries reserved in
[platforms.yaml](.chezmoidata/platforms.yaml). For a new app, add a path
under the appropriate key using the same format:

```yaml
platforms:
  darwin:
    - .config/rex
    - .config/homebrew
  linux:
    - .config/ghostty
    - .config/hypr
```

- Use the destination path relative to your home directory, such as
  `.config/rex`. Omit `~/` and the source prefix `dot_`.
- A directory entry covers its contents. List a single file if its siblings
  should stay shared.
- Put each path under exactly one OS. Listing it under both would exclude it
  on both systems. Keep shared paths out of the list.
- The [ignore template](.chezmoiignore.tmpl) reads this list automatically.
  Check the result with `chezmoi managed` and `chezmoi ignored`.

### Shared file with OS-specific lines

For an existing Zsh config, run `chezmoi add --template ~/.zshrc`, then
`chezmoi edit ~/.zshrc`. In the resulting `dot_zshrc.tmpl`, keep common
settings outside the conditional blocks.

```gotemplate
alias ll='ls -la'

{{ if eq .chezmoi.os "darwin" }}
alias copy='pbcopy'
{{ end }}
```

Preview the rendered file with `chezmoi cat ~/.zshrc`.

## Everyday workflow

- Edit a managed source file with `chezmoi edit <target-path>`, then run
  `chezmoi diff` and `chezmoi apply`.
- Review repository changes with `chezmoi cd`, `git status --short` and
  `git diff`. Stage the intended files, review `git diff --cached`, then
  commit and push. Newly added files may already match your home directory
  and produce no output from `chezmoi diff`.
- On another machine, run `chezmoi update` to pull and apply changes. To
  preview first, run `git -C "$(chezmoi source-path)" pull --ff-only`,
  then `chezmoi diff` and `chezmoi apply`.
