# Changelog

## [3.3.4](https://github.com/tmux-revamped/tmux-scroll-revamped/compare/v3.3.3...v3.3.4) (2026-12-29)

### Bug Fixes

* **ci:** keep node_modules out of coverage gate ([8d37f6a](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/8d37f6ad62b5c1f6131e406d5149a2057f7f935f))

## [3.3.3](https://github.com/tmux-revamped/tmux-scroll-revamped/compare/v3.3.2...v3.3.3) (2026-12-18)

### Bug Fixes

* offer no file after a fish option's value ([ffeedac](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/ffeedac71c6835c8c10f6e4b49de305b6ce70a26))

## [3.3.2](https://github.com/tmux-revamped/tmux-scroll-revamped/compare/v3.3.1...v3.3.2) (2026-12-15)

### Bug Fixes

* keep an empty plan argument as one argument ([3968c84](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/3968c8498d4f4c18cf6d2156f6ad82a7f5647ef8))

## [3.3.1](https://github.com/tmux-revamped/tmux-scroll-revamped/compare/v3.3.0...v3.3.1) (2026-12-01)

### Bug Fixes

* meet the family's lint and test rules ([8b7581d](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/8b7581de138ef41b1847fc9f5daff2396e1b8945))

## [3.3.0](https://github.com/tmux-revamped/tmux-scroll-revamped/compare/v3.2.1...v3.3.0) (2026-11-19)

### Bug Fixes

* fold a table wider than the terminal ([a5cd4af](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/a5cd4af92640461faf5e76e035421fdfe4268dc8))
* read the grep of macOS as bsd in doctor ([353210b](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/353210b00fb10198a72448edfb6e9da548d7abe1))
* stop a recording that hangs ([2976bd2](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/2976bd265220cbd324e055b19ad26505563f16cb))

### Features

* name unknown setting values in doctor ([daa4f70](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/daa4f701f820dc1b52b8cd265d0abf10e2efc419))

## [3.2.1](https://github.com/tmux-revamped/tmux-scroll-revamped/compare/v3.2.0...v3.2.1) (2026-11-18)

### Bug Fixes

* read the smooth setting from the environment ([72a252e](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/72a252e0fc16b3d962ec2dc97a38d221291611b9))
* stop counting some characters twice ([be007a8](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/be007a83d8bae418a1ae8031644eb919a637a2a8))

## [3.2.0](https://github.com/tmux-revamped/tmux-scroll-revamped/compare/v3.1.2...v3.2.0) (2026-11-17)

### Features

* add click copy and smooth scroll ([af2aac5](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/af2aac556ddfc94a8d15e2bc1c52b44d43418996))

## [3.1.2](https://github.com/tmux-revamped/tmux-scroll-revamped/compare/v3.1.1...v3.1.2) (2026-11-17)

### Bug Fixes

* scroll on the tick that enters copy-mode ([11720bd](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/11720bd75cbc58973765d877054be24839396d55))

## [3.1.1](https://github.com/tmux-revamped/tmux-scroll-revamped/compare/v3.1.0...v3.1.1) (2026-11-16)

### Bug Fixes

* bind the other keys when one key is invalid ([5e06371](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/5e06371913b5ca41ea40b6ad9a778bd07bbf5009))

## [3.1.0](https://github.com/tmux-revamped/tmux-scroll-revamped/compare/v3.0.0...v3.1.0) (2026-11-16)

### Bug Fixes

* **family:** fail when git cannot read a mode ([ea5a9e9](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/ea5a9e97bc90a407183bb3092cfc4b942c412867))
* **family:** honor only active exceptions ([5743aa1](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/5743aa1a711e1ffc46db096aff38e067cb2d83e3))
* **family:** reject unquoted replacements ([8a628e6](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/8a628e603b2287a054160ebbeeea55c151e8063d))
* **family:** require executable entry points ([2636c2e](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/2636c2ee37e61a18b471f39d03122acc4e2548bb))

### Features

* add a shared desktop notifier ([1135d1a](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/1135d1a7af0c8cc002cbc3ab8b3469ff6b47a33f))
* **family:** accept bot updates in the audit ([caf14a7](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/caf14a7b0261ba76e7fa88fa5e9699d764d16036))
* rewrite the plugin in POSIX sh ([999b9f2](https://github.com/tmux-revamped/tmux-scroll-revamped/commit/999b9f29f9a567d92a2cf2ec8b06719a75d56c5a))

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [3.0.0] - 2026-10-17

### Changed

* **Breaking:** the root-table `WheelUpPane` and `WheelDownPane` bindings
  are unbound by default, since the root table is opt-in across the
  tmux-revamped family. Set `@scroll_revamped_wheel` to `on` to bind them
  as before.

### Fixed

* The tmux 1.9 fallback wheel binding quotes the plugin path, so a checkout
  under a directory with a space or a quote still runs its check command.
* Version gates compare the major and minor numbers in bash instead of calling
  `sort -V`, which some coreutils builds lack.
* `@scroll_revamped_indicator` is applied only on tmux 3.2 and later, the first
  release whose `display-message` accepts `-d`.
* `@scroll_revamped_alt_keys arrow` sends at most 20 arrow keys per wheel tick,
  so a very large `@scroll_revamped_speed` no longer builds a huge binding.

## [2.1.0] - 2026-06-30

### Added

* `@scroll_revamped_select_pane` (default `off`) focuses the pane under the wheel
  before scrolling, so a tick on an inactive pane selects it first.
* `@scroll_revamped_skip_empty` (default `off`) keeps the wheel out of copy-mode on
  a pane with no scrollback by folding `#{history_size}` into the passthrough match.
* `@scroll_revamped_alt_keys` (`arrow` or `page`, default unset) translates the
  wheel into arrow or page keys for an alternate-screen app that has not turned on
  mouse reporting, so less, man, and vi with the mouse off finally scroll. Arrow
  mode honors `@scroll_revamped_speed` as the lines-per-tick count.
* `@scroll_revamped_status_wheel` (default `off`) switches windows when the wheel
  rolls over the status line.
* `@scroll_revamped_granularity` (`line`, `halfpage`, or `page`, default `line`)
  sets how far one wheel tick scrolls in copy-mode.
* `@scroll_revamped_auto_exit` (default `off`) leaves copy-mode automatically when a
  downward tick is already at the bottom of the scrollback.
* `@scroll_revamped_indicator` (default `off`, tmux 2.9+) flashes the copy-mode
  scroll position as `#{scroll_position}/#{history_size}` on each tick.
* `@scroll_revamped_drag_copy` (default `off`) copies a mouse drag-selection to the
  system clipboard via `pbcopy`, `wl-copy`, `xclip`, or `xsel`, restoring the
  selection that enabling `mouse` otherwise takes over.

### Changed

* tmux 2.0 through 3.0 now route the wheel with a fork-free `if-shell -F` over a
  nested `#{?}` condition instead of forking a check command on every event. tmux
  3.1+ keeps the native `#{||:}` match. Only tmux 1.9 still forks, and that decision
  is now cached per pane so an unchanged pane skips recomputation.
* Routing logic moved into `src/lib/scroll/routing.sh` behind a single applier seam,
  so the full binding set is unit tested through a dry-run applier that never touches
  a live tmux.

## [2.0.0] - 2026-06-29

### Added

* `@scroll_revamped_passthrough_mouse` (default `on`) passes the wheel to any pane
  whose foreground app has turned on mouse reporting, so a TUI that requests the
  mouse scrolls itself without being named. The routing keys on `#{mouse_any_flag}`,
  which exists on every tmux TPM supports. Set it `off` to ignore the app's mouse
  mode.

### Removed

* **Breaking:** `@scroll_revamped_passthrough_apps` and the app-name list it fed.
  `send-keys -M` only reaches an app that has turned on mouse reporting, and that
  app is already detected by `#{mouse_any_flag}`; a full-screen app is detected by
  `#{alternate_on}`. The name list therefore added no behavior the two formats did
  not already cover, while forcing passthrough to a named app even when it had mouse
  mode off. Detection is now purely name-free. Anyone who set the option should
  remove it; the apps it listed are detected automatically.

### Changed

* The fast tmux 3.1+ binding no longer builds or matches a regex over
  `#{pane_current_command}`. It is a plain `#{||:}` of `#{alternate_on}` and
  `#{mouse_any_flag}`, so there is one fewer subshell at plugin load and a smaller
  binding.

## [1.2.0] - 2026-06-29

### Added

* `@scroll_revamped_passthrough_alternate` (default `on`) passes the wheel to any
  app on the alternate screen, so full-screen TUIs that are not on the app list,
  such as Claude Code, scroll themselves instead of dropping into copy-mode over
  the primary-screen scrollback behind them. Set it `off` to route purely by the
  app list.

### Fixed

* A full-screen app not on the passthrough list received copy-mode scrolling of
  the scrollback behind it instead of the wheel. The routing now also keys on
  `#{alternate_on}`.

## [1.1.0] - 2026-06-23

### Added

* `@scroll_revamped_speed` throttles copy-mode wheel scrolling to a fixed number
  of lines per tick, so a fast trackpad flick no longer jumps whole pages
  (upstream tmux-mighty-scroll #7).

## [1.0.0] - 2026-06-22

### Added

* Smart mouse wheel: full-screen apps (vim, less, htop) receive the wheel
  directly, everything else enters copy-mode.
* On tmux 3.1+ the routing is a native regex match over the pane's foreground
  command, with no process-tree walk and no fork per wheel event.
* A graceful per-event check fallback for older tmux.
* Configurable passthrough app list and an opt-out for mouse management.
