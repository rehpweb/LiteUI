--!strict
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local LiteUI = {}

local function safe(fn: any, ...: any)
	if type(fn) == "function" then
		task.spawn(xpcall, fn, warn, ...)
	end
end

local function make(class: string, props: { [string]: any }, parent: Instance?): any
	local inst = Instance.new(class)
	for k, v in pairs(props) do
		(inst :: any)[k] = v
	end
	inst.Parent = parent
	return inst
end

function LiteUI.Window(titleText: string?, toggleKey: Enum.KeyCode?)
	local pg = Players.LocalPlayer:WaitForChild("PlayerGui")
	local titleStr = tostring(titleText or "LiteUI")
	local guiName = "LiteUI_" .. titleStr

	for _, old in ipairs(pg:GetChildren()) do
		if old:IsA("ScreenGui") and old.Name == guiName then
			old:Destroy()
		end
	end

	local gui = make("ScreenGui", { Name = guiName, ResetOnSpawn = false, DisplayOrder = 100 }, pg)
	local frame = make("Frame", {
		Size = UDim2.fromOffset(220, 36),
		Position = UDim2.new(0, 20, 0.5, -80),
		BackgroundColor3 = Color3.fromRGB(24, 24, 28),
		BorderSizePixel = 0,
		AutomaticSize = Enum.AutomaticSize.Y,
	}, gui)
	make("UICorner", { CornerRadius = UDim.new(0, 6) }, frame)
	make("UIListLayout", { Padding = UDim.new(0, 6), HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder }, frame)
	local pad = make("UIPadding", { PaddingBottom = UDim.new(0, 8) }, frame)

	pcall(function()
		make("UIDragDetector", {}, frame)
	end)

	local header = make("Frame", { Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = Color3.fromRGB(16, 16, 20), BorderSizePixel = 0, LayoutOrder = 0 }, frame)
	make("TextLabel", {
		Size = UDim2.new(1, -56, 1, 0),
		Position = UDim2.fromOffset(8, 0),
		BackgroundTransparency = 1,
		TextColor3 = Color3.new(1, 1, 1),
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = titleStr,
	}, header)

	local minBtn = make("TextButton", { Size = UDim2.fromOffset(26, 28), Position = UDim2.new(1, -54, 0, 0), BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(190, 190, 190), Font = Enum.Font.GothamBold, TextSize = 14, Text = "—" }, header)
	local closeBtn = make("TextButton", { Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -28, 0, 0), BackgroundColor3 = Color3.fromRGB(185, 52, 52), BorderSizePixel = 0, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 12, Text = "X" }, header)

	local dead, collapsed, order = false, false, 0
	local items, conns, flags = {}, {}, {}
	local win = { Flags = flags }

	local function track(c: RBXScriptConnection)
		table.insert(conns, c)
		return c
	end

	local function mount(obj: GuiObject)
		order += 1
		obj.LayoutOrder = order
		obj.Visible = not collapsed
		obj.Parent = frame
		table.insert(items, obj)
	end

	function win.Destroy()
		if dead then return end
		dead = true
		for _, c in ipairs(conns) do
			if c.Connected then c:Disconnect() end
		end
		table.clear(conns)
		if gui.Parent then gui:Destroy() end
	end

	track(closeBtn.Activated:Connect(win.Destroy))
	track(gui.Destroying:Connect(win.Destroy))
	track(minBtn.Activated:Connect(function()
		collapsed = not collapsed
		minBtn.Text = collapsed and "+" or "—"
		pad.PaddingBottom = UDim.new(0, collapsed and 0 or 8)
		for _, item in ipairs(items) do item.Visible = not collapsed end
	end))

	if toggleKey then
		track(UIS.InputBegan:Connect(function(inp, gp)
			if not gp and inp.KeyCode == toggleKey and not dead then
				gui.Enabled = not gui.Enabled
			end
		end))
	end

	function win.Label(text: string?): TextLabel
		local lbl = make("TextLabel", { Size = UDim2.new(1, -16, 0, 18), BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(185, 185, 195), Font = Enum.Font.Gotham, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, Text = tostring(text or "") })
		mount(lbl)
		return lbl
	end

	function win.Button(text: string?, fn: (() -> ())?)
		local btn = make("TextButton", { Size = UDim2.new(1, -16, 0, 28), BackgroundColor3 = Color3.fromRGB(52, 122, 226), BorderSizePixel = 0, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamSemibold, TextSize = 13, Text = tostring(text or "Button") })
		make("UICorner", { CornerRadius = UDim.new(0, 4) }, btn)
		mount(btn)
		track(btn.Activated:Connect(function() safe(fn) end))
		return win
	end

	function win.Check(text: string?, default: boolean?, fn: ((boolean) -> ())?)
		local key = tostring(text or "Option")
		flags[key] = default == true
		local btn = make("TextButton", { Size = UDim2.new(1, -16, 0, 28), BackgroundColor3 = Color3.fromRGB(36, 36, 44), BorderSizePixel = 0, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.Gotham, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left })
		make("UICorner", { CornerRadius = UDim.new(0, 4) }, btn)
		make("UIPadding", { PaddingLeft = UDim.new(0, 8) }, btn)
		local function refresh() btn.Text = (flags[key] and "[✓] " or "[  ] ") .. key end
		refresh()
		mount(btn)
		track(btn.Activated:Connect(function()
			flags[key] = not flags[key]
			refresh()
			safe(fn, flags[key])
		end))
		return win
	end

	function win.Input(placeholder: string?, default: any?, fn: ((string) -> ())?)
		local key = tostring(placeholder or "Input")
		flags[key] = tostring(default or "")
		local box = make("TextBox", { Size = UDim2.new(1, -16, 0, 28), BackgroundColor3 = Color3.fromRGB(36, 36, 44), BorderSizePixel = 0, TextColor3 = Color3.new(1, 1, 1), PlaceholderColor3 = Color3.fromRGB(130, 130, 140), PlaceholderText = key, Text = flags[key], ClearTextOnFocus = false, Font = Enum.Font.Gotham, TextSize = 12 })
		make("UICorner", { CornerRadius = UDim.new(0, 4) }, box)
		mount(box)
		track(box:GetPropertyChangedSignal("Text"):Connect(function()
			flags[key] = box.Text
			safe(fn, box.Text)
		end))
		return win
	end

	function win.IsOpen(): boolean
		return not dead
	end

	return win
end

return LiteUI
