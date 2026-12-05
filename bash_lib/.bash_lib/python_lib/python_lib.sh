#!/bin/bash
# shellcheck source=/dev/null

source "${BASH_LIB_ROOT}/logging/colours.sh"

# shellcheck disable=SC2034
UTIL_NAME="${B_YELLOW}Python${NO_COLOUR}"
source "${BASH_LIB_ROOT}/logging/logging.sh"

function get_venv() {
  local venv="$1"

  venv=${venv:=.venv}

  echo "${venv}"
}

function get_python() {
  local python_path="$1"

  python_path=${python_path:=python3}

  echo "${python_path}"
}

function py_venv() {
  # shellcheck disable=SC2155
  local venv_name=$(get_venv "$1")
  # shellcheck disable=SC2155
  local python_path=$(get_python "$2")

  if [ ! -d "${venv_name}" ]; then
    local cmd="${python_path} -m venv ${venv_name}"
    echo_info "${venv_name} doesn't exist. Running: '${cmd}'"
    ${cmd}
  fi

  py_activate "${venv_name}"
}

function py_install() {
  local package_name="$1"
  # shellcheck disable=SC2155
  local python_path=$(get_python "$2")

  if [ -z "${package_name}" ]; then
    echo "Usage: py_install <package_name>"
    return 1
  fi

  local cmd="${python_path} -m pip install ${package_name}"
  echo_info "Installing package: ${package_name}: '${cmd}'"
  ${cmd}
}

function py_activate() {
  local venv_name="$1"

  venv_name=${venv_name:=.venv};

  echo_info "Activating ${venv_name}: 'source ${venv_name}/bin/activate'"
  source "${venv_name}/bin/activate"
}