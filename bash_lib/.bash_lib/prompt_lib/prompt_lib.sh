#!/bin/bash

source "${BASH_LIB_ROOT}/logging/colours.sh"

export VIRTUAL_ENV_DISABLE_PROMPT=1

PROMPT_PREPEND=""
PROMPT_APPEND=""

function _venv_prompt() {
  if [[ -n "${VIRTUAL_ENV:-}" ]]; then
    printf '[%s]' "$(basename "${VIRTUAL_ENV}")"
  fi
}

DEFAULT_PROMPT="\$(echo \"\${PROMPT_PREPEND}\")\[${B_GREEN}\][\@]\[${B_YELLOW}\]\$(_venv_prompt)\[${RED}\]\$(__git_ps1 [\"%s\"])\$(echo \"\${PROMPT_APPEND}\")\[${B_BLUE}\]\w/\[${NO_COLOUR}\]$ "

function setPrompt() {
  local ps1="$1"

  PS1="${ps1}"
}

function promptPrepend() {
  local prepend="$1"

  PROMPT_PREPEND+="${prepend}"
}

function promptAppend() {
  local append="$1"

  PROMPT_APPEND+="${append}"
}

function main() {
  setPrompt "${DEFAULT_PROMPT}"
}

main "$@"
