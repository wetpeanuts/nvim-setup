# My Dev Setup

Various configs I personally use in my dev environments.

## Nvim

### Enabled plugins

| Plugin                          | Description                                    |
|---------------------------------|------------------------------------------------|
| `goolord/alpha-nvim`            | Welcome dashboard                              |
| `catppuccin/nvim`               | Color scheme (Disabled)                        |
| `nvim-lualine/lualine.nvim`     | Status bar                                     |
| `nvim-neo-tree/neo-tree.nvim`   | Directory tree side bar, opened files side bar |
| `hrsh7th/nvim-cmp`              | Autocomplete                                   |
| `folke/persistence.nvim`        | Sessions persistence                           |
| `nvim-lua/plenary.nvim`         | Async utils (required by other plugins)        |
| `nvim-telescope/telescope.nvim` | Explorer utils (grep, find file)               |
| `folke/tokyonight.nvim`         | Color scheme (Enabled)                         |
| `nvim-treesitter/nvim-treesitter` | Syntax tree parser                           |
| `nickjvandyke/opencode.nvim`     | OpenCode AI assistant integration            |
| `tpope/vim-fugitive`             | Git integration, diff view (`<leader>gd` toggles) |
| `FabijanZulj/blame.nvim`         | Git blame side pane (`<leader>bl` toggles)        |

### LSP support

1. cpp
2. cmake
3. lua
4. rust
5. c3

**Notes:**

C3 LSP is built from source: https://github.com/ManuLinares/c3_ls.git. Built binary should be placed under $PATH and aliased as `c3_ls`.

### Env variables

Some configs can be set through overriding default env variable values.
Nvim will try to load env variables for the session from `<CWD>/.nvim/.env`

| Env variable               | Default Value | Description                                                      |
|----------------------------|---------------|------------------------------------------------------------------|
| `NVIM_CLANGD_BUILD_DIR`    | `build`       | A directory where clangd will search for `compile_commands.json` |
| `NVIM_CLANGD_CPP_STANDARD` | `-std=c++23`  | Cpp standard for clangd                                          |
| `NVIM_USE_TABS`            | `0`           | Use actual tabs instead of spaces when set to `1`                |

### Use guide

```bash
$ git clone <repo>
$ cd ~/.config
$ ln -s <repo_root>/nvim nvim  # Create a sym link to config
```

## Opencode

### General config

General example `opencode.json` config with default permissions.

### Themes

Custom definition for `tokyonight-moon` color scheme.
`tui.json` config with `tokyonight-moon` as default color scheme.

### Use guide

Copy necessary configs into `~/.config/opencode`.
Note that some configs might require manual update based on environment (e.g. providers).

## tmux

### Use guide
```bash
$ cd ~ && ln -s <repo_root>/tmux/tmux.conf .tmux.conf
```

There is also a convenience script `tmux/dev_session.sh` to init default tmux session
or attach to existing one. The script creates a session named after CWD with a single shell pane.

Another `tmux/dev_session_2` creates (or attaches) a session names after CWD with 3 default panes:

- nvim
- opencode
- shell

## Project templates

`initproj` creates a new project directory in the current directory from a template in `project_templates`.

### Use guide

Run the installer from the repo root:

```bash
$ cd <repo_root>
$ ./project_templates/install.sh
```

It writes `~/.config/initproj/project_templates_root` and links `initproj` into `~/.local/bin`, so make sure `~/.local/bin` is on `$PATH`.

Then run it from the directory where the new project should live:

```bash
$ initproj <project_template> <project_name>
```

Available templates:

| Template     | Description |
|--------------|-------------|
| `c_default`  | Default C project template. Enabled C11 standard for `clangd` + default build/run scripts and `just` recipes |

