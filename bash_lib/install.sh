#!/bin/bash
# shellcheck disable=SC2155
readonly SCRIPT_DIR="$(realpath "$(dirname "${BASH_SOURCE[0]}")")"

readonly BASH_LIB_ROOT="${SCRIPT_DIR}/.bash_lib"
readonly TARGET_ROOT="${HOME}"
readonly BASH_LIB_SYMLINK="${TARGET_ROOT}/.bash_lib";
readonly BASHRC="${TARGET_ROOT}/.bashrc"

# shellcheck disable=SC2034
readonly UTIL_NAME="install"
# shellcheck source=/dev/null
source "${BASH_LIB_ROOT}/logging/logging.sh"

readonly BASH_PERSONAL="${BASH_LIB_SYMLINK}/bash_personal"
readonly SOURCE_BASH_PERSONAL="source \"${BASH_PERSONAL}\""

function parse_args() {
  local -n debug_ref="$1"
  shift

  while [[ $# -gt 0 ]]; do
    case $1 in
      -d|--debug)
        debug_ref=1
        shift
        ;;
      *)
        echo_error "Unknown option: $1"
        exit 1
        ;;
    esac
  done
}

function main() {
  local debug=0;
  parse_args debug "$@"

  if (( debug )); then
    echo_info "Debug mode enabled"
    echo_info " BASHRC: ${BASHRC}"
    echo_info " TARGET_ROOT: ${TARGET_ROOT}"
    echo_info " BASH_PERSONAL: ${BASH_PERSONAL}"
    echo_info " SOURCE_BASH_PERSONAL: ${SOURCE_BASH_PERSONAL}"
  fi

  # Check if line has been sourced yet
  if ! (cat "${BASHRC}" | grep -q "^${SOURCE_BASH_PERSONAL}"); then
    echo_info "Adding '${SOURCE_BASH_PERSONAL}' to ${BASHRC}"

    if (( DEBUG )); then
      echo "  Appending ${SOURCE_BASH_PERSONAL} to ${BASHRC}"
    else
      echo -e "\n${SOURCE_BASH_PERSONAL}" >> "${BASHRC}"
    fi
  fi

  # Create a symlink to .bash_lib in the home directory
  if [[ -L "${BASH_LIB_SYMLINK}" ]]; then
    echo_warn "Symlink ${BASH_LIB_SYMLINK} already exists. Unlinking existing symlink"
    unlink "${BASH_LIB_SYMLINK}"
  fi

  echo_info "Creating symlink to ${BASH_LIB_ROOT} in ${BASH_LIB_SYMLINK}"
  ln -s "${BASH_LIB_ROOT}" "${BASH_LIB_SYMLINK}"
}

main "$@"
