# tigr-window documentation

```
daomai install tigr-window
```

```tigr
import window

def main() -> None:
    pm = window.primary_monitor()
    print(str(pm.width) + "x" + str(pm.height))

main()
```

| Page | Contents |
|---|---|
| [Windows](windows.md) | create, configure, move, resize, fullscreen, destroy |
| [Events](events.md) | the event loop, event kinds, key names |
| [Monitors](monitors.md) | enumerate monitors, primary monitor |
| [Platforms and known problems](limitations.md) | what is supported, fullscreen bugs, Linux stubs |

[Module map](../MODULE_MAP.md)
