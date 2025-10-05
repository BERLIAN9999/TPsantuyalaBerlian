--// GUI Setup
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Buat ScreenGui
local screenGui = Instance.new("ScreenGui", PlayerGui)
screenGui.Name = "KINGBERLIAN_GUI"

-- Buat Frame utama
local frame = Instance.new("Frame", screenGui)
frame.Size = UDim2.new(0, 300, 0, 100)
frame.Position = UDim2.new(0.5, -150, 0, 50)
frame.BackgroundColor3 = Color3.fromRGB(0,0,0)
frame.BackgroundTransparency = 0.2
frame.Active = true
frame.Draggable = true

-- Judul
local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,30)
title.Position = UDim2.new(0,0,0,0)
title.Text = "👑KING BERLIAN👑"
title.TextColor3 = Color3.fromRGB(0, 170, 255)
title.BackgroundTransparency = 1
title.Font = Enum.Font.SourceSansBold
title.TextScaled = true

-- Tombol On/Off
local toggleBtn = Instance.new("TextButton", frame)
toggleBtn.Size = UDim2.new(0, 150, 0, 50)
toggleBtn.Position = UDim2.new(0.5, -75, 0, 40)
toggleBtn.Text = "Muncak Santuy: OFF"
toggleBtn.BackgroundColor3 = Color3.fromRGB(0,0,0)
toggleBtn.TextColor3 = Color3.fromRGB(0, 170, 255)
toggleBtn.Font = Enum.Font.SourceSansBold
toggleBtn.TextScaled = true

-- Daftar checkpoint
local checkpoints = {
    Vector3.new(199, 9, 128),
    Vector3.new(228, 128, -212),
    Vector3.new(230, 145, -563),
    Vector3.new(339, 131, -988),
    Vector3.new(393, 118, -1415),
    Vector3.new(346, 189, -2695),
    Vector3.new(351, 242, -3066),
    Vector3.new(-3, 258, -3430),
    Vector3.new(54, 372, -3834),
    Vector3.new(-348, 504, -4968),
    Vector3.new(-839, 505, -4985),
    Vector3.new(-828, 567, -5726),
    Vector3.new(-831, 573, -6427),
    Vector3.new(-289, 654, -6804),
    Vector3.new(675, 736, -7249),
    Vector3.new(711, 774, -7437)
}

local basecamp = Vector3.new(199, 9, 128)
local running = false

-- Fungsi buat efek kilatan biru
local function createBlueFlash(pos)
    local part = Instance.new("Part")
    part.Size = Vector3.new(5,5,5)
    part.Anchored = true
    part.CanCollide = false
    part.Transparency = 0.5
    part.CFrame = CFrame.new(pos)
    part.Color = Color3.fromRGB(0, 170, 255)
    part.Parent = workspace

    local particle = Instance.new("ParticleEmitter", part)
    particle.Texture = "rbxassetid://243660364" -- efek glow bulat
    particle.Lifetime = NumberRange.new(0.3)
    particle.Speed = NumberRange.new(0)
    particle.Rate = 200
    particle.Size = NumberSequence.new(3)
    particle.Color = ColorSequence.new(Color3.fromRGB(0, 170, 255))
    particle.EmissionDirection = Enum.NormalId.Top
    particle.LightInfluence = 1

    -- Hapus part setelah efek
    game:GetService("Debris"):AddItem(part, 0.5)
end

-- Fungsi teleport dengan efek
local function teleportTo(pos)
    local character = LocalPlayer.Character
    if character and character:FindFirstChild("HumanoidRootPart") then
        local hrp = character.HumanoidRootPart
        hrp.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
        wait(0.05)
        hrp.CFrame = CFrame.new(pos)
        createBlueFlash(pos)
    end
end

-- Fungsi utama loop teleport
local function startTeleport()
    running = true
    toggleBtn.Text = "Muncak Santuy: ON"
    spawn(function()
        while running do
            -- Naik ke puncak
            for i, pos in ipairs(checkpoints) do
                teleportTo(pos)
                wait(1) -- diam 1 detik di checkpoint
            end

            -- Puncak: pastikan nyentuh lantai
            local puncak = checkpoints[#checkpoints]
            teleportTo(puncak + Vector3.new(0,1,0))
            wait(0.05)
            teleportTo(puncak)
            wait(1) -- diam 1 detik sebelum turun

            -- Turun ke basecamp langsung
            teleportTo(basecamp)
            wait(1) -- diam 1 detik di basecamp
        end
    end)
end

-- Tombol toggle
toggleBtn.MouseButton1Click:Connect(function()
    if running then
        running = false
        toggleBtn.Text = "Muncak Santuy: OFF"
    else
        startTeleport()
    end
end)
