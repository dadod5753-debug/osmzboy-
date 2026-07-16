-- ==================== [ OSMZBOY AUTO FARM GUI ] ====================
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")

-- إنشاء الواجهة على شاشة الجوال
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local TitleLabel = Instance.new("TextLabel")
local ToggleButton = Instance.new("TextButton")

ScreenGui.Name = "OsmzboyFarmGui"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

-- تصميم الإطار الرئيسي للواجهة
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(255, 0, 0)
MainFrame.Position = UDim2.new(0.05, 0, 0.4, 0) -- مكانها يسار الشاشة ومناسب للجوال
MainFrame.Size = UDim2.new(0, 160, 0, 100)
MainFrame.Active = true
MainFrame.Draggable = true -- تقدر تسحبها وتحركها بيدك في أي مكان بالشاشة

-- عنوان الواجهة باسمك
TitleLabel.Name = "TitleLabel"
TitleLabel.Parent = MainFrame
TitleLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
TitleLabel.Size = UDim2.new(1, 0, 0.4, 0)
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.Text = "OSMZBOY FARM"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 18

-- زر التشغيل والإيقاف
ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = MainFrame
ToggleButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0) -- يبدأ باللون الأحمر (مغلق)
ToggleButton.Position = UDim2.new(0.05, 0, 0.45, 0)
ToggleButton.Size = UDim2.new(0.9, 0, 0.45, 0)
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.Text = "OFF"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 20

-- متغيرات التحكم والسرعة الخارقة
_G.SafeAutoFarm = false
local farmDelay = 0.001 -- سرعة فائقة جداً (أقل من لمح البصر)

-- دالة التجميع السريع جداً
local function startFarming()
    task.spawn(function()
        while _G.SafeAutoFarm do
            task.wait(farmDelay) -- بدون انتظار تقريباً لسرعة جنونية
            pcall(function()
                local character = LocalPlayer.Character
                local hrp = character and character:FindFirstChild("HumanoidRootPart")
                local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                
                if hrp and humanoid and humanoid.Health > 0 then
                    local closestBall = nil
                    local shortestDistance = 5000

                    -- البحث الخاطف عن الكور
                    for _, object in pairs(Workspace:GetDescendants()) do
                        if object:IsA("BasePart") and (object.Name == "Ball" or object.Name:lower():find("ball")) then
                            local distance = (hrp.Position - object.Position).Magnitude
                            if distance < shortestDistance and distance > 4 then
                                closestBall = object
                                shortestDistance = distance
                            end
                        end
                    end
                    
                    -- انتقال فوري وآمن
                    if closestBall then
                        hrp.CFrame = closestBall.CFrame + Vector3.new(0, 2.5, 0)
                        hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                        hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                    end
                end
            end)
        end
    end)
end

-- برمجة زر التشغيل والإيقاف عند الضغط عليه
ToggleButton.MouseButton1Click:Connect(function()
    _G.SafeAutoFarm = not _G.SafeAutoFarm
    if _G.SafeAutoFarm then
        ToggleButton.Text = "ON"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0) -- يتحول للأخضر عند التشغيل
        startFarming()
    else
        ToggleButton.Text = "OFF"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0) -- يرجع للأحمر عند الإيقاف
    end
end)

print("--- OSMZBOY GUI LOADED SUCCESSFULY ---")
