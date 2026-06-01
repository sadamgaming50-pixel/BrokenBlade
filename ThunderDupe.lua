-- =============================================
-- Broken Blade Thunder Dupe Script
-- Created for Delta Executor
-- =============================================

local player = game.Players.LocalPlayer

print("🌀 Broken Blade Thunder Dupe Script Loaded!")

local function DupeThunder(amount)
    amount = amount or 5
    
    for i = 1, amount do
        local success = false
        
        -- Cari Thunder di inventory
        for _, container in pairs({player.Backpack, player.PlayerGui, player.StarterGear}) do
            if container then
                for _, item in pairs(container:GetDescendants()) do
                    if item.Name == "Thunder" or 
                       (item:FindFirstChild("DisplayName") and item.DisplayName.Value == "Thunder") or
                       (item:FindFirstChild("Element") and item.Element.Value == "Thunder") then
                        
                        local clone = item:Clone()
                        clone.Parent = player.Backpack
                        success = true
                        print("✅ Thunder berhasil didupe! [" .. i .. "/" .. amount .. "]")
                        break
                    end
                end
            end
            if success then break end
        end
        
        if not success then
            print("❌ Thunder tidak ditemukan di inventory!")
            return
        end
        
        wait(1.3) -- Anti detect delay
    end
end

-- ================== GUI ==================
local sg = Instance.new("ScreenGui")
sg.Name = "ThunderDupe"
sg.ResetOnSpawn = false
sg.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 340, 0, 240)
frame.Position = UDim2.new(0.35, 0, 0.25, 0)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
frame.BorderSizePixel = 0
frame.Parent = sg

local title = Instance.new("TextLabel")
title.Text = "🌀 THUNDER DUPE"
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundColor3 = Color3.fromRGB(0, 110, 220)
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.Parent = frame

local amountBox = Instance.new("TextBox")
amountBox.PlaceholderText = "Masukkan jumlah dupe (contoh: 10)"
amountBox.Size = UDim2.new(1, -20, 0, 40)
amountBox.Position = UDim2.new(0, 10, 0, 65)
amountBox.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
amountBox.TextColor3 = Color3.new(1,1,1)
amountBox.Parent = frame

local dupeButton = Instance.new("TextButton")
dupeButton.Text = "DUPE THUNDER SEKARANG"
dupeButton.Size = UDim2.new(1, -20, 0, 55)
dupeButton.Position = UDim2.new(0, 10, 0, 120)
dupeButton.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
dupeButton.TextColor3 = Color3.new(1,1,1)
dupeButton.Font = Enum.Font.GothamBold
dupeButton.TextSize = 16
dupeButton.Parent = frame

dupeButton.MouseButton1Click:Connect(function()
    local qty = tonumber(amountBox.Text)
