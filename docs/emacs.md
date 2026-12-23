# Emacs field guide

Start with [a five-minute practice session](#five-minute-practice-session) if
you already have the packages. For a quick reminder, jump to
[search and actions](#search-and-actions), [Vim editing](#vim-editing-with-evil)
or [completion while typing](#completion-while-typing).

## First launch

Use Emacs 30 or newer with the [shared configuration](../shared/emacs/).
Emacs 31 supports Corfu popups in the terminal. From the checkout, open
this guide with `emacs docs/emacs.md` or `emacs -nw docs/emacs.md` in a terminal.

**Reading shortcuts** — `C-` means Ctrl and `M-` means Meta (usually Alt).
For `C-x b`, press Ctrl+x, release both, then press b. For `C-x C-f`, hold
Ctrl while pressing x and then f. `RET` means Enter and `DEL` means Backspace.
`M-x` opens the command prompt. Type the command name and press Enter.
Use `C-g` to cancel a prompt.

1. Press `C-h v`, type `user-init-file` and press Enter. Check that the path
   ends in `.config/emacs/init.el`. If it points elsewhere, see the
   [setup notes](../README.md#shared-emacs-configuration) before continuing.
2. Run `M-x package-refresh-contents` and wait for it to finish.
3. Run `M-x package-install-selected-packages`. Review and confirm the packages.
4. Quit with `C-x C-c`, reopen Emacs and press `C-h k C-c l`. The help buffer
   should describe `consult-line`. Press `q` to leave help.

The [package list](../shared/emacs/lisp/init-core.el) selects nine packages.
Emacs skips missing packages at startup. Until you install Evil, you can type
directly into a file and use the standard Emacs shortcuts below.

## Five-minute practice session

Open `README.md` from the repository root. A **buffer** holds the text you're
editing. A **window** is a view of a buffer. The **minibuffer** is the prompt
at the bottom where Emacs asks for a file, command or search string.

1. **Find a line.** Press `C-c l` (lowercase L), type `bootstrap dry`, then
   use the arrow keys to preview matches. Press Enter to jump to one.
2. **Search the repository.** Press `C-c r`, type `consult-ripgrep` and press
   Enter on a match in `shared/emacs/lisp/init-minibuffer.el`. You'll see
   where this very shortcut is defined. This search requires `rg` (ripgrep).
3. **View both files.** Press `C-x 3` to split side by side. Press `C-x o`
   to change windows, then `C-x b`, type `README` and press Enter. Press
   `C-x 1` to keep only the current view. Both buffers remain open.
4. **Try editing safely.** Use `C-x b` to select `*scratch*`. Press `Esc`,
   then `i`, and type a line. Press `Esc` and try `dd` to delete it and `u`
   to undo. Scratch text can be discarded when you quit.

## Everyday Emacs keys

| Keys | Action |
| --- | --- |
| `C-x C-f` | Open a file or enter a new filename |
| `C-x C-s` | Save the current file |
| `C-x b` | Switch buffers or reopen a recent file |
| `C-x k` | Kill a buffer. Press Enter to accept the current one |
| `C-x 2` / `C-x 3` | Split top and bottom / side by side |
| `C-x o` | Move to the next window |
| `C-x 0` / `C-x 1` | Close this view / keep only this view |
| `C-x C-c` | Quit Emacs, with prompts for unsaved changes |

## Vim editing with Evil

Use these in a text or code buffer in **Normal** state. Press `Esc` after
typing to return to Normal. In a completion popup or prompt, use `C-g` first.

| Keys | Action |
| --- | --- |
| `i` / `a` / `o` | Insert before the cursor / after it / on a new line below |
| `h j k l` | Move left, down, up, right |
| `w` / `b` | Move to the next / previous word |
| `0` / `$` | Go to the start / end of the line |
| `gg` / `G` | Go to the first / last line |
| `v` / `V` | Select characters / whole lines, then move to extend |
| `y` / `d` | Copy / delete the selection in Visual state |
| `yy` / `dd` / `p` | Copy a line / delete a line / paste after the cursor |
| `ciw` | Replace the current word and enter Insert state |
| `u` / `C-r` | Undo / redo in Normal state |
| `/text RET`, then `n` / `N` | Search for text, then go to the next / previous match |
| `:w RET` | Save |

## Search and actions

These four shortcuts come from [init-minibuffer.el](../shared/emacs/lisp/init-minibuffer.el).
They work in both Normal and Insert states.

| Keys | Command | When to use it |
| --- | --- | --- |
| `C-x b` | `consult-buffer` | You remember part of a buffer or recent filename |
| `C-c l` | `consult-line` | You remember text in the current buffer |
| `C-c r` | `consult-ripgrep` | You need to search file contents across a project |
| `C-c a` | `embark-act` | You want actions for the current candidate or thing under the cursor |

**Consult** starts the search. **Vertico** presents choices vertically.
Use ↑ / ↓ to move and Enter to accept. **Marginalia** adds details beside
candidates, such as command descriptions in `M-x`.

**Orderless** matches space-separated fragments in any order. Try
`M-x` and type `line consult` to find `consult-line`. File paths use
partial completion instead. In `C-x C-f`, Enter opens a file or enters a
directory. Backspace after a trailing slash moves up one directory. Elsewhere
it deletes a character. Alt+Backspace removes a word or directory component.

**Embark** lets you act before opening a result. Try `C-x C-f`, highlight
a file, press `C-c a` and then `C-h` to see available actions. Use `C-g` to
back out. **Embark Consult** connects Consult searches to Embark. To keep a
list of matches, run `C-c l`, narrow the results, then press `C-c a E`
(uppercase E) to export them to an Occur buffer. Press Enter on a match to visit it.

## Completion while typing

[Corfu and Cape](../shared/emacs/lisp/init-completion.el) work inside the
editing buffer. In an Emacs Lisp file, enter Insert state and type
`(mess`. Pause for suggestions such as `message`. Automatic completion
starts after two characters when a completion source has matches.

| Keys | Action |
| --- | --- |
| `C-M-i` | Request completion manually, also available as `M-x completion-at-point` |
| `M-n` / `M-p` | Select the next / previous Corfu candidate |
| `RET` | Insert the selected candidate |
| `C-g` | Dismiss the popup |

Corfu starts with the typed text selected. Press `M-n` before Enter to
choose the first suggestion. Completion history and documentation popups
are enabled. **Cape** supplies file paths and words from buffers as fallback
sources. Try typing `~/` in a plain text buffer.

## Discover shortcuts and troubleshoot

- **which-key** shows possible next keys when you press a prefix such as
  `C-c` and pause. Use `C-h k` followed by a shortcut to inspect its current binding.
- `C-h m` shows active modes. `C-h f` describes a command and `C-h v` describes
  a variable. If Vim keys type letters, check `C-h v evil-mode`.
- **Savehist** remembers prompt history across sessions. **Recentf** tracks
  recently opened files for `C-x b`. Both are built in and enabled automatically.
- If startup fails, launch `emacs -Q` for a clean session. This bypasses the
  shared configuration, so its custom shortcuts will be absent.
