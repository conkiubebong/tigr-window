# tigr-window

Create and manage native windows on Windows and Linux.

Backed by `user32.dll` on Windows (RegisterClassExW, CreateWindowExW, PeekMessageW).
Linux support raises `NotImplementedError` with a clear message until X11/Wayland is implemented.

## Install

```sh
daomai install tigr-window
```

## Import

```python
import window
```

## Example

```python
import window

cfg = window.WindowConfig()
cfg.title = "Hello, Tigr"
cfg.width = 800
cfg.height = 600
hwnd = window.window_create(cfg)

running = True
while running:
    ev = window.window_poll_event(hwnd, 16)
    if ev.kind == "close":
        running = False
    elif ev.kind == "resize":
        print("resized to " + str(ev.width) + "x" + str(ev.height))
    elif ev.kind == "keydown":
        print("key: " + ev.key)

window.window_destroy(hwnd)
```

## API

### Types

```python
WindowConfig: {
    title str = "Window",
    width i64 = 800, height i64 = 600,
    x i64 = -1, y i64 = -1,     # -1 = center on screen
    resizable bool = True,
    visible bool = True,
    fullscreen bool = False,
    always_on_top bool = False
}

WindowEvent: {
    kind str,       # "close" | "resize" | "move" | "keydown" | "keyup" | "click" | "redraw" | ""
    key str = "",   # key name for keydown/keyup (e.g. "a", "Return", "Escape", "F1")
    x i64 = 0, y i64 = 0,
    width i64 = 0, height i64 = 0
}

MonitorInfo: {
    x i64, y i64, width i64, height i64,
    name str, primary bool, scale f64
}
```

### Functions

```python
window_create(cfg: WindowConfig) -> i64         # HWND as i64, 0 on failure
window_destroy(hwnd: i64)
window_set_title(hwnd: i64, title: str)
window_set_visible(hwnd: i64, visible: bool)
window_set_size(hwnd: i64, width: i64, height: i64)
window_set_position(hwnd: i64, x: i64, y: i64)
window_set_fullscreen(hwnd: i64, full: bool)
window_get_size(hwnd: i64) -> WindowEvent       # .width, .height
window_get_position(hwnd: i64) -> WindowEvent   # .x, .y
window_poll_event(hwnd: i64, timeout_ms: i64) -> WindowEvent
window_process_messages()                        # pump once, non-blocking

monitors() -> list[MonitorInfo]
primary_monitor() -> MonitorInfo
```

## Origin

Inspired by [`tao`](https://github.com/tauri-apps/tao) (MIT / Apache-2.0, Tauri Apps).
Windows backend uses `user32.dll` directly — no Rust dependency.
