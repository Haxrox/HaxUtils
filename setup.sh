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

function main() {
  echo_info "Starting setup script..."

  echo_info "Checking for required dependencies..."
  for dep in "${UBUNTU_DEPS[@]}"; do
    if ! command -v "${dep}" &> /dev/null; then
      echo_info "- ${B_YELLOW}${dep}${NO_COLOUR} ❌"
      sudo apt-get install -y "${dep}"
    fi
    echo_info "- ${B_GREEN}${dep}${NO_COLOUR} ✅"
  done
}

main "$@"
