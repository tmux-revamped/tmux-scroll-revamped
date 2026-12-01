# shellcheck shell=bash

_scroll_revamped_reply() {
  local words
  words=$(compgen "$@") || :
  IFS=$'\n' read -r -d '' -a COMPREPLY <<<"${words}" || :
}

_scroll_revamped() {
  local cur prev
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD - 1]}"

  case "${prev}" in
  --theme)
    _scroll_revamped_reply -W "kodougu catppuccin-mocha catppuccin-latte dracula nord gruvbox tokyo-night mono" -- "${cur}" || :
    return
    ;;
  --wheel)
    _scroll_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --passthrough-alternate)
    _scroll_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --passthrough-mouse)
    _scroll_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --skip-empty)
    _scroll_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --select-pane)
    _scroll_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --alt-keys)
    _scroll_revamped_reply -W "arrow page" -- "${cur}" || :
    return
    ;;
  --mouse)
    _scroll_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --granularity)
    _scroll_revamped_reply -W "line halfpage page" -- "${cur}" || :
    return
    ;;
  --auto-exit)
    _scroll_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --indicator)
    _scroll_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --drag-copy)
    _scroll_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --click-copy)
    _scroll_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --smooth)
    _scroll_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --status-wheel)
    _scroll_revamped_reply -W "on off" -- "${cur}" || :
    return
    ;;
  --speed)
    return
    ;;
  *) ;;
  esac

  _scroll_revamped_reply -W "apply list check doctor version help --json --theme --wheel --passthrough-alternate --passthrough-mouse --skip-empty --select-pane --alt-keys --mouse --speed --granularity --auto-exit --indicator --drag-copy --click-copy --smooth --status-wheel" -- "${cur}" || :
}

complete -F _scroll_revamped scroll-revamped
