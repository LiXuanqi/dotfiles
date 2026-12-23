# Dotfiles

[Terminal cheat sheet](docs/terminal.md) · [Emacs field guide](docs/emacs.md) · [mise dotfiles](https://mise.jdx.dev/dotfiles.html)

One Git checkout manages shared Zsh, Git, Atuin and Emacs settings plus macOS apps.
Mise copies individual files into place. Git holds the source history.

## New machine

### Omarchy

Omarchy includes Git and mise (`mise-bin`). Keep the bundled mise and start
in Bash. Install Zsh if needed, then continue with [setup and preview](#setup-and-preview).

```sh
omarchy pkg add zsh
```

Mise uses pacman for shared CLI tools and skips packages already installed.
For example, `fzf` keeps its existing installation and GitHub CLI uses the
Arch package name `github-cli`. The Linux configuration leaves Omarchy's
desktop and Bash settings in place.

### macOS and other Linux systems

Use Git and a recent mise with `mise dot` and `mise bootstrap` (tested with 2026.12.14).
On macOS, install Homebrew first and run `brew install git mise`. On other Linux
systems, install Git, [mise](https://mise.jdx.dev/installing-mise.html) and Zsh.

### Setup and preview

The mappings require this checkout path. Skip the clone if the checkout already exists.

```sh
git clone https://github.com/LiXuanqi/dotfiles.git ~/dev/dotfiles
cd ~/dev/dotfiles
```

Review `setup.sh` and the files in `mise/` first. The script links the shared
config, platform modules and `miserc.toml` into `~/.config/mise`. It preserves
local preferences and stops at conflicting files. Back up and merge any
conflicting settings before retrying.

```sh
./setup.sh
mise config ls
mise dot diff
mise bootstrap packages status
mise bootstrap --dry-run
```

If mise reports an untrusted config, review the named file, run `mise trust` for
that file and retry the interrupted command. Check the diff for existing files
you want to keep. On Omarchy, expect the shared and Linux configs alongside
Omarchy's system configs. The preview should show no Homebrew or desktop changes.

On macOS, mise needs Ruby 3 or newer to preview the AeroSpace tap. If the
preview reports a Ruby error, use Homebrew's bundled Ruby for that command:

```sh
PATH="$(brew --repository)/Library/Homebrew/vendor/portable-ruby/current/bin:$PATH" mise bootstrap --dry-run
```

### Apply and start Zsh

After reviewing the preview, run these commands from the checkout. On Omarchy,
pacman may prompt for your password when installing missing packages.

```sh
mise bootstrap
exec zsh -l
```

`exec zsh -l` starts Zsh in the current terminal only. To make Zsh your default
login shell on Omarchy, run `chsh -s /usr/bin/zsh`, then log out and back in.
Check `echo "$SHELL"` in a new terminal. It should print `/usr/bin/zsh`.

Keep your commit email in `~/.gitconfig.local` and sign into GitHub CLI separately.

Bootstrap installs missing CLI packages, deploys dotfiles, then installs Node 24,
pnpm 10 and stable Rust. Mise reads project Rust versions from `rust-toolchain.toml`.
Shared CLI packages use Homebrew on Apple Silicon and pacman on Omarchy.
Linux skips the Mac-specific packages. On an Intel Mac,
install the listed formulae with Homebrew directly. Native `brew:` skips Intel
Macs and `brew-cask:` cannot detect Intel Homebrew's /usr/local Caskroom.
Run bootstrap from this checkout to avoid loading another project's tasks.

### Platform selection and optional modules

[Native platform environments](https://mise.jdx.dev/configuration/environments.html)
are enabled by `auto_env = true` in [miserc.toml](mise/miserc.toml).
Mise loads the shared config plus the matching OS module. This setting also
enables platform discovery in project directories. Run `mise config ls` to
check which files are active.

Linux servers and desktops use only the shared settings. The Linux module
has no mappings yet. Existing desktop files stay in place.

For an optional [machine module](https://mise.jdx.dev/bootstrap/modules.html),
add `mise/config.<name>.toml`, rerun `./setup.sh`, then select its name in the
`env` list in `~/.config/mise/miserc.local.toml`. Keep machine choices outside Git.

### Shared Emacs configuration

See the [Emacs field guide](docs/emacs.md) for a five-minute practice session,
package shortcuts and troubleshooting.

Mise copies [the Emacs files](shared/emacs/) to `~/.config/emacs/` on both
platforms. Emacs prefers legacy paths such as `~/.emacs` and `~/.emacs.d/`.
Back up and move any existing configuration before switching. If the old
directory is empty, `rmdir ~/.emacs.d` is enough.

Use Emacs 30 or newer for built-in `use-package` and `which-key`. Emacs 31
also supports Corfu popups in the terminal. Customize saves machine-local
settings in `~/.config/emacs/custom.el`.

After `mise dot apply`, start Emacs and check `C-h v user-init-file`. Run
`M-x package-refresh-contents`, wait for it to finish, then run
`M-x package-install-selected-packages` and restart Emacs. This installs
the [selected packages](shared/emacs/lisp/init-core.el) from GNU and NonGNU
ELPA. Startup skips missing packages and never installs them.

Evil provides Vim editing. Pause after a prefix such as `C-c` for which-key.
Vertico, Orderless and Marginalia handle minibuffer completion. Consult adds
search and navigation, and Embark provides actions on results. In Insert
mode, Corfu shows suggestions after two characters. Cape adds file and word
completion when the major mode has no match.

### Emacs Plus on Apple Silicon

Install the stable build with Homebrew. Mise 2026.12.14 cannot evaluate
`version.sub` in the cask, so the declaration is gated behind the
`emacs-plus` profile and normal bootstrap skips it.

```sh
brew trust --cask d12frosted/emacs-plus/emacs-plus-app
brew install --cask d12frosted/emacs-plus/emacs-plus-app
```

After a mise update, test compatibility with
`mise -E emacs-plus bootstrap packages apply --dry-run` before removing the gate.

### OrbStack on macOS

After bootstrap, open OrbStack and complete its first-run setup for Docker.
Run `docker context show` to check the active context and `docker version`
to verify that the client can reach the engine.

### AeroSpace on macOS

Open AeroSpace after bootstrap and allow it under **System Settings → Privacy
& Security → Accessibility**. The [configuration](macos/aerospace/aerospace.toml)
enables launch at login and automatic reload after `mise dot apply`.
Run `aerospace config --config-path` to check the active file.

Hold **Control+Option** and use arrows to focus windows or digits to switch
workspaces (0 selects 10). Add **Shift** to move the window instead.
With **Control+Option**, use `[` and `]` to cycle backward and forward through
workspaces with wraparound. **Tab** returns to the last visited workspace.
Use **Control+Option** with **V** to float, **F** for fullscreen,
**/** to change tile orientation and **−** or **=** to resize.

### Mac keyboard

On the built-in keyboard, Caps Lock sends Escape. The macOS module installs
a one-shot LaunchAgent that runs `hidutil` at login. External keyboards are
untouched. Keep additional built-in key remaps in the same UserKeyMapping
list because hidutil replaces the entire list.

### Rex appearance on macOS

After `mise bootstrap`, run `rex config reload` if Rex was open. Run
[**Apply Rex appearance**](macos/rex/init.lua) once per Mac from the Rex command
palette. It switches Rex to dark mode, selects Merino Dark and sets the font
to JetBrainsMono Nerd Font Mono Regular at 14 pt.

## Choosing a mise feature

| Goal | Where to edit | Apply |
| --- | --- | --- |
| Install a shared CLI tool | [config.toml](mise/config.toml) under `[bootstrap.packages]` | `mise bootstrap packages apply` |
| Install a Mac utility, font or app | [config.macos.toml](mise/config.macos.toml) under `[bootstrap.packages]` | `mise bootstrap packages apply` |
| Set a default runtime version | [config.toml](mise/config.toml) under `[tools]` | `mise install` |
| Copy a config file | The relevant module under `[dotfiles]` | `mise dot apply` |
| Run a repeatable command | Add a named task under `[tasks]` | `mise run NAME` |

Use unprefixed names such as `fzf` for shared tools. When package names differ,
use a manager override such as `gh = { names = { pacman = "github-cli" } }`.

For example, to add a formula or cask, put a line like the following in the
existing macOS package table. These are examples, not extra dependencies.

```toml
"brew:btop" = "latest"
"brew-cask:raycast" = "latest"
```

Preview with `mise bootstrap packages apply --dry-run`, then apply and check
`mise bootstrap packages status`. Here `latest` accepts any installed version.
Installing something new can update its dependencies. Removing a declaration
leaves the installed software in place. Avoid automatic pruning.

### Upgrades

- Formulae: preview `mise bootstrap packages upgrade --manager brew --dry-run`.
  Remove the last flag to upgrade declared formulae. Homebrew can also manage them.
- Casks: check `managed_by` in `mise bootstrap packages status --json`.
  Use `brew upgrade --cask NAME` for Homebrew-owned casks and
  `mise bootstrap packages upgrade brew-cask:NAME` for mise-owned casks.
  Existing installations keep their owner. New casks default to mise ownership.
- Runtime versions: `mise upgrade node` updates within the configured major version.

The [package managers](https://mise.jdx.dev/bootstrap/packages/) are built into mise.
This repo keeps Homebrew for installing mise itself and managing existing software.
Use `mise bootstrap --dry-run` for the full preview, including dotfiles and tools.

## Where to add a file

| Scope | Source | Mapping |
| --- | --- | --- |
| Both systems | `shared/` | [mise/config.toml](mise/config.toml) |
| macOS | `macos/` | [mise/config.macos.toml](mise/config.macos.toml) |
| Linux | `linux/` | [mise/config.linux.toml](mise/config.linux.toml) |

Add an explicit entry under the existing `[dotfiles]` heading in the appropriate mapping.
For example, a shared Starship config would use:

```toml
"~/.config/starship.toml" = { source = "~/dev/dotfiles/shared/starship.toml", mode = "copy" }
```

Only listed targets are deployed. Leave machine-specific overrides and credentials outside Git.
Use `permissions = "0600"` for restricted files and `"0755"` for executable scripts.
Gate Linux GUI entries with `variants = [{ profile = "desktop" }]`.

## Daily workflow

- Edit the source in `~/dev/dotfiles`. Run `mise dot diff`, then `mise dot apply`.
- If you edited a live file, review the difference and copy it back first, for example
  `cp ~/.zshrc ~/dev/dotfiles/shared/zshrc`. Check for secrets before staging.
- The mise TOML files are linked directly. Changes affect the next mise invocation.
  Use `mise install` after changing tool versions.
- Review `git status` and `git diff --cached` before committing. On another machine,
  pull with `git pull --ff-only`, rerun `./setup.sh` to link new modules, review `mise dot diff` and run `mise bootstrap`.
