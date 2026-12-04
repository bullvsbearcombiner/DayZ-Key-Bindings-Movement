# DayZ Movement & Combat Control Macro

An AutoHotkey v2 script designed to improve movement and combat control in **DayZ**, featuring forced sprint automation, persistent leaning controls, manual directional switching, and automatic input management.

The script combines movement automation with combat-oriented controls while providing multiple safety mechanisms to prevent stuck keys and unintended inputs.

## Features

### 1. Automatic Sprint System
- Maintains forward movement (`W`) while sprint mode is enabled.
- Automatically holds `Left Shift` to maintain sprinting.
- Uses a continuous timer to reinforce key states.
- Allows sprinting to be paused independently without stopping forward movement.
- Automatically stops sprinting when the `S` key is pressed.

### 2. Combat Mode – Directional Leaning

The combat mode provides persistent directional leaning using the `Q` and `E` keys.

**Automatic Combat Mode:**
- Press the Right Mouse Button (`RButton`) to unlock combat mode.
- Once unlocked, pressing `A` activates left leaning (`Q`).
- Pressing `D` activates right leaning (`E`).
- The script automatically releases the opposite leaning key before activating the new direction.
- Repeated Right Mouse Button clicks do not unnecessarily reactivate the unlock sequence.

**Manual Combat Mode:**
- Press `Q` to activate left leaning.
- Press `E` to activate right leaning.
- Pressing the currently active direction again releases the key and returns to the centered position.
- Switching between `Q` and `E` automatically releases the previous direction.
- Manual mode overrides automatic `A` and `D` directional controls until combat mode is reset.

### 3. Combat Mode Activation and Timeout
- Combat mode is initially locked.
- Right Mouse Button unlocks automatic combat controls.
- `F1` manually toggles combat mode on or off.
- Combat mode automatically resets after **5 minutes of inactivity timeout**.
- When the timeout expires, both leaning keys are released.
- Manual directional activation also refreshes the timeout.

### 4. Global Reset System

Several keys provide an immediate reset of the macro's internal states:

- `ESC` – Resets all movement and combat controls.
- `Left Windows` – Resets all controls.
- `Right Windows` – Resets all controls.
- `Numpad Minus` – Disables the macro and resets all states.
- `Minus (-)` – Disables the macro and resets all states.

The reset system releases all controlled keys and disables active timers.

### 5. Safety and Input Protection

The script includes several mechanisms designed to prevent unintended keyboard inputs:

- **Game Window Restriction:** All hotkeys operate only while `DayZ_x64.exe` is the active window.
- **Automatic Key Release:** All controlled keys are released when the script exits or reloads.
- **Pause Protection:** Pressing `Pause` resets the macro and pauses script execution.
- **Emergency Suspension:** `Ctrl + Alt + S` resets all states and suspends the script.
- **State Reset:** Prevents conflicting movement and combat states.
- **Timer Management:** Stops active timers whenever the corresponding functionality is disabled.

## Controls

| Key | Function |
|---|---|
| `Numpad +` | Enable macro and activate automatic sprint |
| `+` | Enable macro and activate automatic sprint |
| `Numpad -` | Disable macro and reset everything |
| `-` | Disable macro and reset everything |
| `W` | Forward movement (maintained during sprint mode) |
| `S` | Stop automatic sprint |
| `Left Shift` | Sprint pause/control |
| `RButton` | Unlock automatic combat mode |
| `A` | Activate left lean (`Q`) |
| `D` | Activate right lean (`E`) |
| `Q` | Manually activate/toggle left lean |
| `E` | Manually activate/toggle right lean |
| `F1` | Toggle combat mode |
| `Tab` | Reset combat mode and release leaning keys |
| `Left Shift / Right Shift` | Reset combat mode and release leaning keys |
| `ESC` | Complete macro reset |
| `Left / Right Windows` | Complete macro reset |
| `Pause` | Reset and pause script |
| `Ctrl + Alt + S` | Reset and suspend script |

## Installation

1. Install [AutoHotkey v2](https://www.autohotkey.com/).
2. Download or clone this repository.
3. Save the script with the `.ahk` extension.
4. Run the script using AutoHotkey v2.
5. Open DayZ and make sure its window is active.
6. Press `Numpad +` or `+` to enable the macro.

## Important Notes and Potential Issues

**Persistent Leaning Behavior:**

The macro uses simulated key inputs to maintain directional leaning. This can interfere with certain in-game interactions, especially building and construction activities.

For example, persistent leaning animations may prevent some construction interactions from working correctly.

If this happens:
- Cancel the current leaning animation.
- Return to the centered position using `Q` or `E`.
- Alternatively, disable the macro temporarily.

**Vehicle Driving:**

Be careful when driving vehicles.

The `Q` and `E` keys may affect vehicle steering, drifting, or directional control. Since the macro can maintain these inputs, this behavior may interfere with normal vehicle handling.

Before entering or driving a vehicle, make sure directional leaning is disabled and the character is returned to the neutral position.

Other unexpected interactions may also occur depending on the game situation. Always pay attention to the active macro state.

## Technical Information

- **Language:** AutoHotkey v2
- **Game:** DayZ
- **Target Process:** `DayZ_x64.exe`
- **Input Method:** Simulated keyboard events
- **Execution Model:** Event-driven hotkeys and timer-based input reinforcement
- **Combat Timeout:** 300 seconds
- **Sprint Reinforcement Interval:** 50 milliseconds

## Disclaimer

This script is an independent keyboard automation project created to customize movement and combat controls in DayZ.

It is not affiliated with, endorsed by, or officially supported by Bohemia Interactive.

Use responsibly and be aware that simulated keyboard inputs may interact differently with certain game mechanics.
