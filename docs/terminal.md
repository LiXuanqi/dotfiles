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
| Consult | Searches and switches buffers | **C-x b** buffers · **C-c l** lines · **C-c r** ripgrep · **SPC s i** symbols · **SPC s d** diagnostics |
| Embark | Shows actions for the current target | **C-c a** actions |
| Corfu | Completes text at point | **M-n** next · **M-p** previous · **RET** accept · **C-g** dismiss |
| which-key | Shows available keys after a prefix | |
| mise | Manages tools and dotfiles | `mise current` · `mise dot diff` · `mise dot apply` · `mise bootstrap` |
| rustup | Manages Rust toolchains | `rustup show active-toolchain` · `rustup component list --installed` |
| rustc | Compiles Rust | `rustc --version` |
| Cargo | Builds and tests Rust projects | `cargo check` · `cargo test` |
| rustfmt | Formats Rust code | `cargo fmt` |
| Clippy | Lints Rust code | `cargo clippy` |
| rust-analyzer | Provides Rust language intelligence | `rustup component add rust-analyzer` |
| Go | Builds and tests Go programs | `go test ./...` · `gofmt -d file.go` |
| gopls | Provides Go language intelligence | `gopls version` |
| Pyright | Type-checks Python | `pyright` |
| Ruff | Lints and formats Python | `ruff check` · `ruff format --check` |
| TypeScript | Type-checks JavaScript and TypeScript projects | `tsc --noEmit` |
| TypeScript Language Server | Connects Eglot to tsserver | `typescript-language-server --version` |
| Prettier | Formats JavaScript and TypeScript | `prettier --check .` |
| Pandoc | Converts Markdown to HTML | `pandoc -f gfm post.md -o post.html` |
| pngpaste | Saves clipboard images on macOS | `pngpaste image.png` |
| Aspell | Checks spelling | `aspell list < post.md` |
| Enchant | Supplies dictionaries for Jinx | `enchant-lsmod-2 -list-dicts` |
| pkgconf | Finds native libraries for builds | `pkg-config --libs enchant-2` |
| Delta | Highlights Git diffs | `git diff \| delta` |
| Homebrew | Mac packages | `mise bootstrap packages status` · `mise bootstrap packages apply` |
| OrbStack | Runs Docker on macOS | `orb start` · `orb status` · `orb stop` |
| Docker | Manages containers and images | `docker ps` list containers · `docker compose up` start services · `docker compose down` remove services |
| Karabiner-Elements | Remaps built-in Caps Lock | Tap for **Esc** · hold for **Super** (**Ctrl+Option**) |
| Keydex | Searches the macOS shortcut catalog | **Super+K** open · type to filter · **↑/↓** navigate · **Tab** next group · **Shift+Tab** previous group · **Page Up/Down** scroll · **Cmd+↑/↓** first or last · **Esc** close |
| AeroSpace | Tiles macOS windows | Hold **Super** · **B** Chrome (3) · **A** ChatGPT (4) · **Enter** Rex (5) · arrows focus · **Shift+arrows** move · digits switch workspace · **Shift+digit** move and follow · **Cmd+Shift+digit** send only · **Tab** next · **Shift+Tab** previous · **Cmd+Tab** last visited · **T** float · **J** rotate split · **F** fullscreen · **W** close · **−** / **=** resize width (add **Shift** for height) |

## Emacs

In Normal mode, press **Space** and wait for which-key. In Insert mode,
type a space normally. **M-x** runs a command by name.

| Tool | Description | Common commands |
| --- | --- | --- |
| Evil | Edits and navigates with Vim motions | **SPC f f** open · **SPC f r** recent · **SPC b b** buffers · **SPC b k** close buffer |
| Evil Collection | Adds Vim navigation to Dired, Help, Info, Markdown and Magit | |
| Evil Surround | Wraps and changes delimiters | **ysiw"** quote a word · **ds"** remove quotes |
| Evil Commentary | Toggles comments | **gcc** line · **gc** selection |
| Evil Matchit | Jumps between paired constructs | **%** |
| Evil Visualstar | Searches for selected text | **\*** forward · **#** backward |
| Doom Themes | Starts with the dark Doom One theme | **SPC t t** preview · **RET** select · **C-g** cancel |
| Doom Modeline | Shows editing state, file details and the word count in Markdown and Org | |
| Fontaine | Changes font size in graphical Emacs | **SPC t f** regular or large |
| Mixed Pitch | Uses proportional prose and fixed-width code | |
| Minions | Shortens the mode line when Doom Modeline is unavailable | |
| Visual Fill Column | Centers wrapped prose at 84 columns | |
| Olivetti | Narrows the writing area to 70 columns | **SPC t z** toggle focus |
| Markdown | Edits posts and GitHub READMEs | **SPC w m** markup · **SPC w i** images · **SPC w p** preview via Pandoc |
| Org | Captures notes | **SPC n c n** Denote capture · **C-c C-c** finish · **C-c C-k** cancel |
| Org Modern | Styles Org headings and lists | |
| Org Appear | Reveals hidden emphasis while editing | |
| Org Download | Saves clipboard images beside the note | **SPC n i** insert image |
| Org Cliplink | Fetches the title of a copied URL | **SPC n u** insert link |
| Denote | Creates and links notes | **SPC n n** new · **SPC n f** open or create · **SPC n l** link · **SPC n b** backlinks |
| Consult Denote | Searches note contents | **SPC n s** |
| Flyspell or Jinx | Checks prose spelling | **SPC w s** correct · **SPC t s** toggle |
| Writegood | Highlights style issues | **SPC w g** toggle |
| Tempel | Inserts templates from the managed templates file | **SPC w t** prose · **SPC c t** code |
| Magit | Reviews changes | **SPC g g** status · **TAB** expand · **SPC g d** diff · **q** quit |
| Magit Delta | Adds syntax colors to Git diffs | **SPC g v** toggle in a diff · **g r** refresh |
| Diff HL | Marks changed lines | **SPC g h** show hunk |
| Git Time Machine | Browses file revisions | **SPC g t** start |
| Forge | Views remote issues and pull requests | **SPC g f** menu · **SPC g r** pull requests |
| Project | Navigates projects | **SPC p p** switch · **SPC p f** find file |
| Search | Finds text and symbols | **SPC s s** buffer · **SPC s p** project · **SPC s i** symbols |
| Tree-sitter | Parses and folds code | **SPC c z** fold · **SPC t l** line numbers |
| Eglot | Starts language tools on demand | **SPC c l** connect · **SPC c d** definition · **SPC c r** references · **SPC s d** diagnostics |
| Apheleia | Formats the current buffer on demand | **SPC c f** |
