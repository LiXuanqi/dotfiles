# AGENTS.md

This public repository manages personal macOS and Linux dotfiles with mise.
A fresh machine must start a usable shell even when no optional tools are installed.

## Cross-platform configuration

- Keep configurations minimal, portable and reproducible. Share them by default.
- Keep shared sources in shared/ and OS-specific sources in macos/ or linux/.
- Add explicit copy mappings in mise/config.toml, mise/config.macos.toml or mise/config.linux.toml.
  Preserve permissions and use native mise platform discovery via mise/miserc.toml.
- Keep Linux GUI entries gated by the desktop profile. Test macOS, Linux server
  and Linux desktop separately. Keep miserc.local.toml machine-local.
- Rerun ./setup.sh for new modules. Keep OS detection out of shell setup scripts.
- Keep the checkout at ~/dev/dotfiles and keep docs outside deployment.
- Use runtime checks for optional commands.
- Preserve behavior on other platforms. Avoid hardcoded usernames and
  machine-specific paths. Support Apple Silicon and Intel Macs.

## Shell startup

- Prefer native Zsh features. Keep environment setup in `shared/zprofile` and
  interactive settings in `shared/zshrc`.
- Keep startup fast and quiet. Never install packages during shell startup.
- Check that plugin files are readable before sourcing them. Guard optional
  executables before initialization.

```zsh
if (( $+commands[starship] )); then
    eval "$(starship init zsh)"
fi
```

## Packages

- Declare Mac formulae and casks in mise/config.macos.toml under
  `[bootstrap.packages]` using `brew:` and `brew-cask:`. Keep runtime versions in `[tools]`.
- Use native package declarations instead of a custom install task. Check
  `mise bootstrap packages status` and preview changes with `mise bootstrap --dry-run`.
- Preserve existing package ownership. Never automatically upgrade or prune packages.
- Keep the Mac inventory out of Linux profiles.

## Privacy and local changes

- Keep secrets, private keys, tokens and personal email outside this public repo.
  Store personal Git overrides in ~/.gitconfig.local. Permissions do not hide files on GitHub.
- Check git status and mise dot diff before applying. Edit source copies and preserve
  local changes. Avoid force flags. Review linked mise configs before executing them.

## Validation and delivery

- Review `mise dot diff` for unexpected changes. When changing platform rules,
  verify included and excluded paths for both macOS and Linux.
- For shell changes, run `zsh -n` on each modified Zsh file, rendering any
  templates first. Test startup with and without optional tools and check
  for unexpected output.
- Run `git diff --check` and review the staged diff before committing.
- Commit and push only when requested. Use descriptive English commit
  messages and keep unrelated changes out of the commit.
- When adding or removing a terminal tool or changing a shortcut, update
  `docs/terminal.md`. Keep one row per tool with a short description and
  common commands or shortcuts. Leave the last cell blank for automatic tools.
  Check shortcuts against the active config.
- Keep README.md current with setup steps, layout and significant design
  decisions. Keep this file focused on lasting maintenance conventions.
