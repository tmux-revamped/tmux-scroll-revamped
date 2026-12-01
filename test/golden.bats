#!/usr/bin/env bats

# shellcheck source=test/helpers.bash
source "${BATS_TEST_DIRNAME:-.}/helpers.bash"

setup() {
  harness_setup
  unset KODOUGU_THEME KODOUGU_ACCENT NO_COLOR SCROLL_REVAMPED_THEME SCROLL_REVAMPED_ACCENT
  export REVAMPED_TEST_TMUX_VERSION=3.8
}

transcript() {
  local -a shell
  read -r -a shell <<<"${REVAMPED_TEST_SHELL:-sh}"
  local flow="$1"
  shift
  run "${shell[@]}" "${REVAMPED_TESTS_DIR}/../bin/scroll-revamped" "$@"
  TRANSCRIPT="$(printf '$ scroll-revamped%s\n%s\nexit %s\n' "${*:+ $*}" "${output}" "${status}" | steady)"
  local system
  system="$(/usr/bin/uname -s)"
  case "${system}" in
  Darwin) system=darwin ;;
  *) system=linux ;;
  esac
  GOLDEN="${REVAMPED_TESTS_DIR}/golden/${flow}.${system}.txt"
  if [[ -n "${REVAMPED_TEST_RECORD:-}" ]]; then
    printf '%s\n' "${TRANSCRIPT}" >"${GOLDEN}"
  fi
}

steady() {
  sed -E \
    -e 's#/[^ ,]+#<path>#g' \
    -e 's/, (gnu|bsd|uutils|busybox|mawk|unknown)( [0-9][0-9.]*)?$/, <flavor>/' \
    -e 's/^scroll-revamped [0-9]+\.[0-9]+\.[0-9]+$/scroll-revamped <version>/'
}

@test "golden - help" {
  # Arrange
  local flow=help

  # Act
  transcript "${flow}" help

  # Assert
  diff -u "${GOLDEN}" <(printf '%s\n' "${TRANSCRIPT}")
}

@test "golden - version" {
  # Arrange
  local flow=version

  # Act
  transcript "${flow}" version

  # Assert
  diff -u "${GOLDEN}" <(printf '%s\n' "${TRANSCRIPT}")
}

@test "golden - doctor" {
  # Arrange
  local flow=doctor
  harness_hide osascript notify-send pbcopy wl-copy xclip xsel

  # Act
  transcript "${flow}" doctor

  # Assert
  diff -u "${GOLDEN}" <(printf '%s\n' "${TRANSCRIPT}")
}

@test "golden - an unknown command" {
  # Arrange
  local flow=unknown-command

  # Act
  transcript "${flow}" frobnicate

  # Assert
  diff -u "${GOLDEN}" <(printf '%s\n' "${TRANSCRIPT}")
}

@test "golden - an unknown option" {
  # Arrange
  local flow=unknown-option

  # Act
  transcript "${flow}" --frobnicate

  # Assert
  diff -u "${GOLDEN}" <(printf '%s\n' "${TRANSCRIPT}")
}

@test "golden - a bare run without a terminal" {
  # Arrange
  local flow=no-terminal

  # Act
  transcript "${flow}"

  # Assert
  diff -u "${GOLDEN}" <(printf '%s\n' "${TRANSCRIPT}")
}

@test "golden - list" {
  # Arrange
  local flow=list
  local scroll_revamped_wheel=on
  local scroll_revamped_speed=3

  # Act
  SCROLL_REVAMPED_WHEEL="${scroll_revamped_wheel}" SCROLL_REVAMPED_SPEED="${scroll_revamped_speed}" transcript "${flow}" list

  # Assert
  diff -u "${GOLDEN}" <(printf '%s\n' "${TRANSCRIPT}")
}

@test "golden - list as JSON" {
  # Arrange
  local flow=list-json
  local scroll_revamped_wheel=on
  local scroll_revamped_speed=3

  # Act
  SCROLL_REVAMPED_WHEEL="${scroll_revamped_wheel}" SCROLL_REVAMPED_SPEED="${scroll_revamped_speed}" transcript "${flow}" list --json

  # Assert
  diff -u "${GOLDEN}" <(printf '%s\n' "${TRANSCRIPT}")
}
