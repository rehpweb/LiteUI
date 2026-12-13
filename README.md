# LiteUI

**A lightweight, modular Roblox UI library written in Luau.**

LiteUI is designed primarily for debugging, testing, and development purposes. It provides a simple, standalone UI layer that can be imported into other scripts without mixing interface code with your actual script logic.

## Quick Start

Load LiteUI directly from GitHub:

    local lui = loadstring(game:HttpGet("https://raw.githubusercontent.com/rehpweb/LiteUI/main/src/main.lua"))()

    local Window = lui.Window("My Debug Menu")

## Design Philosophy

### Keep UI Separate From Logic

LiteUI is designed to function as an independent UI module rather than becoming part of your script's core functionality.

The main goal is to keep debugging interfaces separate from the actual implementation.

- **Separation of Concerns:** Keep UI-related code separate from your actual script logic.
- **Easier Debugging:** Test features, inspect values, and interact with your scripts through an independent interface.
- **Easier Troubleshooting:** If something goes wrong, it should be easier to determine whether the issue originates from LiteUI or your actual code.
- **Independent Development:** Modify, replace, or remove the UI without having to rewrite your core functionality.
- **Minimal Integration:** Import LiteUI and create your interface without building UI components manually.

LiteUI is not intended to handle your script's core functionality. It provides a separate layer for debugging and interaction.

The idea is simple: **if something breaks, you should be able to distinguish a UI issue from an issue with your actual code logic.**

## Features

- Lightweight implementation.
- Modular ModuleScript-style structure.
- Draggable windows.
- Customizable toggle keybinds.
- Buttons with callback support.
- Checkboxes with automatic state tracking.
- Text inputs with live updates.
- Labels for displaying information.
- Minimize and expand support.
- Protected callback execution.
- Automatic event connection cleanup.
- Shared flags table.
- Window destruction support.

## Installation

### GitHub Loader

Use this loader at the beginning of your script:

    local lui = loadstring(game:HttpGet("https://raw.githubusercontent.com/rehpweb/LiteUI/main/src/main.lua"))()

This retrieves the raw Lua source from GitHub, executes it, and assigns the returned LiteUI module table to `lui`.

### ModuleScript Installation

Alternatively, place `main.lua` inside a Roblox ModuleScript and import it:

    local lui = require(game.ReplicatedStorage.LiteUI)

LiteUI returns its library table using `return LiteUI`, making it compatible with Roblox's ModuleScript structure.

> **Note:** The GitHub loader requires an environment that supports HTTP requests and `loadstring`. Standard Roblox LocalScripts do not support this loading method.

## Usage

### Creating a Window

Create a window using `lui.Window()`.

    local Window = lui.Window("My Debug Menu", Enum.KeyCode.RightControl)

| Argument | Description |
|---|---|
| `titleText` | The window title. |
| `toggleKey` | Optional keybind to show or hide the window. |

The toggle key is optional.

### Labels

Use `Window.Label()` to display information inside your window.

    Window.Label("Welcome to LiteUI!")
    Window.Label("Debug Information")

### Buttons

Use `Window.Button()` to create buttons with callback functionality.

    Window.Button("Print Message", function()
        print("Button clicked!")
    end)

The callback executes when the button is activated.

### Checkboxes

Use `Window.Check()` to create toggleable options.

    Window.Check("Enable Feature", false, function(value)
        print("Feature enabled:", value)
    end)

| Argument | Description |
|---|---|
| `text` | Checkbox name. |
| `default` | Initial boolean state. |
| `fn` | Callback receiving the updated boolean. |

### Text Inputs

Use `Window.Input()` to create text input fields.

    Window.Input("Username", "Guest", function(value)
        print("Username:", value)
    end)

| Argument | Description |
|---|---|
| `placeholder` | Input placeholder and flag name. |
| `default` | Initial input value. |
| `fn` | Callback receiving the updated string. |

The callback runs whenever the text changes.

## Flags System

LiteUI automatically stores checkbox and input values inside `Window.Flags`.

This allows you to access UI values from your other code without needing to manually manage their state.

    Window.Check("Auto Farm", false)
    Window.Input("Player Name", "Guest")

    print(Window.Flags["Auto Farm"])
    print(Window.Flags["Player Name"])

**Value types:**

- Checkboxes store boolean values.
- Inputs store string values.

Flag names are based on the checkbox text or input placeholder.

## Window Management

### Destroy

Use `Window.Destroy()` to remove the window.

    Window.Destroy()

This destroys the window, disconnects tracked event connections, and removes its ScreenGui.

### IsOpen

Use `Window.IsOpen()` to check whether the window has been destroyed.

    print(Window.IsOpen())

Returns:

- `true` if the window has not been destroyed.
- `false` if the window has been destroyed.

## Complete Example

The following example demonstrates how to create a window and use all the available components.

    local lui = loadstring(game:HttpGet("https://raw.githubusercontent.com/rehpweb/LiteUI/main/src/main.lua"))()

    local Window = lui.Window("LiteUI Debug Menu", Enum.KeyCode.RightControl)

    Window.Label("Welcome to LiteUI")
    Window.Label("Debug Controls")

    Window.Button("Print Message", function()
        print("Hello from LiteUI!")
    end)

    Window.Check("Enable Feature", false, function(value)
        print("Feature enabled:", value)
    end)

    Window.Input("Username", "Guest", function(value)
        print("Username:", value)
    end)

    Window.Button("Destroy UI", function()
        Window.Destroy()
    end)

## API Reference

| Function | Description |
|---|---|
| `lui.Window(title, key)` | Creates a new window. |
| `Window.Label(text)` | Adds a text label. |
| `Window.Button(text, fn)` | Adds a button with a callback. |
| `Window.Check(text, default, fn)` | Adds a checkbox. |
| `Window.Input(placeholder, default, fn)` | Adds a text input. |
| `Window.Destroy()` | Destroys the window. |
| `Window.IsOpen()` | Checks whether the window has been destroyed. |
| `Window.Flags` | Stores checkbox and input values. |

## Requirements

- Roblox.
- Luau.
- Client-side execution context.
- Access to the player's `PlayerGui`.
- For GitHub loading: an environment supporting `game:HttpGet` and `loadstring`.

## Important Notes

LiteUI is intended to be a standalone UI and debugging library.

It should not be responsible for your script's core functionality. Keep actual logic separate and use LiteUI to interact with, test, and debug that logic.

Protected callbacks help prevent callback errors from directly interrupting the UI flow, but they do not guarantee complete error isolation.

## License

See the repository's LICENSE file for usage and distribution permissions.

---

**LiteUI — Keep your interface separate. Keep your logic clean. Debug independently.**
