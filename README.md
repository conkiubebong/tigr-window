# tigr-window

Native windows for Tigr programs on Windows x64, through `user32.dll`: create and control windows, read close, resize, move, redraw, key and click events, and list monitors. The module has no drawing functions. Linux is not supported yet.

## Install

```
daomai install tigr-window
```

## Quick start

This opens a window and runs until you close it.

```tigr
import window

def main() -> None:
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

    window.window_destroy(hwnd)

main()
```

## Imports

| Import | Gives | Page |
|---|---|---|
| `window` | `WindowConfig`, `window_create`, `window_destroy` and the window controls | [Windows](window/docs/windows.md) |
| `window` | `WindowEvent`, `window_poll_event`, `window_process_messages` | [Events](window/docs/events.md) |
| `window` | `MonitorInfo`, `monitors`, `primary_monitor` | [Monitors](window/docs/monitors.md) |

Read [Platforms and known problems](window/docs/limitations.md) before using fullscreen. Full index: [window/docs/README.md](window/docs/README.md). Licence: MIT or Apache-2.0.
