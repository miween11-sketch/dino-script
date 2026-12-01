local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local Settings = {
    InfStamina = false,
    InfOxygen = false,
    AutoFarm = false,
    ESP = false
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DinoCustomHub"
ScreenGui.ResetOnSpawn = false
pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 240, 0, 290)
MainFrame.Position = UDim2.new(0.05, 0, 0.25, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 30, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 0, 35)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Dino Hub (ไม่มีคีย์)"
Title.TextColor3 = Color3.fromRGB(100, 255, 120)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 30, 0, 30)
ToggleBtn.Position = UDim2.new(1, -35, 0, 2)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(40, 50, 40)
ToggleBtn.Text = "-"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 18
ToggleBtn.Parent = MainFrame
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 6)

local Container = Instance.new("Frame")
Container.Size = UDim2.new(1, -20, 1, -45)
Container.Position = UDim2.new(0, 10, 0, 40)
Container.BackgroundTransparency = 1
Container.Parent = MainFrame

local UIList = Instance.new("UIListLayout", Container)
UIList.Padding = UDim.new(0, 8)

local minimized = false
ToggleBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Container.Visible = not minimized
    MainFrame.Size = minimized and UDim2.new(0, 240, 0, 35) or UDim2.new(0, 240, 0, 290)
    ToggleBtn.Text = minimized and "+" or "-"
end)

local function CreateToggle(text, settingKey)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 42)
    btn.BackgroundColor3 = Color3.fromRGB(45, 50, 45)
    btn.Text = text .. " : ปิด"
    btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 14
    btn.Parent = Container
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    btn.MouseButton1Click:Connect(function()
        Settings[settingKey] = not Settings[settingKey]
        if Settings[settingKey] then
            btn.Text = text .. " : เปิด"
            btn.BackgroundColor3 = Color3.fromRGB(40, 130, 60)
        else
            btn.Text = text .. " : ปิด"
            btn.BackgroundColor3 = Color3.fromRGB(45, 50, 45)
        end
    end)
end

CreateToggle("สตามิน่าไม่จำกัด", "InfStamina")
CreateToggle("ออกซิเจนไม่จำกัด", "InfOxygen")
CreateToggle("ฟาร์มอาหาร/เติบโตอัตโนมัติ", "AutoFarm")
CreateToggle("มองผู้เล่น (ESP)", "ESP")

RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if not char then return end

    for _, obj in ipairs(char:GetDescendants()) do
        if obj:IsA("NumberValue") or obj:IsA("IntValue") then
            local name = obj.Name:lower()
            if Settings.InfStamina and name:find("stamina") then
                obj.Value = 100
            end
            if Settings.InfOxygen and (name:find("oxygen") or name:find("breath") or name:find("air")) then
                obj.Value = 100
            end
        end
    end

    for _, obj in ipairs(LocalPlayer:GetDescendants()) do
        if obj:IsA("NumberValue") or
        
