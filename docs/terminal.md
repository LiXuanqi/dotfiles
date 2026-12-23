# Terminal cheat sheet

| Tool | Description | Common commands |
| --- | --- | --- |
| Atuin | Searches command history | **Ctrl+R** |
| fzf | Finds files and directories | **Ctrl+T** insert path · **Esc** then **c** change directory |
| Zoxide | Jumps to familiar directories | `z <name>` jump · `zi` browse |
| zsh-autosuggestions | Suggests commands as you type | **→** accept |
| zsh-syntax-highlighting | Highlights shell syntax | |
| Starship | Shows directory and Git status in the prompt | |
| eza | Lists files and directories | `ls` list · `ll` details · `lt` tree |
| bat | Highlights file contents and previews files in fzf | `bat README.md` |
| fd | Finds files by name | `fd readme` |
| ripgrep | Searches file contents | `rg "TODO"` |
| jq | Reads and formats JSON | `jq . file.json` |
| Git | Tracks code changes | `git st` status · `git lg` history |
| gh | GitHub CLI | `gh repo view --web` open repo · `gh pr list` list PRs |
| Codex | Coding agent in the terminal | `codex` start · `codex resume` continue |
| [Emacs](emacs.md) | Edits files with Vim bindings | `emacs -nw FILE` in the terminal · `emacs -Q` without user settings · **i** insert · **Esc** normal |
| Consult | Searches and switches buffers | **C-x b** buffers · **C-c l** lines · **C-c r** ripgrep |
| Embark | Shows actions for the current target | **C-c a** actions |
| Corfu | Completes text at point | **M-n** next · **M-p** previous · **RET** accept · **C-g** dismiss |
| which-key | Shows available keys after a prefix | |
| mise | Manages tools and dotfiles | `mise current` · `mise dot diff` · `mise dot apply` · `mise bootstrap` |
| rustup | Manages Rust toolchains | `rustup show active-toolchain` · `rustup component list --installed` |
| rustc | Compiles Rust | `rustc --version` |
| Cargo | Builds and tests Rust projects | `cargo check` · `cargo test` |
| rustfmt | Formats Rust code | `cargo fmt` |
| Clippy | Lints Rust code | `cargo clippy` |
| Homebrew | Mac packages | `mise bootstrap packages status` · `mise bootstrap packages apply` |
| OrbStack | Runs Docker on macOS | `orb start` · `orb status` · `orb stop` |
| Docker | Manages containers and images | `docker ps` list containers · `docker compose up` start services · `docker compose down` remove services |
| AeroSpace | Tiles macOS windows | Hold **Ctrl+Option** · **Enter** opens or focuses Rex · **G** opens or focuses ChatGPT · arrows focus · digits switch workspace · add **Shift** to move · `[` previous · `]` next · **Tab** last visited |
