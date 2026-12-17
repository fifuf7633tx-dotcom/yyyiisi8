# Punjabi Hero 3D — Godot Starter Project

An original 3D mobile adventure prototype with a Punjabi-inspired hero look. This is **not** the original Punjabi Hero game or its source code; it is a clean starter project that can be expanded.

## Included
- Godot 4 project
- Third-person-style follow camera
- Primitive 3D hero (turban-inspired look)
- Small village-style test area
- 12 collectible coins and score UI
- Keyboard controls and on-screen touch buttons
- GitHub Actions workflow to export an Android APK

## Run locally
1. Install Godot 4.3 or newer.
2. Import `project.godot`.
3. Press **F6** or **F5** to run the project.

### Controls
- W/A/S/D: move
- Space: jump
- On-screen buttons: touch movement and jump

## Android export
Install Android export templates in Godot and configure Android SDK/JDK paths in Editor Settings. Set up an Android export preset named `Android` in `export_presets.cfg` before using the workflow. The workflow expects the preset to exist and the required Android SDK environment to be available on the GitHub runner.

## Next development milestones
- Replace primitive hero with an original rigged GLB character
- Add walk/run/idle/jump animations
- Add mission system, NPCs, sound, menus, save data
- Add optimized touch joystick and camera swipe controls
- Add Android performance settings and device testing

## License
MIT — see `LICENSE`.
