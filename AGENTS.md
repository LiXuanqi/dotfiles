# AGENTS.md

This public repository manages personal macOS and Linux dotfiles with chezmoi.
A fresh machine must start a usable shell even when no optional tools are installed.

## Cross-platform configuration

- Keep configurations minimal, portable and reproducible. Share them by default.
- Declare OS-specific files and directories in `.chezmoidata/platforms.yaml`.
  Use home-relative target paths such as `.config/rex`. Assign each path to
  exactly one platform, either `darwin` or `linux`. Unlisted paths are shared.
- Keep the platform logic in `.chezmoiignore.tmpl` generic. Exclude repository
  documentation, including this file, from deployment.
- Use chezmoi templates when generated content must differ by platform.
  Check optional tools at shell startup so installing them later takes effect
  without another `chezmoi apply`.
- Preserve behavior on other platforms. Avoid hardcoded usernames and
  machine-specific paths. Support Apple Silicon and Intel Macs.

## Shell startup

- Prefer native Zsh features. Keep environment setup in `dot_zprofile` and
  interactive settings in `dot_zshrc`.
- Keep startup fast and quiet. Never install packages during shell startup.
- Check that plugin files are readable before sourcing them. Guard optional
  executables before initialization.

```zsh
if (( $+commands[starship] )); then
    eval "$(starship init zsh)"
fi
```

## Packages

- Manage macOS packages with Homebrew Bundle. Keep the curated Brewfile at
  `dot_config/homebrew/Brewfile`, grouped by category.
- Add only needed dependencies. Preserve comments and organization when
  editing the Brewfile. Avoid overwriting it with `brew bundle dump --force`.
- For setup, prefer `brew bundle --global --no-upgrade` to skip routine upgrades.

## Privacy and local changes

- Review new files before tracking them. Never commit credentials, tokens,
  private keys or other secrets. The `private_` prefix controls local file
  permissions only. Contents remain public on GitHub.
- Keep personal Git email in the untracked `~/.gitconfig.local`.
- Check `git status` and `chezmoi diff` before editing or applying changes.
  Preserve local edits. Prefer editing the chezmoi source files directly and
  follow chezmoi naming conventions.

## Validation and delivery

- Review `chezmoi diff` for unexpected changes. When changing platform rules,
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
