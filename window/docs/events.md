# Events

Call `window_poll_event` in a loop. It returns one event at a time.

```tigr
import window

def main() -> None:
    cfg = window.WindowConfig()
    cfg.title = "Press Escape to quit"
    hwnd = window.window_create(cfg)

    running = True
    while running:
        ev = window.window_poll_event(hwnd, 16)
        if ev.kind == "close":
            running = False
        elif ev.kind == "keydown":
            print("key " + ev.key)
            if ev.key == "Escape":
                running = False
        elif ev.kind == "click":
            print("click " + str(ev.x) + "," + str(ev.y))
        elif ev.kind == "resize":
            print("size " + str(ev.width) + "x" + str(ev.height))

    window.window_destroy(hwnd)

main()
```

## Functions

| Function | Does |
|---|---|
| `window_poll_event(hwnd: int, timeout_ms: int) -> WindowEvent` | returns the next event of this window, waiting up to `timeout_ms` milliseconds. `kind` is `""` if none arrived. `0` does not wait |
| `window_process_messages() -> None` | processes pending messages of all windows without waiting. Events stay queued for `window_poll_event` |

Events stay in the queue until `window_poll_event` takes them, so poll every window you create.

## Event kinds

| `kind` | Sent when | Fields set |
|---|---|---|
| `""` | the timeout expired | none |
| `"close"` | the user asks to close the window. The window stays open until you call `window_destroy` | none |
| `"redraw"` | the window needs painting. The module has no drawing functions | none |
| `"resize"` | the size changed, including at creation | `width`, `height` of the client area |
| `"move"` | the window moved, including at creation | `x`, `y` of the client area on screen |
| `"keydown"` | a key was pressed | `key` |
| `"keyup"` | a key was released | `key` |
| `"click"` | the left mouse button was pressed | `x`, `y` in the client area |

Other mouse buttons, mouse movement, the wheel and text input are not reported.

## Key names

| Keys | `key` |
|---|---|
| letters | lower case `"a"` to `"z"`, whatever Shift or Caps Lock say |
| digits on the main row | `"0"` to `"9"` |
| function keys | `"F1"` to `"F12"` |
| editing | `"Tab"`, `"Return"`, `"Space"`, `"BackSpace"`, `"Delete"`, `"Escape"` |
| modifiers | `"Shift"`, `"Control"` |
| navigation | `"Left"`, `"Right"`, `"Up"`, `"Down"`, `"Home"`, `"End"`, `"Prior"`, `"Next"` |
| anything else | `"key"` followed by the Windows virtual key code |

Windows system keys (Alt, F10, and keys pressed while Alt is held) are passed to the default window procedure and produce no key events.
