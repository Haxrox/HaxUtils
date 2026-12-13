# HaxUtils

A modular collection of Bash utility libraries, interactive shell enhancements, prompt customizations, and dotfile setup scripts for Linux and macOS.

## Features

- **Idempotent Dotfile Setup:** Symlinks the library into `~/.bash_lib` and safely registers it in `~/.bashrc` without duplicating entries across re-runs.
- **Structured Bash Logging:** Fixed-width, color-coded status logging (`Info`, `Warn`, `Success`, `Error`) with multi-line support and per-utility context tags.
- **Fuzzy Finding & Live Grep:** `fzf` integration powered by `fd`, `bat`, and `ripgrep` (`rg`), including an interactive `fif` (Find in Files) function bound to `Ctrl+Y`.
- **Python Virtual Environment Helpers:** Quick wrappers to create, activate, and install packages into `.venv` environments.
- **Custom Git & Venv Prompt:** Displays timestamps, Git branch status, current directory, and a yellow `[<venv>]` indicator in `PS1`.
- **HaxRun Tooling:** Includes installer and shell integration helpers for `haxrun`.

## Prerequisites

- **Bash 4.0+** (required for associative arrays in `logging.sh`; on macOS, install modern Bash via `brew install bash`)
- **Optional CLI tools** (automatically detected with graceful fallbacks where applicable):
  - [`fzf`](https://github.com/junegunn/fzf) (`0.48+` recommended) — interactive fuzzy completion and key bindings
  - [`fd`](https://github.com/sharkdp/fd) — fast file and directory traversal for `fzf`
  - [`bat`](https://github.com/sharkdp/bat) — syntax-highlighted file previews
  - [`ripgrep`](https://github.com/BurntSushi/ripgrep) (`rg`) — live content search in `fif`
  - `git-prompt.sh` (`__git_ps1`) — Git branch rendering in `prompt_lib.sh`

## Installation

1. Clone the repository:
   ```bash
   git clone [https://github.com/Haxrox/HaxUtils.git](https://github.com/Haxrox/HaxUtils.git)
   cd HaxUtils
   ```

2. Run the setup script:
   ```bash
   ./setup.sh
   ```
   This runs `bash_lib/install.sh`, which:
   - Symlinks `bash_lib/.bash_lib` to `~/.bash_lib`
   - Appends `source "$HOME/.bash_lib/bash_personal"` to `~/.bashrc` (if not already present)

3. Reload your shell configuration:
   ```bash
   source ~/.bashrc
   ```

## Repository Structure

```text
HaxUtils/
├── setup.sh                                     # Top-level installation entrypoint
├── LICENSE                                      # MIT License
├── README.md
└── bash_lib/
    ├── install.sh                               # Links .bash_lib to ~/.bash_lib and updates ~/.bashrc
    └── .bash_lib/
        ├── bash_aliases                         # Personal shell aliases
        ├── bash_personal                        # Main entrypoint sourced by ~/.bashrc
        ├── fzf_lib/
        │   └── fzf_lib.sh                       # fzf key bindings, fd/bat defaults, and fif live grep
        ├── haxrun_lib/
        │   ├── haxrun_install.sh                # HaxRun binary installer script
        │   └── haxrun_lib.sh                    # Shell integration for HaxRun
        ├── logging/
        │   ├── colours.sh                       # ANSI escape color constants
        │   └── logging.sh                       # Structured, multi-line logging helpers
        ├── prompt_lib/
        │   └── prompt_lib.sh                    # Custom PS1 prompt with Git & Python venv status
        └── python_lib/
            └── python_lib.sh                    # Python virtual environment and pip helpers
```

## Modules & Usage

All modules live under `~/.bash_lib` (referenced via `${BASH_LIB_ROOT}`) and use include guards so they can be safely sourced multiple times in the same shell.

### 1. Logging (`logging/logging.sh` & `logging/colours.sh`)

Provides aligned, colorized status output with per-utility labels controlled by `UTIL_NAME`.

```bash
UTIL_NAME="my-script"
source "${BASH_LIB_ROOT}/logging/logging.sh"

echo_info "Starting task..."
echo_warn "Optional dependency missing; using fallback"
echo_success "Task completed"
echo_err "Fatal error occurred"   # Writes to stderr
```

- **Multi-line & multi-argument support:** Passing multiple arguments or newline-delimited strings prints each line with its own `[HaxUtils] <Level> | <UTIL_NAME>:` prefix.
- **Colors (`colours.sh`):** Exports bold and standard ANSI color variables (`B_BLUE`, `B_GREEN`, `B_YELLOW`, `B_RED`, `B_CYAN`, `NO_COLOUR`, etc.).

### 2. Fuzzy Finder & Live Search (`fzf_lib/fzf_lib.sh`)

Configures `fzf` key bindings (`Ctrl+R` command history, `Ctrl+T` file picker with `bat`/`head` preview, `Alt+C` directory jump) and defines `fif`:

| Command / Shortcut | Description |
| :--- | :--- |
| `fif [query]` | Interactively search text across files with `ripgrep` + `fzf` and open the match at line number in `${EDITOR:-vim}`. \vert{} \vert{} `Ctrl+Y` \vert{} Inserts `fif ` onto the current interactive prompt line. \vert{}  ### 3. Python Helpers (`python_lib/python_lib.sh`)  Convenience functions for managing local virtual environments:  \vert{} Function \vert{} Description \vert{} \vert{} :--- \vert{} :--- \vert{} \vert{} `py_venv [venv_dir] [python_bin]` \vert{} Creates the virtual environment (defaults to `.venv` using `python3`) if missing, then activates it. \vert{} \vert{} `py_activate [venv_dir]` \vert{} Sources `<venv_dir>/bin/activate` (defaults to `.venv`). \vert{} \vert{} `py_install <package> [python_bin]` \vert{} Installs `<package>` via `pip`. \vert{}  ### 4. Prompt Customization (`prompt_lib/prompt_lib.sh`)  Configures `PS1` to show the current time, active Python virtual environment (`[<venv>]` in yellow, disabling Python's default `(.venv)` prefix via `VIRTUAL_ENV_DISABLE_PROMPT=1`), Git branch (`__git_ps1`), and current working directory:  - `setPrompt <ps1>` — Sets `PS1` directly. - `promptPrepend <str>` — Prepends text/segments to the prompt. - `promptAppend <str>` — Appends text/segments to the prompt.  ### 5. HaxRun Integration (`haxrun_lib/`)  - `haxrun_install.sh` — Installs the `haxrun` CLI binary. - `haxrun_lib.sh` — Provides shell helpers/environment setup for `haxrun`.  ### 6. Personal Entrypoint & Aliases (`bash_personal` & `bash_aliases`)  - `bash_personal` is sourced automatically by `~/.bashrc` to initialize `${BASH_LIB_ROOT}` and load your libraries and aliases.
- `bash_aliases` holds custom shell aliases.

## License

This project is licensed under the [MIT License](LICENSE).
