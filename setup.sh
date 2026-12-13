#! /bin/bash
# shellcheck disable=SC2154
readonly SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
readonly BASH_LIB_ROOT="${SCRIPT_DIR}/bash_lib/.bash_lib"

# shellcheck disable=SC2034
UTIL_NAME="setup"
# shellcheck source=bash_lib/.bash_lib/logging/logging.sh
source "${BASH_LIB_ROOT}/logging/logging.sh"

readonly UBUNTU_DEPS=(
  "fzf"
  "fd-find"
  "ripgrep"
)

function dep_installed() {
  local dep="$1"

  if apt list -q --installed "${dep}" 2>/dev/null | grep -q "installed"; then
    return 0
  else
    return 1
  fi
}

function main() {
  local deps_status=()
  echo_info "Starting setup script..."

  echo_info "Checking for required dependencies..."
  for dep in "${UBUNTU_DEPS[@]}"; do
    if ! dep_installed "${dep}"; then
      echo_info "Dependency '${dep}' not found. Installing..."
      sudo apt-get install -y "${dep}"
    fi

    if ! dep_installed "${dep}"; then
      echo_err "Failed to install dependency '${dep}'. Please install it manually."
      deps_status+=("${B_YELLOW}${dep}${NO_COLOUR} ❌")
    else
      echo_info "Dependency '${dep}' is installed."
      deps_status+=("${B_GREEN}${dep}${NO_COLOUR} ✅")
    fi
  done

  echo_info "Dependency check complete:"
  for dep_status in "${deps_status[@]}"; do
    echo_info "  ${dep_status}"
  done

  echo_info "Installing .bash_lib"
  eval "${BASH_LIB_ROOT}/../install.sh"
}

main "$@"
