# dotfiles

Managed with [chezmoi](https://www.chezmoi.io/).

## Setup on a New Machine

```bash
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply LiXuanqi
```

If `chezmoi` is already installed:

```bash
chezmoi init --apply git@github.com:LiXuanqi/dotfiles.git
```

## Common Commands

Apply the current repo state:

```bash
chezmoi apply
```

Update from the remote repo and apply changes:

```bash
chezmoi update
```

See what would change before applying:

```bash
chezmoi diff
```

## Add a New Config

Track an existing file:

```bash
chezmoi add ~/.config/app/config.toml
```

Edit a managed file through chezmoi:

```bash
chezmoi edit ~/.config/app/config.toml
chezmoi apply
```
