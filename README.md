Fully seamless OmniWM (or Aerospace) + Wezterm + Neovim config on MacOS.

![](screenshot.png)

## Requirements

- [Karabiner-Elements](https://karabiner-elements.pqrs.org/)
- [OmniWM](https://github.com/OmniNull/OmniWM), or [Aerospace ](https://github.com/nikitabobko/AeroSpace) (see [Using Aerospace](#using-aerospace))
- [WezTerm](https://wezterm.org/)
- [Neovim ](https://neovim.io/)
- [smart-splits.nvim](https://github.com/mrjones2014/smart-splits.nvim#install)
- bash
- [fzf ](https://github.com/junegunn/fzf)
- [bat ](https://github.com/sharkdp/bat) (optional)

## Features

### Seamless navigation between splits

One set of keybinds (`Ctrl+H/J/K/L`) changes focus between Neovim windows, Wezterm panes, OmniWM windows 

### Opacity toggle

Keybind to cycle:

- All windows transparent, unfocused windows more so
- Transparency only on unfocused windows
- No transparency

### Unfocused window / pane desaturation

Toggle:

- Desaturation of unfocused windows. Muted colors based on current theme

In addition, desaturation of unfocused panes can be toggled in wezterm.lua

### Theme picker for WezTerm, Neovim, bat

Fuzzy theme picker:

- Keybinds to filter dark/light themes
- Live preview in all windows
- Choosing a wezterm theme synchronizes to `bat` and `nvim`. 
  - Updates env var exports BAT_THEME and NVIM_THEME in ~/.zshrc.local, changes applied after sourcing
  - Only env vars already exported by `~/.zshrc.local` (configurable) are changed
  - Mappings present for catppuccin, tokyonight and gruvbox. Other themes fall back to catppuccin
- theme list is built dynamically (and filtered for duplicates) so it works with WezTerm nightly builds
- Shell scripts (no lua dependency) with atomic writes to prevent race condition
- Tab bar follows window styling

Based on [wezthemes](https://github.com/CheikhNaro/wezthemes)

### Misc

Smart split: create a vertical or horizontal split depending on the current pane's shape.

Smart split navigation: if in Neovim, pass commands through; otherwise navigate WezTerm panes. At the edge of the pane layout, falls through to OmniWM to focus the neighboring window.

Keybind to open `wezterm.lua`: in [ chezmoi ](https://www.chezmoi.io/) if present, `$EDITOR` otherwise

## Install

Copy `wezterm/*` to `~/.config/wezterm` 

### Optional:

add to .zshrc:

```bash
if [ -f ~/.zshrc.local ]; then
  source ~/.zshrc.local
fi

function _check_zshrc_local() {
  [ ! -f ~/.zshrc.local ] && return
  local mtime=$(stat -f %m ~/.zshrc.local)
  if [[ $mtime != $_zshrc_local_mtime ]]; then
    _zshrc_local_mtime=$mtime
    source ~/.zshrc.local
  fi
}
precmd_functions+=(_check_zshrc_local)
```

create or edit .zshrc.local:

```bash
export NVIM_THEME=catppuccin
export BAT_THEME="Catppuccin Mocha"
```

Configure Neovim to use `$NVIM_THEME` (example for LazyVim):

```lua
-- ~/.config/nvim/lua/plugins/colorscheme.lua
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = os.getenv("NVIM_THEME") or "tokyonight",
    },
  },
```

Install [smart-splits.nvim](https://github.com/mrjones2014/smart-splits.nvim#install)

- Example config in `/nvim`. Includes a workaround for leaving Neovim from the Snacks explorer, where smart-splits doesn't call `at_edge`

Turn on **Enable IPC** in OmniWM (Settings → Advanced), or set `ipcEnabled = true` in `~/.config/omniwm/settings.luau`. It is off by default and `omniwmctl` needs it.

Set up `CTRL+HJKL` in Karabiner Elements to change window focus if Wezterm is not the frontmost app, otherwise pass through.

- Key modification in `/karabiner`, with one profile for OmniWM and one for Aerospace

#### Using Aerospace

- Select the Aerospace profile in Karabiner
- Replace `omniwmctl command focus` with `aerospace focus` in `wezterm/wezterm.lua` and `nvim/lua/plugins/smart-splits.lua` (the arguments are separate strings)
- Disable Aerospace `Ctrl+HJKL` keybinds, Karabiner will handle window focus. Example config in `/aerospace`

## Keybinds

Leader key is `mod+L` (timeout 2 s). 
`mod` is `⌘+Shift` on macOS; `Ctrl+Shift` on Windows.

### Features


| Keys | Action |
|---|---|
| `<leader>T` | Open theme picker |
| `<leader>O` | Cycle opacity modes |
| `<leader>D` | Toggle unfocused-window desaturation |


In theme picker:


| Keys | Action |
|---|---|
| `Ctrl+T` | Cycle dark/light/all themes |
| `Ctrl+J/K` | Line down/up |


### Splits, Tabs & Windows


| Keys | Action |
|---|---|
| `mod+Enter` | Smart split |
| `mod+\|` | Split horizontal |
| `mod+-` | Split vertical |
| `<leader>R` | Rotate panes clockwise |
| `⌘+T` | New tab |
| `⌘+N` | New window |
| `⌘+W` | Close current pane/tab/window |


### Pane Selection & Zoom


| Keys | Action |
|---|---|
| `<leader>S` | Pane select overlay |
| `<leader>Z` | Toggle pane zoom |


### Navigation

These keys are forwarded by Wezterm to Neovim when the active pane is running nvim, otherwise they navigate WezTerm panes. At the edge of the pane layout, focus moves to the neighboring OmniWM window. If Wezterm is *not* the active app, Karabiner handles window focus changes with the same `Ctrl+H/J/K/L` keybinds.


| Keys | Action |
|---|---|
| `Ctrl+H/J/K/L` | Move focus left / down / up / right |
| `Ctrl+Arrow` | Resize pane in the arrow direction |


Also works for `Ctrl+J` and `Ctrl+K` in theme picker, fzf.

### Misc


| Keys | Action |
|---|---|
| `⌘+,` | Edit wezterm.lua (via chezmoi) |
| `Opt+←/→` | Jump word left / right |


