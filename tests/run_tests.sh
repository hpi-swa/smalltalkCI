#!/bin/bash

readonly BASE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "${BASE}/run.sh"
# Initialize smalltalkCI from this checkout even if another copy is installed.
initialize --self-test

test_ensure_ston_config_exists() {
  local config_ston
  local travis="${TRAVIS:-}"

  ensure_ston_config_exists "${BASE}/.smalltalk.ston"
  assertEquals ".smalltalk.ston" "${config_ston: -15}"

  [[ -z "${travis}" ]] && export TRAVIS="true" && export TRAVIS_BUILD_DIR="${BASE}"
  ensure_ston_config_exists ""
  assertEquals ".smalltalk.ston" "${config_ston: -15}"
  [[ -z "${travis}" ]] && unset TRAVIS_BUILD_DIR && unset TRAVIS

  return 0
}

test_setup_only() {
  local vm="${SHUNIT_TMPDIR}/vm"
  local ston="${SHUNIT_TMPDIR}/empty.ston"
  echo "SmalltalkCISpec {}" > "${ston}"
  cat > "${vm}" <<'EOF'
#!/bin/bash
case "$*" in
  *"smalltalkCI load:"*) echo load ;;
  *"smalltalkCI test:"*) echo test ;;
  *) exit 1 ;;
esac >> "${SMALLTALK_CI_BUILD}/calls"
[[ -f "${SMALLTALK_CI_BUILD}/skip-status" ]] && exit 0
echo "[success]" > "${SMALLTALK_CI_BUILD}/build_status.txt"
EOF
  chmod +x "${vm}"

  local -x SMALLTALK_CI_HOME="${BASE}" SMALLTALK_CI_BUILD="${SHUNIT_TMPDIR}"
  local -x SMALLTALK_CI_CACHE="${SHUNIT_TMPDIR}" SMALLTALK_CI_BUILD_BASE="${SHUNIT_TMPDIR}"
  local setup=("${BASE}/run.sh" --setup-only -s Pharo64-13 --vm "${vm}" --image "${vm}"
    --no-tracking "${ston}")

  "${setup[@]}" > /dev/null
  assertEquals 0 "$?"
  assertEquals "load" "$(cat "${SHUNIT_TMPDIR}/calls")"

  # A VM that exits cleanly without reporting a result must fail setup.
  echo "[success]" > "${SHUNIT_TMPDIR}/build_status.txt"
  touch "${SHUNIT_TMPDIR}/skip-status"
  if "${setup[@]}" > /dev/null 2>&1; then
    fail "Setup accepted a previous build's success."
  fi
}

test_prepare_folders() {
  config_ston="/tmp/.smalltalk.ston"
  SMALLTALK_CI_HOME="${BASE}/tests"
  source "${BASE}/env_vars"

  if [[ -d "${SMALLTALK_CI_CACHE}" ]]; then
    fail "${SMALLTALK_CI_CACHE} should not exist."
  fi
  if [[ -d "${SMALLTALK_CI_BUILD_BASE}" ]]; then
    fail "${SMALLTALK_CI_BUILD_BASE} should not exist."
  fi
  if [[ -d "${SMALLTALK_CI_VMS}" ]]; then
    fail "${SMALLTALK_CI_VMS} should not exist."
  fi
  if [[ -d "${SMALLTALK_CI_BUILD}" ]]; then
    fail "${SMALLTALK_CI_BUILD} should not exist."
  fi

  prepare_folders > "/dev/null"

  if [[ ! -d "${SMALLTALK_CI_CACHE}" ]]; then
    fail "${SMALLTALK_CI_CACHE} should exist."
  fi
  if [[ ! -d "${SMALLTALK_CI_BUILD_BASE}" ]]; then
    fail "${SMALLTALK_CI_BUILD_BASE} should exist."
  fi
  if [[ ! -d "${SMALLTALK_CI_BUILD}" ]]; then
    fail "${SMALLTALK_CI_BUILD} should exist."
  fi

  rm -rf "${SMALLTALK_CI_CACHE}" "${SMALLTALK_CI_BUILD_BASE}"
}

source "${BASE}/lib/shunit2"
