#!/usr/bin/env bats

# shellcheck source=test/tmux_helpers.bash
source "${BATS_TEST_DIRNAME:-.}/tmux_helpers.bash"

bats_require_minimum_version 1.5.0

setup() {
  ROOT="$(cd "${BATS_TEST_DIRNAME}/.." && pwd)"
  setup_tmux_server
}

teardown() {
  teardown_tmux_server
}

load_plugin() {
  local quoted
  quoted=$(printf '%s' "$1" | sed "s/'/'\\\\''/g")
  tmux run-shell "'${quoted}/scroll-revamped.tmux'"
}

key_binding() {
  local table
  table=$(tmux list-keys -T "$1")
  awk -v key="$2" '{ for (i = 1; i < NF; i++) { if ($i == "-T") { if ($(i + 2) == key) { print } break } } }' <<<"${table}"
}

check() {
  local -a shell
  read -r -a shell <<<"${REVAMPED_TEST_SHELL:-sh}"
  TMUX="${TMUX_SOCKET},1,0" run "${shell[@]}" "${ROOT}/bin/scroll-revamped" check "$@"
}

@test "entrypoint - loading turns the mouse on and keeps tmux's wheel by default" {
  # Arrange
  local stock
  stock=$(key_binding root WheelUpPane)

  # Act
  load_plugin "${ROOT}"

  # Assert
  run get_option mouse
  [[ "${output}" == "on" ]]
  run key_binding root WheelUpPane
  [[ "${output}" == "${stock}" ]]
}

@test "entrypoint - the wheel option routes the wheel through one format" {
  # Arrange
  set_option @scroll_revamped_wheel on

  # Act
  load_plugin "${ROOT}"

  # Assert
  run key_binding root WheelUpPane
  [[ "${output}" == *"if-shell -F"*"#{alternate_on}"*"copy-mode -e"* ]]
  run key_binding root WheelDownPane
  [[ "${output}" == *"send-keys -M"* ]]
}

@test "entrypoint - copy-mode options bind both copy-mode tables" {
  # Arrange
  set_option @scroll_revamped_speed 4

  # Act
  load_plugin "${ROOT}"

  # Assert
  run key_binding copy-mode WheelUpPane
  [[ "${output}" == *"send-keys -X -N 4 scroll-up"* ]]
  run key_binding copy-mode-vi WheelDownPane
  [[ "${output}" == *"send-keys -X -N 4 scroll-down"* ]]
}

@test "entrypoint - git tracks the entry point and the tool as executable" {
  # Arrange
  local entry=scroll-revamped.tmux tool=bin/scroll-revamped

  # Act
  run git -C "${ROOT}" ls-files --stage -- "${entry}" "${tool}"

  # Assert
  [[ "${lines[0]}" == 100755\ * ]]
  [[ "${lines[1]}" == 100755\ * ]]
}

@test "check - a decision is stored and a repeat is answered from it" {
  # Arrange
  check 0 0 5 %0

  # Act
  check 0 0 5 %0

  # Assert
  [[ "${status}" -eq 1 ]]
  run get_option @scroll_revamped_cache_key
  [[ "${output}" == "%0|0|0|5" ]]
  run get_option @scroll_revamped_cache_val
  [[ "${output}" == "1" ]]
}

@test "check - the cached tool path survives tmux's parser from a path with a space, a quote and a hash" {
  # Arrange
  local copy="${BATS_TEST_TMPDIR:?}/it's \"a\" #1 dir" tool
  mkdir -p "${copy}"
  cp -Rf "${ROOT}/bin" "${ROOT}/lib" "${copy}/"
  tool=$(REVAMPED_LIB="${copy}/lib" sh -c '. "${REVAMPED_LIB}/scroll.sh"; scroll_revamped_tool')
  printf 'if-shell "%s check '"'"'1'"'"' '"'"'0'"'"' '"'"''"'"' '"'"'%%0'"'"'" "set -g @probe pass" "set -g @probe copy"\n' "${tool}" >"${BATS_TEST_TMPDIR}/probe.conf"

  # Act
  tmux source-file "${BATS_TEST_TMPDIR}/probe.conf"

  # Assert
  run get_option @probe
  [[ "${output}" == "pass" ]]
  run get_option @scroll_revamped_cache_val
  [[ "${output}" == "0" ]]
}

@test "entrypoint - a value of several lines in every option the loader reads keeps apply working" {
  # Arrange
  local loaded loaded_names several=$'/ 8%\n/System/Volumes/VM 3%\n/x 1%'
  loaded_names=$(sh -c '. "$1/lib/state.sh" && printf "%s\n" "${SCROLL_REVAMPED_SETTINGS}" | cut -f 1' sh "${ROOT}")
  while IFS= read -r loaded; do
    case "${loaded}" in
    '' | *key* | render) continue ;;
    *) tmux set-option -g "@scroll_revamped_${loaded}" "${several}" ;;
    esac
  done <<<"${loaded_names}"

  # Act
  tmux run-shell "'${ROOT}/scroll-revamped.tmux' >'${BATS_TEST_TMPDIR:?}/apply.out' 2>&1; echo \$? >'${BATS_TEST_TMPDIR}/apply.code'"

  # Assert
  run cat "${BATS_TEST_TMPDIR}/apply.code" "${BATS_TEST_TMPDIR}/apply.out"
  [[ "${output}" == "0" ]]
}

@test "entrypoint - a plan argument of several lines prints on one line and reaches tmux whole" {
  # Arrange
  local -a shell
  read -r -a shell <<<"${REVAMPED_TEST_SHELL:-sh}"
  local value=$'one\n"two" \\n' script="REVAMPED_LIB=\$1/lib; . \"\${REVAMPED_LIB}/scroll.sh\"; SCROLL_REVAMPED_PLAN=; scroll_revamped_emit set-option -g @several \"\$2\"; scroll_revamped_lines; scroll_revamped_json; scroll_revamped_apply_each"

  # Act
  TMUX="${TMUX_SOCKET},1,0" run "${shell[@]}" -c "${script}" sh "${ROOT}" "${value}"

  # Assert
  [[ "${lines[0]}" == 'set-option -g @several one\n"two" \\n' ]]
  [[ "${lines[1]}" == '{"bindings":[["set-option","-g","@several","one\n\"two\" \\n"]]}' ]]
  run tmux -u show-option -gqv @several
  [[ "${output}" == "${value}" ]]
}
