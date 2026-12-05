#!/bin/bash

# --- fzf Bash integration ---
if command -v fzf >/dev/null 2>&1; then
  # Use fzf 0.48+'s built-in Bash setup if available, else fall back to standard paths
  if fzf --bash >/dev/null 2>&1; then
    eval "$(fzf --bash)"
  else
    for f in \
      /usr/share/doc/fzf/examples/key-bindings.bash \
      /usr/share/fzf/key-bindings.bash \
      "$(brew --prefix 2>/dev/null)/opt/fzf/shell/key-bindings.bash"; do
      [[ -r "$f" ]] && source "$f" && break
    done
  fi
fi

if command -v fd >/dev/null 2>&1; then
  export FZF_DEFAULT_COMMAND='fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND='fd --type d --strip-cwd-prefix --hidden --follow --exclude .git'
fi

# Optional preview window for Ctrl+T (uses bat if installed, else head)
if command -v bat >/dev/null 2>&1; then
  export FZF_CTRL_T_OPTS="--preview 'bat --style=numbers --color=always --line-range :200 {}'"
else
  export FZF_CTRL_T_OPTS="--preview 'head -n 200 {}'"
fi

# Search text inside files interactively with ripgrep + fzf
fif() {
  local query="${1:-}"
  local rg_prefix="rg --column --line-number --no-heading --color=always --smart-case --hidden --glob '!.git/*'"
  local selection file line

  selection=$(
    FZF_DEFAULT_COMMAND="$rg_prefix $(printf '%q' "$query")" \
    fzf --ansi \
        --disabled \
        --query "$query" \
        --bind "change:reload:sleep 0.05; $rg_prefix {q} || true" \
        --delimiter : \
        --preview '
          file={1}; line={2};
          if command -v bat >/dev/null 2>&1; then
            bat --style=numbers --color=always --highlight-line "$line" "$file"
          else
            nl -ba "$file" | sed -n "$((line>20 ? line-20 : 1)),$((line+20))p"
          fi
        ' \
        --preview-window 'right:60%:wrap'
  ) || return 0

  file=$(printf '%s' "$selection" | cut -d: -f1)
  line=$(printf '%s' "$selection" | cut -d: -f2)

  if [[ -n "$file" ]]; then
    "${EDITOR:-vim}" "+${line:-1}" "$file"
  fi
}

# Bind Ctrl+Y to start 'fif ' on the current line
if [[ $- == *i* ]]; then
  bind -x '"\C-y":"READLINE_LINE=\"fif ${READLINE_LINE}\"; READLINE_POINT=${#READLINE_LINE}"'
fi
