#! /bin/bash

if [[ -n "${_HAXUTILS_LOGGING_LOADED}" ]]; then
  return 0
fi

readonly _HAXUTILS_LOGGING_LOADED=1
# shellcheck source=/dev/null
source "${BASH_LIB_ROOT}/logging/colours.sh"

readonly BASH_LIB_TAG="${B_BLUE}[HaxUtils]${NO_COLOUR}"
# readonly BASH_LIB_STATUS_FORMAT="${BASH_LIB_TAG} %s${NO_COLOUR} | %s: %s\n"
readonly BASH_LIB_STATUS_FORMAT="${BASH_LIB_TAG} %s${NO_COLOUR} | %s\n"

declare -A BASH_LIB_LEVEL_COLORS=(
  ["Info"]="${B_CYAN:-}"
  ["Warn"]="${B_YELLOW:-}"
  ["Success"]="${B_GREEN:-}"
  ["Error"]="${B_RED:-}"
)

function bash_lib_log_msg {
  local level_text="$1"
  local message="$2"

  local level_colour="${BASH_LIB_LEVEL_COLORS[${level_text}]:-}"
  local padded_level
  local coloured_level

  padded_level=$(printf "%s" "${level_text}")
  coloured_level=$(printf '%b' "${level_colour}${padded_level}")

  # shellcheck disable=SC2059
  # printf "${BASH_LIB_STATUS_FORMAT}" "${coloured_level}" "${UTIL_NAME}" "${message}"
  printf "${BASH_LIB_STATUS_FORMAT}" "${coloured_level}" "${message}"
}
function bash_lib_log_multiline {
  local level_text="$1"
  shift

  local arg line
  for arg in "$@"; do
    while IFS= read -r line || [[ -n "$line" ]]; do
      bash_lib_log_msg "$level_text" "$line"
    done <<< "$arg"
  done
}

function echo_info {
  bash_lib_log_msg "Info" "$@"
}

function echo_warn {
  bash_lib_log_msg "Warn" "$@"
}
function echo_success {
  bash_lib_log_msg "Success" "$@"
}

function echo_err {
  bash_lib_log_msg "Error" "$@" >&2
}
