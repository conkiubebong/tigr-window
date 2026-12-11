# tigr-window

Create and manage native windows in Tigr programs. Windows x64 is fully supported via `user32.dll`; Linux x64 stubs raise `NotImplementedError`.

## Install

```
daomai install tigr-window
```

## Quick start

```tigr
import window

cfg = window.WindowConfig()
cfg.title = "Hello"
cfg.width = 640
cfg.height = 480
hwnd = window.window_create(cfg)

running = True
while running:
    ev = window.window_poll_event(hwnd, 16)
    if ev.kind == "close":
        running = False
    elif ev.kind == "redraw":
        pass  # draw here

window.window_destroy(hwnd)
```

## API

### `window_create(cfg: WindowConfig) -> int`
Register the window class (once) and create a native window. Returns the `HWND` as an integer.

### `window_destroy(hwnd: int) -> None`
Destroy the window and unregister the class when no windows remain.

### `window_poll_event(hwnd: int, timeout_ms: int) -> WindowEvent`
Dispatch pending messages and return the next queued event. Returns a `WindowEvent` with `kind == ""` when the timeout expires with no event.

### `window_process_messages(hwnd: int) -> None`
Dispatch all pending messages without returning an event. Use for non-event-driven updates.

### `window_set_title(hwnd: int, title: str) -> None`
Change the window title.

### `window_set_visible(hwnd: int, visible: bool) -> None`
Show or hide the window.

### `window_set_size(hwnd: int, width: int, height: int) -> None`
Resize the window.

### `window_set_position(hwnd: int, x: int, y: int) -> None`
Move the window.

### `window_set_fullscreen(hwnd: int, on: bool) -> None`
Enter or exit fullscreen mode.

### `window_get_size(hwnd: int) -> list[int]`
Return `[width, height]` of the client area.

### `window_get_position(hwnd: int) -> list[int]`
Return `[x, y]` of the window's screen position.

### `monitors() -> list[MonitorInfo]`
Return information about all connected monitors.

### `primary_monitor() -> MonitorInfo`
Return the primary monitor's geometry and DPI.

### `WindowConfig`
Parameters for `window_create`.
- `title: str` — window title (default `"Window"`)
- `width: int` — client width (default 800)
- `height: int` — client height (default 600)
- `x: int` / `y: int` — initial position (-1 for OS default)
- `resizable: bool` — allow resizing (default True)
- `visible: bool` — show immediately (default True)
- `fullscreen: bool` — start fullscreen (default False)
- `always_on_top: bool` — keep above other windows (default False)

### `WindowEvent`
An event from `window_poll_event`.
- `kind: str` — `""`, `"close"`, `"redraw"`, `"resize"`, `"move"`, `"keydown"`, `"keyup"`, or `"click"`
- `key: str` — virtual key name for keyboard events
- `x: int` / `y: int` — position for move or click events
- `width: int` / `height: int` — new size for resize events

### `MonitorInfo`
Geometry and DPI of one monitor: `x`, `y`, `width`, `height`, `name`, `primary`, `scale`.

## Platform support

| Platform | Status |
|----------|--------|
| Windows x64 | ✅ |
| Linux x64 | ❌ |
| Android ARM64 | ❌ |

## License
MIT or Apache-2.0 — see LICENSE files.
