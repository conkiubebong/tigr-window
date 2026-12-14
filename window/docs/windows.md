# Windows

A window is identified by an `int`, the Win32 `HWND`.

```tigr
import window

def main() -> None:
    cfg = window.WindowConfig()
    cfg.title = "Demo"
    cfg.width = 640
    cfg.height = 480
    cfg.visible = False
    hwnd = window.window_create(cfg)
    if hwnd == 0:
        print("could not create the window")
        return

    window.window_set_title(hwnd, "Demo - renamed")
    window.window_set_position(hwnd, 100, 100)
    window.window_set_size(hwnd, 800, 600)
    window.window_set_visible(hwnd, True)

    pos = window.window_get_position(hwnd)
    size = window.window_get_size(hwnd)
    print("position " + str(pos.x) + "," + str(pos.y))
    print("client area " + str(size.width) + "x" + str(size.height))

    window.window_destroy(hwnd)

main()
```

## Configuration

`WindowConfig()` holds the parameters of `window_create`.

| Field | Default | Meaning |
|---|---|---|
| `title: str` | `"Window"` | title bar text |
| `width: int` | `800` | outer width, including the frame |
| `height: int` | `600` | outer height, including the title bar and frame |
| `x: int` | `-1` | left edge; `-1` centres on the primary screen |
| `y: int` | `-1` | top edge; `-1` centres on the primary screen |
| `resizable: bool` | `True` | `False` removes the resize frame and the maximize box |
| `visible: bool` | `True` | show the window immediately |
| `fullscreen: bool` | `False` | borderless window covering the primary screen; `x`, `y`, `width` and `height` are ignored. See [known problems](limitations.md#fullscreen) |
| `always_on_top: bool` | `False` | keep above other windows |

## Functions

| Function | Does |
|---|---|
| `window_create(cfg: WindowConfig) -> int` | creates a window and returns its handle, or `0` on failure |
| `window_destroy(hwnd: int) -> None` | destroys the window |
| `window_set_title(hwnd: int, title: str) -> None` | changes the title |
| `window_set_visible(hwnd: int, visible: bool) -> None` | shows or hides the window |
| `window_set_size(hwnd: int, width: int, height: int) -> None` | sets the outer size |
| `window_set_position(hwnd: int, x: int, y: int) -> None` | moves the outer top left corner |
| `window_set_fullscreen(hwnd: int, full: bool) -> None` | enters or leaves fullscreen on the primary screen. See [known problems](limitations.md#fullscreen) |
| `window_get_size(hwnd: int) -> WindowEvent` | client area size in `width` and `height` |
| `window_get_position(hwnd: int) -> WindowEvent` | outer top left corner in `x` and `y` |

`window_get_size` and `window_get_position` use `WindowEvent` only as a container; the other fields stay empty.

Note that `width` and `height` set the outer size, while `window_get_size` returns the client area, which is smaller.

See also [Events](events.md).
