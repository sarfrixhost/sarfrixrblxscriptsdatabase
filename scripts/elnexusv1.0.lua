
--[[
    EL NEXUS V1.0
    Rayfield Visual Customization
    For your own Roblox Studio experience

    Required:
    ReplicatedStorage
        └── Rayfield (ModuleScript)
]]

-- SERVICES

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- LOAD RAYFIELD MODULE

local RayfieldModule = ReplicatedStorage:WaitForChild("Rayfield")
local Rayfield = require(RayfieldModule)

-- SETTINGS

local Settings = {
    LowGraphics = false,
    FOV = 70,
    CrosshairEnabled = true,
    SelectedCrosshair = 1,
    VisualFilter = false,
    BloomEnabled = false
}

-- ORIGINAL LIGHTING

local OriginalLighting = {
    GlobalShadows = Lighting.GlobalShadows,
    EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
    EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
    Brightness = Lighting.Brightness
}

-- CROSSHAIR COLLECTION

local Crosshairs = {
    "119275216096557",
    "71493179147897",
    "86688079825902",
    "15974950018",
    "139043967356517",
    "83459708139255",
    "75064569369989",
    "11754490336",
    "11722368344",
    "11719595129",
    "6079707648",
    "11351620355",
    "11717813996",
    "100725607988102"
}

-- NEBULAZINO SKYBOX

local Nebulazino = {
    SkyboxRt = "rbxassetid://136820525270281",
    SkyboxUp = "rbxassetid://134492486617627",
    SkyboxDn = "rbxassetid://101411009101662",
    SkyboxLf = "rbxassetid://140245520152533",
    SkyboxFt = "rbxassetid://119035411934124",
    SkyboxBk = "rbxassetid://125120988017927"
}

-- SAVE ORIGINAL SKY

local OriginalSky = nil

for _, object in ipairs(Lighting:GetChildren()) do
    if object:IsA("Sky") then
        OriginalSky = object:Clone()
        break
    end
end

-- CROSSHAIR GUI

local CrosshairGui = Instance.new("ScreenGui")
CrosshairGui.Name = "ELNEXUS_Crosshair"
CrosshairGui.ResetOnSpawn = false
CrosshairGui.IgnoreGuiInset = true
CrosshairGui.Parent = PlayerGui

local CrosshairImage = Instance.new("ImageLabel")
CrosshairImage.Name = "Crosshair"
CrosshairImage.Size = UDim2.fromOffset(40, 40)
CrosshairImage.Position = UDim2.fromScale(0.5, 0.5)
CrosshairImage.AnchorPoint = Vector2.new(0.5, 0.5)
CrosshairImage.BackgroundTransparency = 1
CrosshairImage.Image = "rbxassetid://" .. Crosshairs[1]
CrosshairImage.Visible = true
CrosshairImage.Parent = CrosshairGui

-- VISUAL EFFECTS

local ColorFilter = Instance.new("ColorCorrectionEffect")
ColorFilter.Name = "ELNEXUS_ColorFilter"
ColorFilter.Enabled = false
ColorFilter.Saturation = 0.15
ColorFilter.Contrast = 0.08
ColorFilter.Parent = Lighting

local Bloom = Instance.new("BloomEffect")
Bloom.Name = "ELNEXUS_Bloom"
Bloom.Enabled = false
Bloom.Intensity = 0.25
Bloom.Size = 24
Bloom.Threshold = 1
Bloom.Parent = Lighting

-- SKYBOX APPLY

local function ApplyNebulazino()
    for _, object in ipairs(Lighting:GetChildren()) do
        if object:IsA("Sky") then
            object:Destroy()
        end
    end

    local sky = Instance.new("Sky")
    sky.Name = "ELNEXUS_Nebulazino"

    for property, asset in pairs(Nebulazino) do
        sky[property] = asset
    end

    sky.Parent = Lighting
end

local function ResetSkybox()
    for _, object in ipairs(Lighting:GetChildren()) do
        if object:IsA("Sky") then
            object:Destroy()
        end
    end

    if OriginalSky then
        OriginalSky:Clone().Parent = Lighting
    end
end

-- LOW GRAPHICS

local function SetLowGraphics(enabled)
    Settings.LowGraphics = enabled

    if enabled then
        Lighting.GlobalShadows = false
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        Bloom.Enabled = false
        ColorFilter.Enabled = false
    else
        Lighting.GlobalShadows = OriginalLighting.GlobalShadows
        Lighting.EnvironmentDiffuseScale =
            OriginalLighting.EnvironmentDiffuseScale
        Lighting.EnvironmentSpecularScale =
            OriginalLighting.EnvironmentSpecularScale

        Bloom.Enabled = Settings.BloomEnabled
        ColorFilter.Enabled = Settings.VisualFilter
    end
end

-- WINDOW

local Window = Rayfield:CreateWindow({
    Name = "EL NEXUS",
    LoadingTitle = "EL NEXUS",
    LoadingSubtitle = "Visual Customization Suite",

    ConfigurationSaving = {
        Enabled = false
    },

    KeySystem = false
})

-- HOME TAB

local Home = Window:CreateTab("Home")

Home:CreateSection("EL NEXUS")

Home:CreateParagraph({
    Title = "Welcome",
    Content = "Welcome to EL NEXUS. Your personal visual customization interface."
})

Home:CreateLabel("Version 1.0")
Home:CreateLabel("Rayfield Visual Edition")

Home:CreateButton({
    Name = "Show Welcome Notification",
    Callback = function()
        Rayfield:Notify({
            Title = "EL NEXUS",
            Content = "EL NEXUS is running successfully.",
            Duration = 4
        })
    end
})

-- GRAPHICS TAB

local Graphics = Window:CreateTab("Graphics")

Graphics:CreateSection("Performance")

Graphics:CreateToggle({
    Name = "Low Graphics Mode",
    CurrentValue = false,
    Flag = "LowGraphics",
    Callback = function(value)
        SetLowGraphics(value)

        Rayfield:Notify({
            Title = "Graphics",
            Content = value and "Low Graphics enabled." or "Graphics restored.",
            Duration = 3
        })
    end
})

Graphics:CreateButton({
    Name = "Restore Default Lighting",
    Callback = function()
        SetLowGraphics(false)

        Lighting.Brightness = OriginalLighting.Brightness

        Rayfield:Notify({
            Title = "Graphics",
            Content = "Default lighting restored.",
            Duration = 3
        })
    end
})

Graphics:CreateSection("Visual Effects")

Graphics:CreateToggle({
    Name = "Color Filter",
    CurrentValue = false,
    Flag = "ColorFilter",
    Callback = function(value)
        Settings.VisualFilter = value

        ColorFilter.Enabled =
            value and not Settings.LowGraphics
    end
})

Graphics:CreateToggle({
    Name = "Bloom Effect",
    CurrentValue = false,
    Flag = "Bloom",
    Callback = function(value)
        Settings.BloomEnabled = value

        Bloom.Enabled =
            value and not Settings.LowGraphics
    end
})

-- CAMERA TAB

local CameraTab = Window:CreateTab("Camera")

CameraTab:CreateSection("Field Of View")

CameraTab:CreateSlider({
    Name = "Camera FOV",
    Range = {40, 120},
    Increment = 1,
    Suffix = "°",
    CurrentValue = 70,
    Flag = "CameraFOV",
    Callback = function(value)
        Settings.FOV = value

        local camera = Workspace.CurrentCamera

        if camera then
            camera.FieldOfView = value
        end
    end
})

CameraTab:CreateButton({
    Name = "Reset FOV",
    Callback = function()
        Settings.FOV = 70

        if Workspace.CurrentCamera then
            Workspace.CurrentCamera.FieldOfView = 70
        end
    end
})

-- CROSSHAIR TAB

local CrosshairTab = Window:CreateTab("Crosshair")

CrosshairTab:CreateSection("Crosshair Settings")

CrosshairTab:CreateToggle({
    Name = "Enable Crosshair",
    CurrentValue = true,
    Flag = "CrosshairEnabled",
    Callback = function(value)
        Settings.CrosshairEnabled = value
        CrosshairImage.Visible = value
    end
})

CrosshairTab:CreateDropdown({
    Name = "Select Crosshair",
    Options = {
        "Crosshair 1",
        "Crosshair 2",
        "Crosshair 3",
        "Crosshair 4",
        "Crosshair 5",
        "Crosshair 6",
        "Crosshair 7",
        "Crosshair 8",
        "Crosshair 9",
        "Crosshair 10",
        "Crosshair 11",
        "Crosshair 12",
        "Crosshair 13",
        "Crosshair 14"
    },
    CurrentOption = {"Crosshair 1"},
    MultipleOptions = false,
    Flag = "SelectedCrosshair",
    Callback = function(option)
        local selected = option[1]
        local index = tonumber(selected:match("%d+"))

        if index and Crosshairs[index] then
            Settings.SelectedCrosshair = index

            CrosshairImage.Image =
                "rbxassetid://" .. Crosshairs[index]
        end
    end
})

CrosshairTab:CreateSlider({
    Name = "Crosshair Size",
    Range = {15, 100},
    Increment = 5,
    Suffix = "px",
    CurrentValue = 40,
    Flag = "CrosshairSize",
    Callback = function(value)
        CrosshairImage.Size =
            UDim2.fromOffset(value, value)
    end
})

-- SKYBOX TAB

local SkyboxTab = Window:CreateTab("Skybox")

SkyboxTab:CreateSection("Skybox Collection")

SkyboxTab:CreateButton({
    Name = "Apply Nebulazino",
    Callback = function()
        ApplyNebulazino()

        Rayfield:Notify({
            Title = "Skybox",
            Content = "Nebulazino applied.",
            Duration = 3
        })
    end
})

SkyboxTab:CreateButton({
    Name = "Reset Skybox",
    Callback = function()
        ResetSkybox()

        Rayfield:Notify({
            Title = "Skybox",
            Content = "Original skybox restored.",
            Duration = 3
        })
    end
})

SkyboxTab:CreateParagraph({
    Title = "More Skyboxes",
    Content = "Other selected Creator Store skyboxes will be added after their six face texture IDs are verified."
})

-- SETTINGS TAB

local SettingsTab = Window:CreateTab("Settings")

SettingsTab:CreateSection("Interface")

SettingsTab:CreateButton({
    Name = "Destroy EL NEXUS",
    Callback = function()
        CrosshairGui:Destroy()
        ColorFilter:Destroy()
        Bloom:Destroy()
        Rayfield:Destroy()
    end
})

SettingsTab:CreateParagraph({
    Title = "EL NEXUS",
    Content = "Thank you for using EL NEXUS Visual Edition."
})

-- INITIAL NOTIFICATION

Rayfield:Notify({
    Title = "EL NEXUS",
    Content = "Visual Edition loaded successfully.",
    Duration = 5
})

print("EL NEXUS V1.0 loaded.")
