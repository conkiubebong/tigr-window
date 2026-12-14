# Monitors

```tigr
import window

def main() -> None:
    for m in window.monitors():
        print(m.name + " " + str(m.width) + "x" + str(m.height) + " at " + str(m.x) + "," + str(m.y))
    pm = window.primary_monitor()
    print("primary " + pm.name + " scale " + str(pm.scale))

main()
```

## Functions

| Function | Does |
|---|---|
| `monitors() -> list[MonitorInfo]` | one entry per connected monitor |
| `primary_monitor() -> MonitorInfo` | the primary monitor |

## MonitorInfo

| Field | Meaning |
|---|---|
| `x: int`, `y: int` | top left corner in the virtual desktop |
| `width: int`, `height: int` | size of the whole monitor, taskbar included |
| `name: str` | device name, for example `\\.\DISPLAY1` |
| `primary: bool` | `True` for the primary monitor |
| `scale: float` | DPI divided by 96 |

The module does not declare DPI awareness. On a scaled display Windows may therefore report scaled sizes and a `scale` of `1.0`, unless your program declares awareness itself.
