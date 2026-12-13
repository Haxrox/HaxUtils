#! /bin/bash
readonly HAXRUN_GIT_REPO="https://github.com/Haxrox/HaxRun"

if [[ -n "${BASH_LIB_ROOT}" ]]; then
  readonly SCRIPT_DIR="${BASH_LIB_ROOT}/haxrun_lib"
else
  readonly SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
  readonly BASH_LIB_ROOT="${SCRIPT_DIR}/.."
fi

source "${BASH_LIB_ROOT}/logging/colours.sh"

# shellcheck disable=SC2034
UTIL_NAME="${B_BLUE}HaxRun${NO_COLOUR}"
source "${BASH_LIB_ROOT}/logging/logging.sh"

function main() {
  # Install HaxRun from github repo using cargo
  if ! command -v cargo &> /dev/null; then
    echo_err "Cargo is not installed. Please install Rust and Cargo first."
    exit 1
  fi

  echo_info "Installing HaxRun from ${HAXRUN_GIT_REPO}..."
  cargo install --git "${HAXRUN_GIT_REPO}"
}

main "$@"
