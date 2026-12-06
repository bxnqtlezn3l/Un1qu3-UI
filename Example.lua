--[[
    ========================================================================
      UNIQUE HUB UI LIBRARY — COMPLETE 6-TAB EXAMPLE (ENGLISH)
    ========================================================================
      - Home Dashboard (Hero + Custom Banner Slot + 3 Cyber-Folder Cards)
      - Pages 2-Column Cyber Card Grid (GENERAL, AUTOMATIC, WEAPON, RACE,
        VISUAL, COMBAT) + Full-Width 2-Column Tab Detail Workspace
    ========================================================================
]]

local UniqueHub
if typeof(loadfile) == "function" and typeof(isfile) == "function" and isfile("UniqueHubUI.lua") then
    UniqueHub = loadfile("UniqueHubUI.lua")()
else
    local mod = script and script.Parent and script.Parent:FindFirstChild("UniqueHubUI")
    if mod then
        UniqueHub = require(mod)
    else
        UniqueHub = loadstring(game:HttpGet("https://raw.githubusercontent.com/bxnqtlezn3l/Un1qu3-UI/main/UniqueHubUI.lua"))()
    end
end

-- ============================================================================
-- CREATE MAIN WINDOW
-- ============================================================================
local Window = UniqueHub:CreateWindow({
    Title = "Unique Hub",
    Tag = "UNIQUE HUB",
    Version = "V3.0",
    HeroLine1 = 'WELCOME <font color="#FE0A62">TO</font>',
    HeroLine2 = '<font color="#FE0A62">UNIQUE</font> HUB',
    Description = "Fast updates, clean architecture, and reliable performance.\nBuilt for everyday use with 24/7 Discord support.",
    Discord = {
        Label = "Join Discord",
        Invite = "https://discord.gg/uniquehub",
    },
    Logo = nil,       -- nil = auto-loads embedded Unique Hub Logo (Untitled-4.png)
    HomeBanner = "https://raw.githubusercontent.com/bxnqtlezn3l/Un1qu3-UI/main/assets/banner.png",
    Theme = "UniquePink",
    ToggleKey = Enum.KeyCode.RightControl,
    Folder = "UniqueHub",
    ShowFloatingToggle = true,
    Fonts = {
        Enabled = true, -- Outfit (EN) + LINE Seed Sans TH fallback if Thai text is ever used
        AutoDownload = true,
    },
})

-- ============================================================================
-- 1. GENERAL TAB (Row 1 Left on Pages + Featured on Home)
-- ============================================================================
local GeneralTab = Window:AddTab({
    Name = "GENERAL",
    CardTag = "TAB",
    Icon = "general",
    ShowOnHome = true,
    Subtitle = "Movement, Interface Settings & Config Manager",
    -- PageImage = "https://.../general.png", -- Optional: 954x324 PNG (or auto-load UniqueHub/pages/general.png)
    -- HomeImage = "https://.../general_card.png", -- Optional: 636x336 PNG (or auto-load UniqueHub/cards/general.png)
})

local MoveSec = GeneralTab:AddSection({ Title = "Character Movement", Side = "Left" })
local UiSec   = GeneralTab:AddSection({ Title = "Interface Settings", Side = "Right" })
local CfgSec  = GeneralTab:AddSection({ Title = "Config Manager", Side = "Left" })

MoveSec:AddToggle({
    Title = "Custom WalkSpeed",
    Description = "Override default character walk speed",
    Default = false,
    Flag = "Gen_SpeedToggle",
    Callback = function(state)
        local plr = game:GetService("Players").LocalPlayer
        local hum = plr and plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = state and UniqueHub.Flags.Gen_WalkSpeed or 16
        end
    end,
})

MoveSec:AddSlider({
    Title = "WalkSpeed Value",
    Min = 16,
    Max = 150,
    Default = 28,
    Rounding = 0,
    Suffix = " ws",
    Flag = "Gen_WalkSpeed",
    Callback = function(val)
        if UniqueHub.Flags.Gen_SpeedToggle then
            local plr = game:GetService("Players").LocalPlayer
            local hum = plr and plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = val end
        end
    end,
})

MoveSec:AddSlider({
    Title = "JumpPower Value",
    Min = 50,
    Max = 200,
    Default = 50,
    Rounding = 0,
    Suffix = " jp",
    Flag = "Gen_JumpPower",
    Callback = function(val) end,
})

UiSec:AddDropdown({
    Title = "Theme Preset",
    Values = { "UniquePink", "CyberCrimson", "NeonViolet", "IceCyan" },
    Default = "UniquePink",
    Flag = "UI_Theme",
    Callback = function(themeName)
        Window:SetTheme(themeName)
        Window:Notify({
            Title = "Theme Applied",
            Description = "Switched accent palette to " .. tostring(themeName),
            Type = "Accent",
            Duration = 2.5,
        })
    end,
})

UiSec:AddSlider({
    Title = "UI Scale",
    Min = 0.75,
    Max = 1.25,
    Default = 1.0,
    Rounding = 2,
    Suffix = "x",
    Flag = "UI_Scale",
    Callback = function(val) Window:SetScale(val) end,
})

UiSec:AddKeybind({
    Title = "Menu Toggle Key",
    Default = Enum.KeyCode.RightControl,
    Mode = "Toggle",
    Flag = "UI_ToggleKey",
    ChangedCallback = function(newKey)
        if newKey and newKey.EnumType == Enum.KeyCode then
            Window:SetToggleKey(newKey)
        end
    end,
})

UiSec:AddButton({
    Title = "Unload Unique Hub",
    Style = "Primary",
    Callback = function()
        Window:Dialog({
            Title = "Unload Unique Hub?",
            Content = "Disconnect all UI listeners and close the interface cleanly.",
            Buttons = {
                { Title = "Cancel", Style = "Default" },
                { Title = "Unload", Style = "Primary", Callback = function() Window:Destroy() end },
            },
        })
    end,
})

local ConfigNameInput = CfgSec:AddInput({
    Title = "Config Name",
    Placeholder = "default",
    Default = "default",
    Flag = "Cfg_Name",
})
local ConfigDropdown = CfgSec:AddDropdown({
    Title = "Saved Configs",
    Values = Window:GetConfigs(),
    Flag = "Cfg_Selected",
})
CfgSec:AddButton({
    Title = "Save Config",
    Style = "Primary",
    Callback = function()
        local name = ConfigNameInput:GetValue()
        if name == "" then name = "default" end
        local ok, err = Window:SaveConfig(name)
        ConfigDropdown:Refresh(Window:GetConfigs(), true)
        Window:Notify({
            Title = ok and "Config Saved" or "Save Failed",
            Description = ok and ("Saved profile '" .. name .. ".json'") or tostring(err),
            Type = ok and "Success" or "Error",
            Duration = 3,
        })
    end,
})
CfgSec:AddButton({
    Title = "Load Selected Config",
    Callback = function()
        local name = ConfigDropdown:GetValue() or ConfigNameInput:GetValue()
        local ok, err = Window:LoadConfig(name)
        Window:Notify({
            Title = ok and "Config Loaded" or "Load Failed",
            Description = ok and ("Restored profile '" .. tostring(name) .. "'") or tostring(err),
            Type = ok and "Success" or "Error",
            Duration = 3,
        })
    end,
})
CfgSec:AddButton({
    Title = "Delete Selected Config",
    DoubleClick = true,
    Callback = function()
        local name = ConfigDropdown:GetValue()
        if name and Window:DeleteConfig(name) then
            ConfigDropdown:Refresh(Window:GetConfigs(), false)
            Window:Notify({
                Title = "Config Deleted",
                Description = "Removed profile '" .. tostring(name) .. "'",
                Type = "Warning",
                Duration = 2.5,
            })
        end
    end,
})

-- ============================================================================
-- 2. AUTOMATIC TAB (Row 1 Right on Pages)
-- ============================================================================
local AutoTab = Window:AddTab({
    Name = "AUTOMATIC",
    CardTag = "TAB",
    Icon = "automatic",
    ShowOnHome = false,
    Subtitle = "Auto Farm, Quests & Smart Loops",
})

local FarmSec   = AutoTab:AddSection({ Title = "Auto Farm Engine", Side = "Left" })
local FilterSec = AutoTab:AddSection({ Title = "Filters & Timing", Side = "Right" })

FarmSec:AddToggle({
    Title = "Auto Farm Level",
    Description = "Automatically accept quests and farm mobs",
    Default = false,
    Flag = "Auto_FarmLevel",
    Callback = function(state) end,
})
FarmSec:AddToggle({
    Title = "Auto Collect Drops",
    Description = "Collect chests, gems & nearby items",
    Default = false,
    Flag = "Auto_Collect",
    Callback = function(state) end,
})
FarmSec:AddDropdown({
    Title = "Target Priority",
    Values = { "Nearest", "Highest Value", "Lowest HP", "Boss First" },
    Default = "Nearest",
    Flag = "Auto_Priority",
    Callback = function(v) end,
})

FilterSec:AddSlider({
    Title = "Action Delay",
    Min = 0.05,
    Max = 2.0,
    Default = 0.25,
    Rounding = 2,
    Suffix = "s",
    Flag = "Auto_Delay",
    Callback = function(v) end,
})
FilterSec:AddInput({
    Title = "Item Whitelist",
    Placeholder = "e.g. Chest, Fruit, Gem...",
    Default = "",
    Finished = true,
    Flag = "Auto_Filter",
    Callback = function(t) end,
})

-- ============================================================================
-- 3. WEAPON TAB (Row 2 Left on Pages)
-- ============================================================================
local WeaponTab = Window:AddTab({
    Name = "WEAPON",
    CardTag = "TAB",
    Icon = "weapon",
    ShowOnHome = false,
    Subtitle = "Weapon Mastery, Loadout & Mods",
})

local WepLeft  = WeaponTab:AddSection({ Title = "Weapon Selection", Side = "Left" })
local WepRight = WeaponTab:AddSection({ Title = "Mastery Options", Side = "Right" })

WepLeft:AddDropdown({
    Title = "Primary Weapon",
    Values = { "Melee", "Sword", "Gun", "Devil Fruit" },
    Default = "Melee",
    Flag = "Wep_Primary",
    Callback = function(v) end,
})
WepLeft:AddToggle({
    Title = "Auto Equip Weapon",
    Description = "Keep selected weapon equipped during loops",
    Default = false,
    Flag = "Wep_AutoEquip",
    Callback = function(s) end,
})
WepRight:AddSlider({
    Title = "Kill Health Threshold",
    Min = 5,
    Max = 60,
    Default = 25,
    Rounding = 0,
    Suffix = "%",
    Flag = "Wep_MasteryHP",
    Callback = function(v) end,
})
WepRight:AddDropdown({
    Title = "Enabled Skills",
    Values = { "Z", "X", "C", "V", "F" },
    Default = { "Z", "X", "C" },
    Multi = true,
    Flag = "Wep_Skills",
    Callback = function(v) end,
})

-- ============================================================================
-- 4. RACE TAB (Row 2 Right on Pages)
-- ============================================================================
local RaceTab = Window:AddTab({
    Name = "RACE",
    CardTag = "TAB",
    Icon = "race",
    ShowOnHome = false,
    Subtitle = "Race EVO, Awakening & Trial Tools",
})

local RaceLeft  = RaceTab:AddSection({ Title = "Race Evolution", Side = "Left" })
local RaceRight = RaceTab:AddSection({ Title = "Trial & Ability", Side = "Right" })

RaceLeft:AddToggle({
    Title = "Auto Race V3 / V4 Ability",
    Description = "Trigger race ability when cooldown ready",
    Default = false,
    Flag = "Race_AutoAbility",
    Callback = function(s) end,
})
RaceLeft:AddToggle({
    Title = "Auto Complete Trial",
    Default = false,
    Flag = "Race_AutoTrial",
    Callback = function(s) end,
})
RaceRight:AddParagraph({
    Title = "[/] Race EVO Status",
    Content = "All automation features start disabled by default until enabled.",
})

-- ============================================================================
-- 5. VISUAL TAB (Row 3 Left on Pages + Featured on Home)
-- ============================================================================
local VisualTab = Window:AddTab({
    Name = "VISUAL",
    CardTag = "TAB",
    Icon = "visual",
    ShowOnHome = true,
    Subtitle = "ESP, Chams & Camera Controls",
})

local EspSection = VisualTab:AddSection({ Title = "Player ESP", Side = "Left" })
local CamSection = VisualTab:AddSection({ Title = "Camera & World", Side = "Right" })

local BoxToggle = EspSection:AddToggle({
    Title = "Enable Box ESP",
    Description = "Draw 2D bounding boxes on players",
    Default = false,
    Flag = "Visual_BoxESP",
    Callback = function(state)
        Window:Notify({
            Title = "Box ESP",
            Description = state and "Enabled 2D player boxes" or "Disabled 2D player boxes",
            Type = state and "Success" or "Info",
            Duration = 2.2,
        })
    end,
})
BoxToggle:AddColorpicker({
    Title = "Box Accent Color",
    Default = Color3.fromRGB(254, 10, 98),
    Flag = "Visual_BoxColor",
    Callback = function(color, alpha) end,
})
BoxToggle:AddKeybind({
    Default = Enum.KeyCode.F,
    Mode = "Toggle",
    Flag = "Visual_BoxKey",
})

EspSection:AddSlider({
    Title = "Max Render Distance",
    Min = 100,
    Max = 3000,
    Default = 1000,
    Rounding = 0,
    Suffix = " studs",
    Flag = "Visual_MaxDist",
    Callback = function(val) end,
})
EspSection:AddDropdown({
    Title = "ESP Elements",
    Values = { "Box", "Corner Box", "Tracer", "Name Tag", "Health Bar", "Distance", "Head Dot", "Skeleton" },
    Default = { "Box", "Name Tag", "Health Bar" },
    Multi = true,
    Searchable = true,
    Flag = "Visual_Elements",
    Callback = function(selected) end,
})

CamSection:AddSlider({
    Title = "Field of View",
    Min = 50,
    Max = 120,
    Default = 70,
    Rounding = 0,
    Suffix = "°",
    Flag = "Visual_FOV",
    Callback = function(val)
        local cam = workspace.CurrentCamera
        if cam then cam.FieldOfView = val end
    end,
})
CamSection:AddColorpicker({
    Title = "Ambient Tint",
    Default = Color3.fromRGB(58, 31, 81),
    Flag = "Visual_AmbientColor",
    Callback = function(col) end,
})
CamSection:AddButton({
    Title = "Reset Camera Defaults",
    Callback = function()
        UniqueHub.Options.Visual_FOV:SetValue(70)
        Window:Notify({
            Title = "Camera Reset",
            Description = "Field of View restored to 70°",
            Type = "Info",
            Duration = 2.5,
        })
    end,
})

-- ============================================================================
-- 6. COMBAT TAB (Row 3 Right on Pages + Featured on Home)
-- ============================================================================
local CombatTab = Window:AddTab({
    Name = "COMBAT",
    CardTag = "TAB",
    Icon = "combat",
    ShowOnHome = true,
    Subtitle = "Aim Assist, FOV Circle & PvP Controls",
})

local AimSec      = CombatTab:AddSection({ Title = "Targeting", Side = "Left" })
local CombatExtra = CombatTab:AddSection({ Title = "Combat Utilities", Side = "Right" })

local AimToggle = AimSec:AddToggle({
    Title = "Enable Aim Assist",
    Description = "Smooth camera assist while holding bind",
    Default = false,
    Flag = "Combat_Aim",
    Callback = function(s) end,
})
AimToggle:AddKeybind({
    Default = Enum.UserInputType.MouseButton2,
    Mode = "Hold",
    Flag = "Combat_AimKey",
})

AimSec:AddSlider({
    Title = "FOV Radius",
    Min = 30,
    Max = 450,
    Default = 140,
    Rounding = 0,
    Suffix = " px",
    Flag = "Combat_FOV",
    Callback = function(v) end,
})
AimSec:AddSlider({
    Title = "Smoothing",
    Min = 1,
    Max = 20,
    Default = 6,
    Rounding = 1,
    Flag = "Combat_Smooth",
    Callback = function(v) end,
})

CombatExtra:AddDropdown({
    Title = "Target Hitbox",
    Values = { "Head", "UpperTorso", "HumanoidRootPart", "Closest" },
    Default = "Head",
    Flag = "Combat_Hitbox",
    Callback = function(v) end,
})
CombatExtra:AddToggle({
    Title = "Team Check",
    Default = true,
    Flag = "Combat_TeamCheck",
    Callback = function(s) end,
})

-- Startup Notification
Window:Notify({
    Title = "Unique Hub V3 Loaded",
    Description = "Click Pages to browse all 6 categories or press RightControl.",
    Type = "Accent",
    Duration = 4.5,
})
