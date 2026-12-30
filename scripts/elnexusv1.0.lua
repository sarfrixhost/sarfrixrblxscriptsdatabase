local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Rayfield = require(game:GetService("ReplicatedStorage"):WaitForChild("Rayfield"))

local Window = Rayfield:CreateWindow({
    Name = "EL NEXUS",
    LoadingTitle = "EL NEXUS",
    LoadingSubtitle = "Visual Customization",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "ELNEXUS",
        FileName = "Settings"
    },
    KeySystem = false
})

local Home = Window:CreateTab("Home")
local Graphics = Window:CreateTab("Graphics")
local Shaders = Window:CreateTab("Shaders")
local Skybox = Window:CreateTab("Skybox")
local Crosshair = Window:CreateTab("Crosshair")
local FOV = Window:CreateTab("FOV")
local Settings = Window:CreateTab("Settings")
local About = Window:CreateTab("About")

local effects = {}

local function getEffect(className, name)
    if effects[name] and effects[name].Parent then
        return effects[name]
    end

    local effect = Lighting:FindFirstChild(name)

    if not effect then
        effect = Instance.new(className)
        effect.Name = name
        effect.Parent = Lighting
    end

    effects[name] = effect
    return effect
end

local function setGraphics(mode)
    if mode == "Low" then
        Lighting.GlobalShadows = false
        Lighting.EnvironmentDiffuseScale = 0
        Lighting.EnvironmentSpecularScale = 0
        Lighting.Brightness = 1
        Lighting.FogEnd = 100000
    elseif mode == "Medium" then
        Lighting.GlobalShadows = true
        Lighting.EnvironmentDiffuseScale = 0.5
        Lighting.EnvironmentSpecularScale = 0.5
        Lighting.Brightness = 2
        Lighting.FogEnd = 100000
    elseif mode == "High" then
        Lighting.GlobalShadows = true
        Lighting.EnvironmentDiffuseScale = 1
        Lighting.EnvironmentSpecularScale = 1
        Lighting.Brightness = 3
        Lighting.FogEnd = 100000
    end
end

local crosshairGui = Instance.new("ScreenGui")
crosshairGui.Name = "ELNEXUS_Crosshair"
crosshairGui.ResetOnSpawn = false
crosshairGui.IgnoreGuiInset = true
crosshairGui.Parent = playerGui

local crosshairImage = Instance.new("ImageLabel")
crosshairImage.Name = "Crosshair"
crosshairImage.BackgroundTransparency = 1
crosshairImage.AnchorPoint = Vector2.new(0.5, 0.5)
crosshairImage.Position = UDim2.fromScale(0.5, 0.5)
crosshairImage.Size = UDim2.fromOffset(32, 32)
crosshairImage.Visible = false
crosshairImage.Parent = crosshairGui

local crosshairIds = {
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

local selectedCrosshair = crosshairIds[1]

local function applyCrosshair(id)
    selectedCrosshair = tostring(id)
    crosshairImage.Image = "rbxassetid://" .. selectedCrosshair
    crosshairImage.Visible = true
end

Home:CreateSection("EL NEXUS")

Home:CreateParagraph({
    Title = "Welcome",
    Content = "EL NEXUS Visual Customization Panel"
})

Home:CreateParagraph({
    Title = "Features",
    Content = "Graphics, Shaders, Skybox, Crosshair and FOV controls."
})

Graphics:CreateSection("Graphics Quality")

Graphics:CreateDropdown({
    Name = "Graphics Preset",
    Options = {"Low", "Medium", "High"},
    CurrentOption = {"High"},
    Callback = function(option)
        setGraphics(option[1])
    end
})

Graphics:CreateToggle({
    Name = "Global Shadows",
    CurrentValue = true,
    Callback = function(value)
        Lighting.GlobalShadows = value
    end
})

Graphics:CreateSlider({
    Name = "Brightness",
    Range = {0, 10},
    Increment = 0.1,
    CurrentValue = Lighting.Brightness,
    Callback = function(value)
        Lighting.Brightness = value
    end
})

Graphics:CreateSlider({
    Name = "Clock Time",
    Range = {0, 24},
    Increment = 0.1,
    CurrentValue = Lighting.ClockTime,
    Callback = function(value)
        Lighting.ClockTime = value
    end
})

Shaders:CreateSection("Visual Effects")

Shaders:CreateToggle({
    Name = "Bloom",
    CurrentValue = false,
    Callback = function(value)
        getEffect("BloomEffect", "ELNEXUS_Bloom").Enabled = value
    end
})

Shaders:CreateSlider({
    Name = "Bloom Intensity",
    Range = {0, 5},
    Increment = 0.1,
    CurrentValue = 1,
    Callback = function(value)
        getEffect("BloomEffect", "ELNEXUS_Bloom").Intensity = value
    end
})

Shaders:CreateToggle({
    Name = "Color Correction",
    CurrentValue = false,
    Callback = function(value)
        getEffect("ColorCorrectionEffect", "ELNEXUS_Color").Enabled = value
    end
})

Shaders:CreateSlider({
    Name = "Saturation",
    Range = {-1, 1},
    Increment = 0.05,
    CurrentValue = 0,
    Callback = function(value)
        getEffect("ColorCorrectionEffect", "ELNEXUS_Color").Saturation = value
    end
})

Shaders:CreateSlider({
    Name = "Contrast",
    Range = {-1, 1},
    Increment = 0.05,
    CurrentValue = 0,
    Callback = function(value)
        getEffect("ColorCorrectionEffect", "ELNEXUS_Color").Contrast = value
    end
})

Shaders:CreateToggle({
    Name = "Sun Rays",
    CurrentValue = false,
    Callback = function(value)
        getEffect("SunRaysEffect", "ELNEXUS_SunRays").Enabled = value
    end
})

Shaders:CreateToggle({
    Name = "Depth Of Field",
    CurrentValue = false,
    Callback = function(value)
        getEffect("DepthOfFieldEffect", "ELNEXUS_Depth").Enabled = value
    end
})

Crosshair:CreateSection("Crosshair Gallery")

Crosshair:CreateDropdown({
    Name = "Select Crosshair",
    Options = crosshairIds,
    CurrentOption = {selectedCrosshair},
    Callback = function(option)
        applyCrosshair(option[1])
    end
})

Crosshair:CreateInput({
    Name = "Custom Image ID",
    PlaceholderText = "Enter image asset ID",
    RemoveTextAfterFocusLost = false,
    Callback = function(value)
        if tonumber(value) then
            applyCrosshair(value)
        end
    end
})

Crosshair:CreateToggle({
    Name = "Show Crosshair",
    CurrentValue = false,
    Callback = function(value)
        crosshairImage.Visible = value
    end
})

Crosshair:CreateSlider({
    Name = "Crosshair Size",
    Range = {8, 150},
    Increment = 1,
    CurrentValue = 32,
    Callback = function(value)
        crosshairImage.Size = UDim2.fromOffset(value, value)
    end
})

Crosshair:CreateButton({
    Name = "Reset Crosshair",
    Callback = function()
        crosshairImage.Visible = false
        crosshairImage.Size = UDim2.fromOffset(32, 32)
        selectedCrosshair = crosshairIds[1]
        crosshairImage.Image = "rbxassetid://" .. selectedCrosshair
    end
})

FOV:CreateSection("Field Of View")

local camera = Workspace.CurrentCamera
local defaultFOV = camera and camera.FieldOfView or 70

FOV:CreateSlider({
    Name = "Camera FOV",
    Range = {40, 120},
    Increment = 1,
    CurrentValue = defaultFOV,
    Callback = function(value)
        camera = Workspace.CurrentCamera
        if camera then
            camera.FieldOfView = value
        end
    end
})

FOV:CreateButton({
    Name = "Reset FOV",
    Callback = function()
        camera = Workspace.CurrentCamera
        if camera then
            camera.FieldOfView = defaultFOV
        end
    end
})

local skyFaces = {
    Rt = "136820525270281",
    Up = "134492486617627",
    Dn = "101411009101662",
    Lf = "140245520152533",
    Ft = "119035411934124",
    Bk = "125120988017927"
}

local function applySkybox(faces)
    local sky = Lighting:FindFirstChild("ELNEXUS_Skybox")

    if not sky then
        sky = Instance.new("Sky")
        sky.Name = "ELNEXUS_Skybox"
        sky.Parent = Lighting
    end

    sky.SkyboxRight = "rbxassetid://" .. faces.Rt
    sky.SkyboxUp = "rbxassetid://" .. faces.Up
    sky.SkyboxDown = "rbxassetid://" .. faces.Dn
    sky.SkyboxLeft = "rbxassetid://" .. faces.Lf
    sky.SkyboxFront = "rbxassetid://" .. faces.Ft
    sky.SkyboxBack = "rbxassetid://" .. faces.Bk
end

Skybox:CreateSection("Skybox Presets")

Skybox:CreateButton({
    Name = "Apply Nebulazino",
    Callback = function()
        applySkybox(skyFaces)
    end
})

Skybox:CreateSection("Custom Skybox")

local customFaces = {
    Rt = "",
    Up = "",
    Dn = "",
    Lf = "",
    Ft = "",
    Bk = ""
}

for _, face in ipairs({"Rt", "Up", "Dn", "Lf", "Ft", "Bk"}) do
    Skybox:CreateInput({
        Name = face .. " Face ID",
        PlaceholderText = "Enter " .. face .. " texture ID",
        RemoveTextAfterFocusLost = false,
        Callback = function(value)
            if tonumber(value) then
                customFaces[face] = value
            end
        end
    })
end

Skybox:CreateButton({
    Name = "Apply Custom Skybox",
    Callback = function()
        for _, face in pairs(customFaces) do
            if face == "" then
                Rayfield:Notify({
                    Title = "EL NEXUS",
                    Content = "Enter all six face IDs first.",
                    Duration = 3
                })
                return
            end
        end

        applySkybox(customFaces)
    end
})

Skybox:CreateButton({
    Name = "Reset Skybox",
    Callback = function()
        local sky = Lighting:FindFirstChild("ELNEXUS_Skybox")
        if sky then
            sky:Destroy()
        end
    end
})

Settings:CreateSection("Settings")

Settings:CreateButton({
    Name = "Reset Graphics",
    Callback = function()
        Lighting.Brightness = 2
        Lighting.GlobalShadows = true
        Lighting.ClockTime = 14
        Lighting.EnvironmentDiffuseScale = 1
        Lighting.EnvironmentSpecularScale = 1
    end
})

Settings:CreateButton({
    Name = "Reset Visual Effects",
    Callback = function()
        for _, effect in pairs(effects) do
            if effect and effect.Parent then
                effect:Destroy()
            end
        end
        effects = {}
    end
})

Settings:CreateButton({
    Name = "Reset All EL NEXUS Settings",
    Callback = function()
        setGraphics("High")

        for _, effect in pairs(effects) do
            if effect and effect.Parent then
                effect:Destroy()
            end
        end

        effects = {}

        local sky = Lighting:FindFirstChild("ELNEXUS_Skybox")
        if sky then
            sky:Destroy()
        end

        crosshairImage.Visible = false
        crosshairImage.Size = UDim2.fromOffset(32, 32)

        camera = Workspace.CurrentCamera
        if camera then
            camera.FieldOfView = defaultFOV
        end
    end
})

About:CreateSection("About EL NEXUS")

About:CreateParagraph({
    Title = "Website",
    Content = "sarfrixscript.site.je"
})

About:CreateParagraph({
    Title = "Youtube",
    Content = "SarfrixBlox"
})

About:CreateParagraph({
    Title = "Found by",
    Content = "Shahariya"
})

Rayfield:Notify({
    Title = "EL NEXUS",
    Content = "Visual customization loaded.",
    Duration = 4
})
