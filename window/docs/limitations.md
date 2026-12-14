# Platforms and known problems

## Platforms

| Platform | Status |
|---|---|
| Windows x64 | supported and tested |
| Linux x64 | not implemented: stubs only |
| Other | not supported |

`import window` always gives the Windows backend. The Linux stubs have the same names, raise `NotImplementedError`, and must be imported explicitly:

```tigr
from window.window_linux import WindowConfig, window_create

def main() -> None:
    try:
        window_create(WindowConfig())
    except NotImplementedError as e:
        print(str(e))

main()
```

## Fullscreen

**Toggling fullscreen hides the window.** After `window_set_fullscreen`, in either direction, the window is no longer visible. Show it again with `window_set_visible`:

```tigr
import window

def main() -> None:
    cfg = window.WindowConfig()
    hwnd = window.window_create(cfg)

    window.window_set_fullscreen(hwnd, True)
    window.window_set_visible(hwnd, True)
    full = window.window_get_size(hwnd)
    print("fullscreen " + str(full.width) + "x" + str(full.height))

    window.window_set_fullscreen(hwnd, False)
    window.window_set_visible(hwnd, True)
    back = window.window_get_size(hwnd)
    print("windowed " + str(back.width) + "x" + str(back.height))

    window.window_destroy(hwnd)

main()
```

**A window created with `fullscreen = True` cannot be restored.** No earlier position or size was saved, so `window_set_fullscreen(hwnd, False)` shrinks it to an empty window at the top left corner. To return to a windowed state, create the window windowed and then call `window_set_fullscreen(hwnd, True)`.

**Leaving fullscreen restores the standard frame**, also for a window created with `resizable = False`.

Fullscreen always uses the primary screen.
