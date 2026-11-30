# marcenaria-3d

Parametric 3D printable jigs and tools for woodworking, written in OpenSCAD.
All dimensions in millimetres.

## Projects

| Project | Description |
|---|---|
| [Drawer front spacer](drawer-front-spacer/) | Keeps an even gap between stacked drawer fronts while you install them. |
| [T panel bracket](t-panel-bracket/) | Holds a shelf against the middle of a panel in a T joint and guides the drill into the shelf edge. |

## Layout

Each project lives in its own folder and is self-contained:

```
project-name/
├── README.md
├── project_name.scad
├── project_name.json   # Customizer presets (optional, same name as the .scad)
├── stl/                # exports, ignored by git
├── photos/             # optional
├── makerworld/         # listing images and notes (optional)
└── tools/              # project scripts (optional)
```

## License

MIT, see [LICENSE](LICENSE).
