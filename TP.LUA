-- TP Save System with Clean GUI (LocalScript)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- ===== スロット =====
local slots = {}
local currentSlot = 1
for i = 1,5 do slots[i] = nil end

-- ===== GUI =====
local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromScale(0.32, 0.18)
frame.Position = UDim2.fromScale(0.34, 0.78)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.BackgroundTransparency = 0.2
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0.08, 0)
corner.Parent = frame

-- タイトル
local title = Instance.new("TextLabel")
title.Size = UDim2.fromScale(1, 0.25)
title.BackgroundTransparency = 1
title.Text = "Teleport Manager"
title.TextScaled = true
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- スロット表示
local slotLabel = Instance.new("TextLabel")
slotLabel.Position = UDim2.fromScale(0, 0.3)
slotLabel.Size = UDim2.fromScale(1, 0.25)
slotLabel.BackgroundTransparency = 1
slotLabel.TextScaled = true
slotLabel.Font = Enum.Font.Gotham
slotLabel.TextColor3 = Color3.fromRGB(0,200,255)
slotLabel.Text = "Current Slot: 1"
slotLabel.Parent = frame

-- 状態表示
local status = Instance.new("TextLabel")
status.Position = UDim2.fromScale(0, 0.55)
status.Size = UDim2.fromScale(1, 0.2)
status.BackgroundTransparency = 1
status.TextScaled = true
status.Font = Enum.Font.Gotham
status.TextColor3 = Color3.fromRGB(200,200,200)
status.Text = "Z:Save  G:TP  F:Cursor"
status.Parent = frame

-- 操作説明
local hint = Instance.new("TextLabel")
hint.Position = UDim2.fromScale(0, 0.75)
hint.Size = UDim2.fromScale(1, 0.2)
hint.BackgroundTransparency = 1
hint.TextScaled = true
hint.Font = Enum.Font.Gotham
hint.TextColor3 = Color3.fromRGB(150,150,150)
hint.Text = "1-5: Change Slot"
hint.Parent = frame

-- ===== キャラ取得 =====
local function getChar()
	return player.Character or player.CharacterAdded:Wait()
end

-- ===== 表示更新 =====
local function updateStatus(msg)
	slotLabel.Text = "Current Slot: "..currentSlot
	status.Text = msg or "Z:Save  G:TP  F:Cursor"
end

-- ===== 入力 =====
UserInputService.InputBegan:Connect(function(input, gpe)
	if gpe then return end

	-- スロット切替
	if input.KeyCode.Value >= Enum.KeyCode.One.Value
	and input.KeyCode.Value <= Enum.KeyCode.Five.Value then
		currentSlot = input.KeyCode.Value - Enum.KeyCode.One.Value + 1
		updateStatus()
	end

	-- 保存
	if input.KeyCode == Enum.KeyCode.Z then
		slots[currentSlot] = getChar():GetPivot()
		updateStatus("Saved Slot "..currentSlot)
	end

	-- TP
	if input.KeyCode == Enum.KeyCode.G then
		if slots[currentSlot] then
			getChar():PivotTo(slots[currentSlot])
			updateStatus("Teleported Slot "..currentSlot)
		else
			updateStatus("Slot "..currentSlot.." is empty")
		end
	end

	-- カーソルTP
	if input.KeyCode == Enum.KeyCode.F then
		if mouse.Hit then
			getChar():PivotTo(mouse.Hit + Vector3.new(0,3,0))
			updateStatus("Cursor Teleport")
		end
	end
end)
