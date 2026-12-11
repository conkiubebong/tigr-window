# Module map

## Capabilities

Distribution `tigr-window` exposes `import window` (package entry `tigr_window/__init__.tg`).

| Capability | Public API | Verified targets |
| --- | --- | --- |
| Create a native window | `window_create(cfg WindowConfig) -> i64` | windows-x64 |
| Destroy a window | `window_destroy(hwnd i64)` | windows-x64 |
| Poll for events | `window_poll_event(hwnd i64, timeout_ms i64) -> WindowEvent` | windows-x64 |
| Pump message queue | `window_process_messages()` | windows-x64 |
| Set title | `window_set_title(hwnd i64, title str)` | windows-x64 |
| Show / hide | `window_set_visible(hwnd i64, visible bool)` | windows-x64 |
| Resize | `window_set_size(hwnd i64, width i64, height i64)` | windows-x64 |
| Move | `window_set_position(hwnd i64, x i64, y i64)` | windows-x64 |
| Fullscreen | `window_set_fullscreen(hwnd i64, full bool)` | windows-x64 |
| Query size | `window_get_size(hwnd i64) -> WindowEvent` | windows-x64 |
| Query position | `window_get_position(hwnd i64) -> WindowEvent` | windows-x64 |
| Enumerate monitors | `monitors() -> [MonitorInfo]` | windows-x64 |
| Primary monitor | `primary_monitor() -> MonitorInfo` | windows-x64 |

## Source ownership

Windows backend: `tigr_window/window_win.tg` — user32.dll, gdi32.dll, shcore.dll.
Linux stub:      `tigr_window/window_linux.tg` — raises NotImplementedError; X11/Wayland pending.

## Dependencies

- No import edges (user32/gdi32/shcore via `@extern`; no Tigr module dependencies).
