LiteUI

A lightweight, modular Roblox UI library written in Luau.

LiteUI is designed primarily for debugging, testing, and development purposes. It provides a simple, standalone UI layer that can be imported into other scripts without mixing interface code with your actual script logic.

Quick Start

Load LiteUI directly from GitHub using:

lua
local lui = loadstring(game:HttpGet("https://raw.githubusercontent.com/rehpweb/LiteUI/main/src/main.lua"))()


Create your first window:

lua
local Window = lui.Window("My Debug Menu")

Design Philosophy
Keep UI Separate From Logic.

LiteUI is designed to function as an independent UI module rather than becoming part of your script's core functionality.

The main goal is to keep debugging interfaces separate from the actual implementation.

Separation of Concerns – Keep UI-related code separate from your actual script logic.
Easier Debugging – Test features, inspect values, and interact with your scripts through an independent interface.
Easier Troubleshooting – If something goes wrong, it should be easier to determine whether the issue originates from LiteUI or your actual code.
Independent Development – Modify, replace, or remove the UI without having to rewrite your core functionality.
Minimal Integration – Import LiteUI and create your interface without building UI components manually.

LiteUI is not intended to handle your script's core functionality. It is intended to provide a separate layer for debugging and interaction.

The idea is simple: if something breaks, you should be able to distinguish a UI issue from an issue with your actual code logic.

Features
Lightweight implementation.
Modular ModuleScript-style structure.
Draggable windows.
Customizable toggle keybinds.
Buttons with callback support.
Checkboxes with automatic state tracking.
Text inputs with live updates.
Labels for displaying information.
Minimize and expand support.
Protected callback execution.
Automatic event connection cleanup.
Shared flags table.
Window destruction support.
Installation
GitHub Loader

Use this loader at the beginning of your script:

lua
local lui = loadstring(game:HttpGet("https://raw.githubusercontent.com/rehpweb/LiteUI/main/src/main.lua"))()


This retrieves the raw Lua source from GitHub, executes it, and assigns the returned LiteUI module table to lui.

ModuleScript Installation

Alternatively, place main.lua inside a Roblox ModuleScript and import it:

lua
local lui = require(game.ReplicatedStorage.LiteUI)


LiteUI returns its library table using return LiteUI, making it compatible with Roblox's ModuleScript structure.

Note: The GitHub loader requires an environment that supports HTTP requests and loadstring. Standard Roblox LocalScripts do not support this loading method.

Usage
Creating a Window
lua
local Window = lui.Window("My Debug Menu", Enum.KeyCode.RightControl)


Arguments:

Argument	Description
titleText	The window title.
toggleKey	Optional keybind to show or hide the window.

The toggle key is optional.

Labels

Display information inside your window.

lua
Window.Label("Welcome to LiteUI!")
Window.Label("Debug Information")

Buttons

Create buttons with callback functionality.

lua
Window.Button("Print Message", function()
    print("Button clicked!")
end)


The callback executes when the button is activated.

Checkboxes

Create toggleable options.

lua
Window.Check("Enable Feature", false, function(value)
    print("Feature enabled:", value)
end)


Arguments:

Argument	Description
text	Checkbox name.
default	Initial boolean state.
fn	Callback receiving the updated boolean.
Text Inputs

Create text input fields.

lua
Window.Input("Username", "Guest", function(value)
    print("Username:", value)
end)


Arguments:

Argument	Description
placeholder	Input placeholder and flag name.
default	Initial input value.
fn	Callback receiving the updated string.

The callback runs whenever the text changes.

Flags System

LiteUI automatically stores checkbox and input values inside Window.Flags.

This allows you to access UI values from your other code without needing to manually manage their state.

lua
Window.Check("Auto Farm", false)
Window.Input("
