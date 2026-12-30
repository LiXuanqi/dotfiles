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
pnpm 10, stable Rust, Go and editor tools. Mise reads project Rust versions from `rust-toolchain.toml`.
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

Use Emacs 31 for the built-in grammar recipes and terminal completion popups.
Customize saves machine-local settings in `~/.config/emacs/custom.el`.

1. After `mise dot apply`, start Emacs and check `C-h v user-init-file`.
2. Run `M-x package-refresh-contents`, wait for it to finish, then run
   `M-x package-install-selected-packages`. The [inventory](shared/emacs/lisp/init-core.el)
   prefers GNU and NonGNU ELPA, with MELPA for additional packages. Magit
   uses MELPA because Magit Delta requires a date-based version.
3. Run `M-x dot-install-grammars` with Git and a C/C++ compiler available.
   Restart Emacs. Startup does not install packages or grammars.

In Evil Normal mode, press **Space** and pause for the [command groups](docs/terminal.md#emacs).
Emacs starts with Doom One regardless of system appearance. Press
**SPC t t** to preview other themes for this session. Before installing
Doom Themes, Emacs uses the built-in dark theme Modus Vivendi.
Markdown and Org use soft wrapping and centered text. Denote creates Org
notes in `~/notes/` by default. Change `denote-directory` with
Customize to keep notes elsewhere. Notes, image attachments, packages and
compiled grammars stay outside this repository.

Eglot and Apheleia run on request. For Rust, run
`rustup component add rust-analyzer` for each toolchain you use. TypeScript
uses a project's own `tsserver` when available and mise's TypeScript 6
otherwise. Forge needs separate authentication for remote pull requests.
Keep credentials outside the checkout.

On Linux, install Pandoc, ripgrep, delta, Ruff and gopls as needed. Jinx uses
Enchant 2 development files, pkg-config and a dictionary. Aspell is the
fallback on Macs where Emacs Plus and Enchant bundle conflicting GIO
libraries. Org clipboard images use pngpaste on macOS and wl-paste or
xclip on Linux.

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

Hold **Caps Lock** on the built-in keyboard and press **B** for Chrome
(workspace **3**), **A** for ChatGPT (**4**) or **Enter** for Rex (**5**).
Each shortcut switches to the assigned workspace and opens or focuses the app.
New windows go to the same workspace and focus follows them. Workspaces **1**
and **2** stay unassigned. You can move windows elsewhere after they open.

**Caps Lock+K** opens the optional Keydex palette. Type an app, action, or key.
Try `flscrn` to find fullscreen. Use the arrow keys to browse, **Tab** and
**Shift+Tab** to switch groups, and **Escape** to dismiss the palette. To install the
local Rust project and refresh the catalog after changing shortcuts, run
these commands from the dotfiles checkout.

```sh
cargo install --locked --path ~/dev/keydex --root ~/.local
~/.local/bin/keydex build --aerospace macos/aerospace/aerospace.toml --output macos/keydex/catalog.json
mise dot apply ~/.config/keydex/catalog.json ~/.config/aerospace/aerospace.toml
```

The [shortcuts](docs/terminal.md) follow Omarchy where possible. Use
**Control+Option** as Super on any keyboard. **Super+Shift+digit** moves the
window and follows it (0 selects workspace 10). Since Super already uses
Control and Option, add **Command** to send without following, or use
**Super+Command+Tab** to return to the last workspace. Shift+arrows with
Super move windows using AeroSpace's tiling tree, which can change the split
instead of swapping two windows.

### Mac keyboard

After bootstrap, open Karabiner-Elements and follow its
[permission prompts](https://karabiner-elements.pqrs.org/docs/getting-started/installation/).
On the built-in keyboard, tap **Caps Lock** for Escape or hold it as Super.
External Caps Lock keys keep their normal behavior. Edit the
[managed profile](macos/karabiner/karabiner.json) in this repo and run
`mise dot apply`. Back up any existing Karabiner profile before first deployment.

If upgrading from the old Caps Lock mapping, move
`~/Library/LaunchAgents/dev.mise.caps-to-escape.plist` out of LaunchAgents
if present, then restart the Mac to clear the previous `hidutil` mapping.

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

## Tests

Run `python3 tests/run.py` from the checkout with Git, Zsh, mise and Python
3.11+ available. ShellCheck runs when installed. Each test deploys twice
in a temporary home and checks setup conflicts, platform selection, file
contents, permissions and quiet shell startup. Linux runs both server and
desktop profiles. The desktop-only test file exists only in the temporary home.

Add `--preview` to check package selection and run `mise bootstrap --dry-run`.
This needs network access and the platform's package manager. On macOS use
the Homebrew Ruby workaround above if needed. Tests never install the declared
packages or runtimes.

GitHub Actions runs the previews on macOS, Ubuntu and Arch Linux. To run
the Ubuntu job locally with Docker, use the following commands.

```sh
docker build -t dotfiles-test tests
docker run --rm -v "$PWD:/repo:ro" dotfiles-test --preview
```

For Arch, add `--build-arg BASE=archlinux:base` to the build. On Apple Silicon
also pass `--platform linux/amd64` to both Docker commands for Arch. During
that emulated build, pacman's downloader skips its x86 syscall filter because
it fails under emulation. Native builds keep the default filter.

## Daily workflow

- Edit the source in `~/dev/dotfiles`. Run `mise dot diff`, then `mise dot apply`.
- If you edited a live file, review the difference and copy it back first, for example
  `cp ~/.zshrc ~/dev/dotfiles/shared/zshrc`. Check for secrets before staging.
- The mise TOML files are linked directly. Changes affect the next mise invocation.
  Use `mise install` after changing tool versions.
- Review `git status` and `git diff --cached` before committing. On another machine,
  pull with `git pull --ff-only`, rerun `./setup.sh` to link new modules, review `mise dot diff` and run `mise bootstrap`.
