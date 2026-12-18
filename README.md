# @pablobfonseca's dotfiles

> If I had eight hours to chop down a tree, I'd spend six sharpening my axe --
> Abraham Lincoln

## What's Inside

| Category           | Tool                           | Config                               |
| ------------------ | ------------------------------ | ------------------------------------ |
| **Shell**          | zsh + starship prompt          | `zsh/`, `starship/`                  |
| **Editor**         | Neovim (lazy.nvim)             | `nvim/`                              |
| **Terminal**       | Ghostty                        | `ghostty/`                           |
| **Multiplexer**    | tmux + tpm                     | `tmux/`, `tmuxinator/`               |
| **Git**            | git + lazygit + delta          | `git/`, `lazygit/`                   |
| **AI**             | Claude Code, Codex, Gemini CLI | `claude/`, `codex/`, `gemini/`       |
| **macOS**          | Hammerspoon, Karabiner         | `hammerspoon/`, `karabiner/`         |
| **File Manager**   | yazi                           | `yazi/`                              |
| **Utilities**      | bat, btop, atuin, fzf          | `bat/`, `btop/`, `atuin/`            |
| **Packages**       | Homebrew Bundle                | `homebrew/Brewfile`                  |
| **Scripts**        | tmux helpers, Obsidian, utils  | `scripts/`                           |
| **Stream Deck**    | DevDeck                        | `devdeck/`                           |

## Theme

**Cyberpunk Storm** across the stack:

- Neovim, tmux, Ghostty, starship prompt, Claude Code powerline
- lazygit uses **Tokyo Night** as secondary theme
- Fonts: **IosevkaTerm Nerd Font** (terminals)

## Neovim

Plugin manager: [lazy.nvim](https://github.com/folke/lazy.nvim)

**Key plugins:** telescope.nvim, oil.nvim, mason.nvim, conform.nvim, nvim-cmp, gitsigns.nvim, vim-fugitive, nvim-dap (Go debugging), lualine.nvim, which-key.nvim, obsidian.nvim, kulala.nvim (REST client)

**LSP:** TypeScript, Go, Python, Lua, Swift via Mason

## tmux

Prefix: `C-a` | Vi mode | [Cyberpunk theme](https://github.com/pablobfonseca/cyberpunk-theme)

**Key bindings:**

- `C-g` lazygit | `C-f` file picker | `M-g` scratch terminal
- `C-M-h/l` window navigation
- tmux-sessionx for session picker, tmux-floax for floating windows

## Claude Code

6 agents (security-reviewer, database-reviewer, Explore, neovim-lua, python-pro, design-reviewer), 13 plugins (4 LSP servers, superpowers, frontend-design, dev-browser, ast-grep, reflexion), auto-format hooks for TypeScript.

`make check` runs the hook syntax check (`bash -n` on `claude/hooks/*.sh`), the guard suite and the `claude/` and `gemini/` settings JSON check; CI runs it on every push to `master` and every PR.

User-scope MCP servers live in `~/.claude.json` (runtime state, not versioned). On a new machine:

```bash
claude mcp add --scope user metabase --transport http https://metabase.tribemap.ai/api/metabase-mcp
claude mcp add --scope user chrome-devtools -- npx chrome-devtools-mcp@latest --isolated --headless
```

`--isolated` gives each session's server its own temporary Chrome profile, so two sessions never wait on one profile lock, and `--headless` keeps a design review from opening a window.

The status line runs `claude-cyberpunk-powerline` from `~/.local/bin` rather than through `npx`, so install it once per machine (and again if the status line goes blank):

```bash
npm install -g --prefix ~/.local @pablobfonseca/claude-cyberpunk-powerline
```

## Codex

Codex is an oracle here, not a job runner: `/ask-codex`, and `/fable-plan`'s `--council` and `--critics`, consult it read-only (`claude/docs/oracle-agents.md`). The setup is a global `AGENTS.md`, conservative CLI defaults in `config.toml`, and the general skills under `skills/` (codebase-design, diagnosing-bugs, domain-modeling, front-end-testing, functional, handoff, neovim-lua, typescript-strict), copies of their `claude/skills/` originals where one exists. `rules/default.rules` lets `gh` run without an approval prompt. `oracle.config.toml` is the profile the oracle runs pass as `-p oracle`: it pins `gpt-6.3-astra` at `high` reasoning effort for them, while `config.toml` keeps `medium` for everything else. Codex finds each skill and the rules file through a symlink in `~/.codex/` (`~/.codex/skills/<name>`, `~/.codex/rules/default.rules`), declared in `dotfiles.toml`. `dotfiles update` makes the missing ones once one Codex link exists, and it leaves a real file alone, so merge any local `~/.codex/rules/default.rules` into the dotfiles copy and delete it first. The queue command copies, the custom agents and the claudeos hook registrations went with the Codex executor (ClaudeOS q424). On a new machine, make the first link by hand:

```bash
mkdir -p ~/.codex/skills ~/.codex/rules
ln -sfn ~/.dotfiles/codex/AGENTS.md ~/.codex/AGENTS.md
dotfiles update
```

## Gemini CLI

`~/.gemini/settings.json` is a symlink into `gemini/` and carries only the auth choice. Gemini is an oracle like Codex (`/ask-gemini`, `--council`, `--critics`); its command copies, agents and claudeos hook registrations went with the Gemini executor (ClaudeOS q424).

## Shell

zsh with fzf (fd + bat previews), atuin for history sync, zoxide for navigation. Language tooling: Go, Node (nvm), Ruby (rvm), Python, Rust, Flutter.

## Install

Using the [dotfiles-installer](https://github.com/pablobfonseca/dotfiles-installer) CLI (Go):

```sh
# Install everything
dotfiles install

# Interactive mode — pick which tools to set up
dotfiles install -i

# Install a specific tool
dotfiles install nvim

# Check what's installed
dotfiles status

# Preview without executing
dotfiles install -n
```

The installer clones this repo to `~/.dotfiles`, creates symlinks to `~/.config/` and `~/`, and optionally runs `brew bundle` for dependencies.

**Managed tools:** Homebrew, Neovim, zsh, git, tmux, starship, Ghostty, Karabiner, Cyberpunk Theme

Every link is declared in `dotfiles.toml` at the repo root (the private repo has its own). `dotfiles install` sets up the managed tools above. Every other entry (claude, codex, gemini, atuin, bat, btop, yazi, devdeck, hammerspoon, lazygit) is refreshed by `dotfiles update` once one of its links exists, so on a new machine link one destination of each by hand first. `dotfiles status` lists every link and its state.
