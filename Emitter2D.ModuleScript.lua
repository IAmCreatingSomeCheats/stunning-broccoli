-- Decompiled with Potassium's decompiler.

local UserGameSettings = UserSettings():GetService("UserGameSettings");
local CollectionService = game:GetService("CollectionService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
game:GetService("AssetService");
game:GetService("TweenService");
local HttpService = game:GetService("HttpService");
local RunService = game:GetService("RunService");
local StarterGui = game:GetService("StarterGui");
game:GetService("CoreGui");
local Players = game:GetService("Players");
local script_Emitter = script.Emitter;
local Attributes = script_Emitter:GetAttributes();
local u1 = script.Parent:IsA("LocalScript") == false;
local u2;

if u1 then
    u2 = game:GetService("StudioService"):GetUserId();
else
    u2 = Players.LocalPlayer.UserId;
end;

local Attribute = script_Emitter:GetAttribute("Version");
local Attribute2 = ReplicatedStorage:GetAttribute("Emitter2D_Version");

if Attribute2 == nil then
    warn("Emitter2D: Waiting for ReplicatedStorage.Emitter2D_Version attribute...");
    ReplicatedStorage:GetAttributeChangedSignal("Emitter2D_Version"):Wait();
    Attribute2 = ReplicatedStorage:GetAttribute("Emitter2D_Version");
    warn("Emitter2D: Version found, now initializing");
end;

if typeof(Attribute2) ~= "number" then
    error("ReplicatedStorage.Emitter2D_Version must be a number");
end;

if Attribute < Attribute2 then
    error((`Cannot load Emitter2D: Version mismatch! Please update your plugin and install the new client version. ({Attribute} vs {Attribute2})`));
end;

local _ = workspace.CurrentCamera.ViewportSize;
local u3 = {
    SizeConstraint = { "Offset", "RelativeYY", "RelativeXX", "RelativeMin", "RelativeMax" },
    Orientation = { "Normal", "VelocityParallel", "VelocityPerpendicular" },
    EmissionShape = { "Rectangle", "Oval", "Point" },
    EmissionShapeStyle = { "Volume", "Surface" },
    EmissionDirectionMode = { "FromUp", "FromCenter", "FromSurface" },
    ClassName = { "Emitter2D" },
    FlipbookMode = { "Loop", "OneShot", "PingPong", "Random" },
    FlipbookLayout = { "None", "Grid2x2", "Grid4x4", "Grid8x8" },
    ResampleMode = Enum.ResamplerMode
};
local u4 = {
    SilenceWarnings = true,
    EmitCount = true,
    EmitDelay = true
};
local u5 = {
    Grid2x2 = 2,
    Grid4x4 = 4,
    Grid8x8 = 8
};

local function NewSpawnRandomizers() -- Line: 55
    return {
        Color = Random.new(),
        Depth = Random.new(),
        DepthTransparency = Random.new(),
        EmissionRate = Random.new(),
        FlipbookFramerate = Random.new(),
        FlipbookStartRandom = Random.new(),
        LifeTime = Random.new(),
        Rotation = Random.new(),
        RotationSpeed = Random.new(),
        Scale = Random.new(),
        Size = Random.new(),
        Speed = Random.new(),
        SpreadAngle = Random.new(),
        Squash = Random.new(),
        Transparency = Random.new(),
        Position = Random.new()
    };
end;

for i, v in u3 do
    if typeof(v) == "Enum" then
        local EnumItems = v:GetEnumItems();

        for i2, v2 in EnumItems do
            EnumItems[i2] = v2.Name;
        end;

        u3[i] = EnumItems;
    end;
end;

local u11 = {
    Version = function(p6) -- Line: 157
        -- upvalues: Attribute (copy)
        if p6 == Attribute then
            return p6;
        end;

        return "__VERIFY_FAILED", "The version attribute cannot be changed manually.";
    end,

    FlipbookResolution = function(p7) -- Line: 163
        if p7 < 8 or (p7 > 1024 or math.log(p7, 2) % 1 ~= 0) then
            return "__VERIFY_FAILED", "Valid FlipbookResolution Values: 8, 16, 32, 64, 128, 256, 512, 1024";
        end;

        return p7;
    end,

    EmissionRate = function(p8) -- Line: 169
        if p8.Max > 10000 then
            return "__VERIFY_FAILED", "EmissionRate is capped below 10000 (and much, much lower is recommended)";
        end;

        return p8;
    end,

    Texture = function(p9) -- Line: 175
        local v10 = tonumber(p9);

        if v10 then
            return "rbxassetid://" .. v10;
        end;

        return p9;
    end
};
local u14 = {
    {
        Version = 1.2,
        Added = {
            Paused = false,
            EmissionShapeStyle = "Volume"
        },
        Removed = { "IgnoreClipDescendants", "EasingStyle", "EasingDirection" },
        Changed = {
            EmissionShape = function(p12: table) -- Line: 197, Name: EmissionShape
                local EmissionShape = p12.EmissionShape;

                return EmissionShape == "Area" and "Rectangle" or (EmissionShape == "Center" and "Point" or EmissionShape);
            end,

            IgnoreClipsDescendants = function(p13: table) -- Line: 206, Name: IgnoreClipsDescendants
                if p13.IgnoreClipDescendants == nil then
                    return false;
                end;

                return p13.IgnoreClipDescendants;
            end
        }
    },
    {
        Version = 1.21,
        Added = {
            Depth = NumberRange.new(0)
        }
    },
    {
        Version = 1.22,
        Added = {
            EmissionDirectionMode = "FromUp"
        }
    },
    {
        Version = 1.23,
        Added = {
            DepthTransparency = NumberSequence.new(0)
        }
    },
    {
        Version = 1.24,
        Added = {
            UseScreenSize = false
        }
    },
    {
        Version = 1.25,
        Added = {
            IgnoreGraphicsLevel = false
        }
    },
    {
        Version = 1.26,
        Added = {
            EmissionRateScaleByArea = false
        }
    }
};

local function lerp(p15, p16, p17) -- Line: 251
    return p15 + (p16 - p15) * p17;
end;

local function reachAfterRepetition(p18, p19) -- Line: 255
    return p18 ^ (1 / p19);
end;

local function isGuiIntersecting(p20, p21, p22, p23) -- Line: 259
    return p22.x <= p20.x + p21.x and (p22.x + p23.x >= p20.x and p22.y <= p20.y + p21.y) and p22.y + p23.y >= p20.y;
end;

local function evaluateSequence(p24, p25, p26) -- Line: 285
    local v27 = p25[p26 + 1];

    while v27.Time < p24 do
        p26 = p26 + 1;
        v27 = p25[p26 + 1];
    end;

    return p25[p26], v27, p26;
end;

local function getFlipbookPosition(p28, p29) -- Line: 294
    return 1 + (p28 - 1) % p29, math.ceil(p29 * p28 / p29 ^ 2);
end;

local function getFlipbookFramesSinceStart(p30, p31) -- Line: 300
    return math.floor(p30 * p31) + 1;
end;

local function getAngleFromDirection(p32) -- Line: 304
    local math_atan2_ret = math.atan2(p32.X, -p32.Y);
    local math_deg_ret = math.deg(math_atan2_ret);

    return math_deg_ret < (1 / 0) == false and 0 or math_deg_ret;
end;

local function getDirectionFromAngle(p33) -- Line: 312
    local math_rad_ret = math.rad(p33 - 90);

    return Vector2.new(math.cos(math_rad_ret), (math.sin(math_rad_ret)));
end;

local v34 = {
    EmissionShape = "Area",
    FlipbookResolution = 1024,
    IgnoreClipsDescendants = false,
    FlipbookFramerate = NumberRange.new(20),
    SizeConstraint = "RelativeYY",
    ZIndex = 1,
    FlipbookLayout = "None",
    SpreadAngle = 45,
    Transparency = NumberSequence.new(0),
    UseJitterFix = true,
    ClassName = "Emitter2D",
    Orientation = "Normal",
    Color = ColorSequence.new(Color3.new(0, 0, 0)),
    Drag = 0,
    EmissionRate = NumberRange.new(10),
    TimeScale = 1,
    FlipbookMode = "OneShot",
    Squash = NumberSequence.new(0.5),
    Speed = NumberRange.new(400),
    Version = 0,
    VelocityInheritance = 0,
    Size = NumberRange.new(300),
    Enabled = true,
    Acceleration = Vector2.new(0, 1000),
    Texture = "rbxassetid://867619398",
    Scale = NumberSequence.new(1),
    FlipbookStartRandom = false,
    Rotation = NumberRange.new(0),
    MasterScale = 1,
    LockedToGui = false,
    EmissionDirection = 0,
    ResampleMode = "Default",
    Paused = false,
    RotationSpeed = NumberRange.new(0),
    LifeTime = NumberRange.new(0.3, 0.7)
};

local function migrateAttributes(p35: table) -- Line: 362
    -- upvalues: u14 (copy), script_Emitter (copy)
    for _, v in u14 do
        if typeof(p35.Version) ~= "number" or p35.Version < v.Version then
            local Added = v.Added;
            local v36;

            if Added then
                v36 = v;

                for i, v2 in Added do
                    p35[i] = v2;
                end;
            else
                v36 = v;
            end;

            local Changed = v36.Changed;

            if Changed then
                for i, v2 in Changed do
                    local success, result = pcall(v2, p35);

                    if success then
                        p35[i] = result;
                    else
                        error((`Failed to change attribute '{i}' during migration to version {v36.Version}:\n{tostring(result)}`));
                    end;
                end;
            end;

            local Removed = v36.Removed;

            if Removed then
                for _, v2 in Removed do
                    p35[v2] = nil;
                end;
            end;

            p35.Version = v36.Version;
        end;
    end;

    p35.Version = script_Emitter:GetAttribute("Version");
end;

local v37 = 0;

local function verifyAttribute(p38, p39) -- Line: 328
    -- upvalues: u4 (copy), u11 (copy), u3 (copy), Attributes (copy)
    if u4[p38] then
        return p39;
    end;

    local v40 = u11[p38];

    if v40 then
        local v41;
        p39, v41 = v40(p39);

        if p39 == "__VERIFY_FAILED" then
            return "__VERIFY_FAILED", v41;
        end;
    end;

    local v42 = u3[p38];

    if v42 and not table.find(v42, p39) then
        return "__VERIFY_FAILED", "InvalidEnum";
    end;

    if typeof(p39) == typeof(Attributes[p38]) then
        return p39;
    end;

    return "__VERIFY_FAILED", "InvalidType";
end;

local function ellipseNormalAtPoint(p43, p44, p45, p46) -- Line: 317
    local v47 = p43 / 2;
    local v48 = p44 / 2;
    local v49 = p45 / (v47 * v47);
    local v50 = p46 / (v48 * v48);
    local math_sqrt_ret = math.sqrt(v49 * v49 + v50 * v50);

    return v49 / math_sqrt_ret, v50 / math_sqrt_ret;
end;

local function generateSequence(p51: any, p52: number) -- Line: 268
    local Keypoints = p51.Keypoints;

    if typeof(p51) == "NumberSequence" then
        local v53 = {};

        for i = 1, #Keypoints do
            local v54 = Keypoints[i];
            table.insert(v53, {
                Time = v54.Time,
                Value = v54.Value + v54.Envelope * 2 * p52
            });
            local _ = i;
        end;

        return v53;
    end;

    if typeof(p51) == "ColorSequence" then
        return Keypoints;
    end;
end;

for i, v in u14 do
    migrateAttributes(v34);

    if v.Version <= v37 then
        error((`Version lower or equal to previous, did you forget to change it? [Migration #{i}, v{v.Version} <= v{v37}]`));
    elseif Attribute < v.Version then
        error((`Version higher than installed version, did you forget to update the config version attribute? [Migration #{i}, v{v.Version} <= v{Attribute}]`));
    end;

    v37 = v.Version;
end;

for i, v in script_Emitter:GetAttributes() do
    if typeof(v) ~= typeof(v34[i]) then
        error((`Final migration check type mismatch for attribute '{i}': [{typeof(v34[i])} ~= {typeof(v)}]`));
    end;
end;

local u55 = {};
u55.__index = u55;

function u55.__tostring(p56) -- Line: 465
    return `Emitter2D [{p56.Config:GetFullName()}]`;
end;

if u1 == false then
    StarterGui = Players.LocalPlayer:WaitForChild("PlayerGui");
end;

u55.PlayerGui = StarterGui;
u55.GlobalEnabled = true;
u55.GlobalEvents = {};
u55.Particles = {};
u55.ParticleFolders = {};
u55.EntityList = nil;

function u55.new() -- Line: 479
    -- upvalues: u55 (copy)
    return setmetatable({}, u55);
end;

function u55.Initiate(u57, u58) -- Line: 483
    -- upvalues: Attribute (copy), u2 (ref), u55 (copy), migrateAttributes (copy), verifyAttribute (copy), Attributes (copy), u3 (copy), script_Emitter (copy), NewSpawnRandomizers (copy)
    u57.Config = u58;
    local Attribute3 = u58:GetAttribute("Version");

    if typeof(Attribute3) == "number" and Attribute < Attribute3 then
        error(tostring(u57) .. ` Cannot load emitter from a newer version. Please update the plugin and install the new client! ({u58:GetAttribute("Version")} > {Attribute})`);
    end;

    u57.ValidAncestry = false;
    u57.Events = {};
    u57.Bindables = {};
    u57.Cache = {};
    u57.CacheCount = 0;
    u57.Particles = {};
    u57.ParticleCount = 0;
    u57.Time = 0;
    u57.NextSpawn = 0;
    u57.LastPosition = nil;
    u57.LastRotation = nil;
    local Folder = Instance.new("Folder");
    Folder.Name = "Particles_" .. u58.Name;
    Folder.Archivable = false;
    Folder:AddTag("Emitter2D_ParticleFolder");
    Folder:SetAttribute("Owner", u2);
    local Frame = Instance.new("Frame");
    Frame.Name = "ParticleFrame";
    Frame.Interactable = false;
    Frame.BackgroundTransparency = 1;
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.Parent = Folder;
    u57.Events.ParticleFolderDestroyed = Folder.Destroying:Connect(function() -- Line: 527
        -- upvalues: u57 (copy)
        u57:Destroy();
    end);
    u57.Events.ConfigNameChanged = u58:GetPropertyChangedSignal("Name"):Connect(function() -- Line: 531
        -- upvalues: Folder (copy), u58 (copy)
        Folder.Name = "Particles_" .. u58.Name;
    end);
    u57.ParticleFolder = Folder;
    u57.ParticleFrame = Frame;
    u55.ParticleFolders[Folder] = u58;
    Folder.Parent = u58;
    local Attributes2 = u58:GetAttributes();
    migrateAttributes(Attributes2);

    for i in u58:GetAttributes() do
        if Attributes2[i] == nil then
            u58:SetAttribute(i, nil);
        end;
    end;

    for i, v in Attributes2 do
        u58:SetAttribute(i, v);
    end;

    local function updateAttribute(p59, p60) -- Line: 560
        -- upvalues: u58 (copy), verifyAttribute (ref), Attributes (ref), Attributes2 (copy), u57 (copy), u3 (ref)
        local v61 = p60 or u58:GetAttribute(p59);
        local v62, v63 = verifyAttribute(p59, v61);

        if v62 == "__VERIFY_FAILED" then
            local v64 = Attributes[p59];

            if not Attributes2.SilenceWarnings then
                if v63 == "InvalidEnum" then
                    warn(tostring(u57) .. ` '{tostring(v61)}' is not a valid value for attribute '{p59}'`);
                    warn((`Valid values for {p59} are '{table.concat(u3[p59], "\', \'")}'`));
                elseif v63 == "InvalidType" then
                    warn(tostring(u57) .. ` '{typeof(v61)}' is not a valid type for attribute '{p59}'`);
                else
                    warn(tostring(u57) .. ` Invalid value for attribute '{p59}'` .. (not v63 and "" or `: {v63}`));
                end;

                warn((`Attribute has been reset to default value. ({tostring(v64)})`));
            end;

            u58:SetAttribute(p59, v64);

            return;
        end;

        if v62 == v61 then
            Attributes2[p59] = v61;

            return;
        end;

        if v63 then
            warn(tostring(u57) .. ` {v63}`);
        end;

        u58:SetAttribute(p59, v62);
    end;

    u57.Events.AttributeChanged = u58.AttributeChanged:Connect(updateAttribute);
    updateAttribute("Version");

    for i, v in Attributes2 do
        if i ~= "Version" then
            updateAttribute(i, v);
        end;
    end;

    for i, v in script_Emitter:GetAttributes() do
        if Attributes2[i] == nil then
            warn(("%s Missing attribute \'%s\', value has been set to default (%s)"):format(tostring(u57), i, (tostring(v))));
            u58:SetAttribute(i, v);
        end;
    end;

    u57.Attributes = Attributes2;
    u57.SpawnRandomizers = NewSpawnRandomizers();

    local function v65() -- Line: 612
        -- upvalues: u57 (copy), Attributes2 (copy)
        u57.Time = 0;
        u57.NextSpawn = Attributes2.EmissionRate.Min > 0 and 0 or (1 / 0);
    end;

    u57.Time = 0;
    u57.NextSpawn = Attributes2.EmissionRate.Min > 0 and 0 or (1 / 0);
    u57.Events.RateChanged = u58:GetAttributeChangedSignal("EmissionRate"):Connect(v65);
    u57.Events.EnabledChanged = u58:GetAttributeChangedSignal("Enabled"):Connect(v65);
    u57.Events.TimeScaleChanged = u58:GetAttributeChangedSignal("TimeScale"):Connect(v65);

    local function UpdateRenderable() -- Line: 626
        -- upvalues: u58 (copy), u55 (ref), u57 (copy), Attributes2 (copy)
        local u66 = u58:FindFirstAncestorWhichIsA("GuiObject");
        local v67 = u58:FindFirstAncestorWhichIsA("LayerCollector");
        local v68 = u66 ~= nil and (v67 ~= nil and (u58:IsDescendantOf(u55.PlayerGui) ~= false or u58:IsDescendantOf(workspace) ~= false));

        if v68 then
            local Parent = u58.Parent;

            while Parent ~= nil do
                if not (Parent:IsA("GuiBase2d") or Parent:IsA("Folder")) then
                    if Parent ~= u55.PlayerGui and Parent ~= workspace then
                        v68 = false;
                    end;

                    break;
                end;

                Parent = Parent.Parent;
            end;
        end;

        if v68 then
            u57.Time = 0;
            u57.NextSpawn = Attributes2.EmissionRate.Min > 0 and 0 or (1 / 0);
            u57.ZIndexBehavior = v67.ZIndexBehavior;
            u57.AbsoluteRotation = u66.AbsoluteRotation;
            u57.AbsolutePosition = u66.AbsolutePosition;
            u57.AbsoluteSize = u66.AbsoluteSize;
            u57.LastPosition = nil;
            u57.LastRotation = nil;

            if u57.AncestorEvents then
                for _, v in u57.AncestorEvents do
                    for _, v2 in v do
                        v2:Disconnect();
                    end;
                end;
            end;

            u57.AncestorEvents = {};
            u57.NotVisibleCount = 0;
            u57.ClipCount = 0;
            local u69 = u66;

            while u66 do
                if u66:IsA("GuiObject") or u66:IsA("LayerCollector") then
                    local u70 = {};
                    local u71 = true;

                    local function UpdateVisible(p72: boolean) -- Line: 698
                        -- upvalues: u71 (ref), u57 (ref)
                        if p72 then
                            if u71 == false then
                                u71 = true;
                                local v73 = u57;
                                v73.NotVisibleCount = v73.NotVisibleCount - 1;
                            end;
                        elseif u71 == true then
                            u71 = false;
                            local v74 = u57;
                            v74.NotVisibleCount = v74.NotVisibleCount + 1;
                        end;
                    end;

                    if u66:IsA("GuiObject") then
                        u70.VisibleChanged = u66:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 713
                            -- upvalues: u66 (copy), u71 (ref), u57 (ref)
                            if u66.Visible then
                                if u71 == false then
                                    u71 = true;
                                    local v75 = u57;
                                    v75.NotVisibleCount = v75.NotVisibleCount - 1;
                                end;
                            elseif u71 == true then
                                u71 = false;
                                local v76 = u57;
                                v76.NotVisibleCount = v76.NotVisibleCount + 1;
                            end;
                        end);

                        if u66.Visible then
                            if u71 == false then
                                u71 = true;
                                local v77 = u57;
                                v77.NotVisibleCount = v77.NotVisibleCount - 1;
                            end;
                        elseif u71 == true then
                            u71 = false;
                            local v78 = u57;
                            v78.NotVisibleCount = v78.NotVisibleCount + 1;
                        end;
                    elseif u66:IsA("LayerCollector") then
                        u70.VisibleChanged = u66:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 718
                            -- upvalues: u66 (copy), u71 (ref), u57 (ref)
                            if u66.Enabled then
                                if u71 == false then
                                    u71 = true;
                                    local v79 = u57;
                                    v79.NotVisibleCount = v79.NotVisibleCount - 1;
                                end;
                            elseif u71 == true then
                                u71 = false;
                                local v80 = u57;
                                v80.NotVisibleCount = v80.NotVisibleCount + 1;
                            end;
                        end);
                        u70.ZIndexBehaviorChanged = u66:GetPropertyChangedSignal("ZIndexBehavior"):Connect(function() -- Line: 721
                            -- upvalues: u57 (ref), u66 (copy)
                            u57.ZIndexBehavior = u66.ZIndexBehavior;
                        end);

                        if u66.Enabled then
                            if u71 == false then
                                u71 = true;
                                local v81 = u57;
                                v81.NotVisibleCount = v81.NotVisibleCount - 1;
                            end;
                        elseif u71 == true then
                            u71 = false;
                            local v82 = u57;
                            v82.NotVisibleCount = v82.NotVisibleCount + 1;
                        end;
                    end;

                    if u66 ~= u69 and (Attributes2.IgnoreClipsDescendants == false and u66:IsA("GuiObject")) then
                        local u83 = false;

                        local function CheckClipped() -- Line: 730
                            -- upvalues: u69 (copy), u66 (copy), u83 (ref), u57 (ref)
                            local AbsolutePosition = u69.AbsolutePosition;
                            local AbsoluteSize = u69.AbsoluteSize;
                            local AbsolutePosition2 = u66.AbsolutePosition;
                            local AbsoluteSize2 = u66.AbsoluteSize;

                            if u83 ~= (((AbsolutePosition2.x > AbsolutePosition.x + AbsoluteSize.x or (AbsolutePosition2.x + AbsoluteSize2.x < AbsolutePosition.x or AbsolutePosition2.y > AbsolutePosition.y + AbsoluteSize.y)) and true or AbsolutePosition2.y + AbsoluteSize2.y < AbsolutePosition.y) and true or false) then
                                if u83 then
                                    u83 = false;
                                    local v84 = u57;
                                    v84.ClipCount = v84.ClipCount - 1;

                                    return;
                                end;

                                u83 = true;
                                local v85 = u57;
                                v85.ClipCount = v85.ClipCount + 1;
                            end;
                        end;

                        local function UpdateClipsDescendants() -- Line: 749
                            -- upvalues: u66 (copy), u70 (copy), CheckClipped (copy), u69 (copy), u83 (ref), u57 (ref)
                            if u66:IsA("GuiObject") == false or u66.ClipsDescendants then
                                u70.SizeChanged = u66:GetPropertyChangedSignal("AbsoluteSize"):Connect(CheckClipped);
                                u70.ParentPositionChanged = u69:GetPropertyChangedSignal("Position"):Connect(CheckClipped);
                                local AbsolutePosition = u69.AbsolutePosition;
                                local AbsoluteSize = u69.AbsoluteSize;
                                local AbsolutePosition2 = u66.AbsolutePosition;
                                local AbsoluteSize2 = u66.AbsoluteSize;

                                if u83 ~= (((AbsolutePosition2.x > AbsolutePosition.x + AbsoluteSize.x or (AbsolutePosition2.x + AbsoluteSize2.x < AbsolutePosition.x or AbsolutePosition2.y > AbsolutePosition.y + AbsoluteSize.y)) and true or AbsolutePosition2.y + AbsoluteSize2.y < AbsolutePosition.y) and true or false) then
                                    if u83 then
                                        u83 = false;
                                        local v86 = u57;
                                        v86.ClipCount = v86.ClipCount - 1;

                                        return;
                                    end;

                                    u83 = true;
                                    local v87 = u57;
                                    v87.ClipCount = v87.ClipCount + 1;
                                end;
                            else
                                if u70.SizeChanged then
                                    u70.SizeChanged:Disconnect();
                                end;

                                if u70.ParentPositionChanged then
                                    u70.ParentPositionChanged:Disconnect();
                                end;

                                if u83 then
                                    u83 = false;
                                    local v88 = u57;
                                    v88.ClipCount = v88.ClipCount - 1;
                                end;
                            end;
                        end;

                        u70.ClipsDescendantsChanged = u66:GetPropertyChangedSignal("ClipsDescendants"):Connect(UpdateClipsDescendants);
                        UpdateClipsDescendants();
                    end;

                    u57.AncestorEvents[u66] = u70;
                end;

                u66 = u66.Parent;
            end;
        else
            if u57.AncestorEvents then
                for _, v in u57.AncestorEvents do
                    for _, v2 in v do
                        v2:Disconnect();
                    end;
                end;

                u57.AncestorEvents = nil;
            end;

            u57:ClearAllParticles();

            if u58:IsDescendantOf(u55.PlayerGui) or u58:IsDescendantOf(workspace) then
                warn(tostring(u57) .. " Emitter must be parented to a gui object!");
            end;
        end;

        u57.ValidAncestry = v68;
    end;

    u57.Events.AncestryChanged = u58.AncestryChanged:Connect(UpdateRenderable);
    u57.Events.IgnoreClipsDescendantsChanged = u58:GetAttributeChangedSignal("IgnoreClipsDescendants"):Connect(UpdateRenderable);
    UpdateRenderable();
    local v89 = u58:FindFirstChild("Emit") or Instance.new("BindableEvent");
    u57.Events.EmitFired = v89.Event:Connect(function(p90) -- Line: 804
        -- upvalues: u57 (copy)
        if u57.ValidAncestry then
            for i = 1, p90 or 1 do
                u57:SpawnParticle();
                local _ = i;
            end;

            return;
        end;

        warn(tostring(u57) .. "Cannot emit particles while emitter is inactive. Make sure the emitter is parented to a gui in the players PlayerGui.");
    end);
    v89.Name = "Emit";
    v89.Archivable = false;
    v89.Parent = u58;
    table.insert(u57.Bindables, v89);
    local v91 = u58:FindFirstChild("TimeStep") or Instance.new("BindableEvent");
    u57.Events.TimeStepFired = v91.Event:Connect(function(p92) -- Line: 824
        -- upvalues: u57 (copy)
        if u57.ValidAncestry then
            u57:Update(p92);

            return;
        end;

        warn(tostring(u57) .. "Cannot update time while emitter is inactive. Make sure the emitter is parented to a gui in the players PlayerGui.");
    end);
    v91.Name = "TimeStep";
    v91.Archivable = false;
    v91.Parent = u58;
    table.insert(u57.Bindables, v91);
    local v93 = u58:FindFirstChild("SetSeeds") or Instance.new("BindableEvent");
    u57.Events.SetSeedsFired = v93.Event:Connect(function(p94: table) -- Line: 842
        -- upvalues: u57 (copy)
        local v95 = typeof(p94) == "table";
        assert(v95, "First argument must be a table of seeds with the keys being the seed names and the values being the seed number.");
        local v96 = false;

        for i, v in p94 do
            if u57.SpawnRandomizers[i] then
                u57.SpawnRandomizers[i] = Random.new(v);
            else
                warn((`Failed to set seed: '{tostring(i)}' is not a valid seed key!`));
                v96 = true;
            end;
        end;

        if v96 then
            local v97 = "";

            for i, _ in u57.SpawnRandomizers do
                v97 = v97 .. `{i}, `;
            end;

            warn((`Valid seed keys: {v97:sub(1, -3)}`));
        end;
    end);
    v93.Name = "SetSeeds";
    v93.Archivable = false;
    v93.Parent = u58;
    table.insert(u57.Bindables, v93);
    local v98 = u58:FindFirstChild("Clear") or Instance.new("BindableEvent");
    u57.Events.ClearFired = v98.Event:Connect(function() -- Line: 872
        -- upvalues: u57 (copy)
        u57:ClearAllParticles();
    end);
    v98.Name = "Clear";
    v98.Archivable = false;
    v98.Parent = u58;
    table.insert(u57.Bindables, v98);
    u55.Particles[u58] = u57;
end;

function u55.SpawnParticle(p99, p100, p101) -- Line: 887
    -- upvalues: ellipseNormalAtPoint (copy), u5 (copy), generateSequence (copy), u1 (copy)
    local Attributes2 = p99.Attributes;
    local SpawnRandomizers = p99.SpawnRandomizers;
    local EmissionDirection = Attributes2.EmissionDirection;
    local Parent = p99.Config.Parent;
    local v102 = p99.Cache[p99.CacheCount];

    if v102 then
        p99.Cache[p99.CacheCount] = nil;
        p99.CacheCount = p99.CacheCount - 1;
    else
        v102 = Instance.new("ImageLabel");
    end;

    v102.Name = "Particle";
    v102.Image = Attributes2.Texture;
    v102.Archivable = false;
    v102.Interactable = false;
    v102.BackgroundTransparency = 1;
    v102.AnchorPoint = Vector2.new(0.5, 0.5);
    v102.ResampleMode = Enum.ResamplerMode[Attributes2.ResampleMode];
    local v103 = {
        Time = 0,
        ParticleGui = v102,
        ParentGui = Parent,
        Events = {},
        Position = p100,
        Velocity = p101,
        Size = Attributes2.Size.Min + (Attributes2.Size.Max - Attributes2.Size.Min) * SpawnRandomizers.Size:NextNumber(),
        Depth = Attributes2.Depth.Min + (Attributes2.Depth.Max - Attributes2.Depth.Min) * SpawnRandomizers.Depth:NextNumber(),
        LifeTime = Attributes2.LifeTime.Min + (Attributes2.LifeTime.Max - Attributes2.LifeTime.Min) * SpawnRandomizers.LifeTime:NextNumber(),
        Rotation = Attributes2.Rotation.Min + (Attributes2.Rotation.Max - Attributes2.Rotation.Min) * SpawnRandomizers.Rotation:NextNumber(),
        RotationSpeed = Attributes2.RotationSpeed.Min + (Attributes2.RotationSpeed.Max - Attributes2.RotationSpeed.Min) * SpawnRandomizers.RotationSpeed:NextNumber()
    };

    if p100 == nil then
        local _ = p99.AbsoluteRotation;
        local _ = p99.AbsolutePosition;
        local AbsoluteSize = p99.AbsoluteSize;
        local Position = SpawnRandomizers.Position;

        if Attributes2.EmissionShape == "Rectangle" then
            if Attributes2.EmissionShapeStyle == "Volume" then
                p100 = Vector2.new(AbsoluteSize.X * Position:NextNumber(), AbsoluteSize.Y * Position:NextNumber());
            elseif Attributes2.EmissionShapeStyle == "Surface" then
                local v104 = Position:NextNumber() <= AbsoluteSize.Y / (AbsoluteSize.X + AbsoluteSize.Y);
                local v105 = Position:NextInteger(0, 1);
                local Vector2_new = Vector2.new;
                local v106;

                if v104 then
                    v106 = AbsoluteSize.X * v105;
                else
                    v106 = AbsoluteSize.X * Position:NextNumber();
                end;

                local v107;

                if v104 then
                    v107 = AbsoluteSize.Y * Position:NextNumber();
                else
                    v107 = AbsoluteSize.Y * v105;
                end;

                p100 = Vector2_new(v106, v107);

                if Attributes2.EmissionDirectionMode == "FromSurface" then
                    if v104 then
                        if v105 == 0 then
                            EmissionDirection = EmissionDirection - 90;
                        else
                            EmissionDirection = EmissionDirection + 90;
                        end;
                    elseif v105 == 0 then
                        EmissionDirection = EmissionDirection + 0;
                    else
                        EmissionDirection = EmissionDirection + 180;
                    end;
                end;
            else
                error(tostring(p99) .. "Invalid EmissionShapeStyle");
            end;
        elseif Attributes2.EmissionShape == "Point" then
            p100 = AbsoluteSize * 0.5;

            if Attributes2.EmissionDirectionMode == "FromSurface" then
                EmissionDirection = EmissionDirection + SpawnRandomizers.Rotation:NextNumber(0, 360);
            end;
        elseif Attributes2.EmissionShape == "Oval" then
            local v108 = 360 * Position:NextNumber();
            local math_rad_ret = math.rad(v108);
            local v109 = Attributes2.EmissionShapeStyle ~= "Volume" and 0.5 or 0.5 * Position:NextNumber() ^ 0.5;
            p100 = AbsoluteSize * Vector2.new(0.5 + math.cos(math_rad_ret) * v109, 0.5 + math.sin(math_rad_ret) * v109);

            if Attributes2.EmissionDirectionMode == "FromSurface" then
                local Vector2_new_ret = Vector2.new(ellipseNormalAtPoint(AbsoluteSize.X, AbsoluteSize.Y, p100.X - AbsoluteSize.X / 2, p100.Y - AbsoluteSize.Y / 2));
                local math_atan2_ret = math.atan2(Vector2_new_ret.X, -Vector2_new_ret.Y);
                local math_deg_ret = math.deg(math_atan2_ret);
                EmissionDirection = EmissionDirection + (math_deg_ret < (1 / 0) == false and 0 or math_deg_ret);
            end;
        else
            error(tostring(p99) .. "Invalid EmissionShape");
        end;

        v103.Position = p100;
    end;

    if Attributes2.EmissionDirectionMode == "FromCenter" then
        local Unit = (v103.Position - Parent.AbsoluteSize / 2).Unit;
        local math_atan2_ret = math.atan2(Unit.X, -Unit.Y);
        local math_deg_ret = math.deg(math_atan2_ret);
        EmissionDirection = EmissionDirection + (math_deg_ret < (1 / 0) == false and 0 or math_deg_ret);
    end;

    if p101 == nil then
        local v110 = Attributes2.SpreadAngle * (SpawnRandomizers.SpreadAngle:NextNumber() - 0.5) * 2;
        local math_rad_ret = math.rad(EmissionDirection - 90 + v110);
        local v111 = Attributes2.Speed.Min + (Attributes2.Speed.Max - Attributes2.Speed.Min) * SpawnRandomizers.Speed:NextNumber();
        v103.Velocity = Vector2.new(math.cos(math_rad_ret) * v111, math.sin(math_rad_ret) * v111);
    end;

    local FlipbookFramerate = Attributes2.FlipbookFramerate;
    v103.FlipbookFramerate = FlipbookFramerate.Min + SpawnRandomizers.FlipbookFramerate:NextNumber() * (FlipbookFramerate.Max - FlipbookFramerate.Min);

    if Attributes2.FlipbookStartRandom then
        v103.FlipbookStartFrame = SpawnRandomizers.FlipbookStartRandom:NextNumber(1, u5[Attributes2.FlipbookLayout]);
    else
        v103.FlipbookStartFrame = 1;
    end;

    v103.FlipbookFrame = v103.FlipbookStartFrame;
    v103.ScaleSequence = generateSequence(Attributes2.Scale, SpawnRandomizers.Scale:NextNumber());
    v103.ScaleSequenceIndex = 1;
    v103.SquashSequence = generateSequence(Attributes2.Squash, SpawnRandomizers.Squash:NextNumber());
    v103.SquashSequenceIndex = 1;
    v103.TransparencySequence = generateSequence(Attributes2.Transparency, SpawnRandomizers.Transparency:NextNumber());
    v103.TransparencySequenceIndex = 1;
    v103.ColorSequence = generateSequence(Attributes2.Color, SpawnRandomizers.Color:NextNumber());
    v103.ColorSequenceIndex = 1;

    if Attributes2.Depth.Min ~= Attributes2.Depth.Max then
        v103.DepthTransparencySequence = generateSequence(Attributes2.DepthTransparency, SpawnRandomizers.DepthTransparency:NextNumber());
        v103.DepthTransparencySequenceIndex = 1;
    end;

    p99.Particles[v102] = v103;
    p99.ParticleCount = p99.ParticleCount + 1;

    if u1 then
        v102:AddTag("Emitter2D_Particle");
    end;

    return v103;
end;

function u55.UpdateParticle(p112, p113, p114) -- Line: 1062
    -- upvalues: u5 (copy)
    local Attributes2 = p112.Attributes;
    local ParticleGui = p113.ParticleGui;
    local _ = p113.ParentGui;
    local MasterScale = Attributes2.MasterScale;
    local MasterScale2 = Attributes2.MasterScale;
    local Depth = p113.Depth;

    if Depth ~= 0 then
        local v115;

        if Depth > 0 then
            v115 = 1 / (Depth + 1);
        else
            v115 = -Depth + 1;
        end;

        MasterScale = MasterScale * v115;
        MasterScale2 = MasterScale2 * v115;
    end;

    p113.Time = p113.Time + p114;
    local v116 = p113.Time / p113.LifeTime;

    if v116 > 1 then
        return p112:RemoveParticle(p113);
    end;

    if p112.AbsoluteRotation == 0 then
        p113.Velocity = p113.Velocity + Attributes2.Acceleration * p114;
    else
        p113.Velocity = p113.Velocity + p112.WorldRight * (Attributes2.Acceleration.X * p114);
        p113.Velocity = p113.Velocity + p112.WorldDown * (Attributes2.Acceleration.Y * p114);
    end;

    local v117;

    if Attributes2.Drag == 0 then
        v117 = 1;
    elseif Attributes2.Drag > 0 then
        v117 = 0.5 ^ (1 / (1 / p114 / Attributes2.Drag));
    else
        v117 = 1.5 ^ (1 / (1 / p114 / -Attributes2.Drag));
    end;

    p113.Velocity = p113.Velocity * v117;
    p113.Position = p113.Position + p113.Velocity * MasterScale2 * p114;
    ParticleGui.Position = UDim2.fromOffset(math.round(p113.Position.X), (math.round(p113.Position.Y)));
    p113.Rotation = p113.Rotation + p113.RotationSpeed * p114;

    if Attributes2.Orientation == "Normal" then
        ParticleGui.Rotation = p113.Rotation;
    elseif Attributes2.Orientation == "VelocityParallel" then
        local Rotation = p113.Rotation;
        local Unit = p113.Velocity.Unit;
        local math_atan2_ret = math.atan2(Unit.X, -Unit.Y);
        local math_deg_ret = math.deg(math_atan2_ret);
        ParticleGui.Rotation = Rotation + (math_deg_ret < (1 / 0) == false and 0 or math_deg_ret) + 90;
    elseif Attributes2.Orientation == "VelocityPerpendicular" then
        local Rotation = p113.Rotation;
        local Unit = p113.Velocity.Unit;
        local math_atan2_ret = math.atan2(Unit.X, -Unit.Y);
        local math_deg_ret = math.deg(math_atan2_ret);
        ParticleGui.Rotation = Rotation + (math_deg_ret < (1 / 0) == false and 0 or math_deg_ret);
    else
        error(tostring(p112) .. "Invalid Orientation");
    end;

    local SquashSequence = p113.SquashSequence;
    local SquashSequenceIndex = p113.SquashSequenceIndex;
    local v118 = SquashSequence[SquashSequenceIndex + 1];

    while v118.Time < v116 do
        SquashSequenceIndex = SquashSequenceIndex + 1;
        v118 = SquashSequence[SquashSequenceIndex + 1];
    end;

    local v119 = SquashSequence[SquashSequenceIndex];
    p113.SquashSequenceIndex = SquashSequenceIndex;
    local v120 = 6 * (v119.Value + (v118.Value - v119.Value) * ((v116 - v119.Time) / (v118.Time - v119.Time)) - 0.5);
    local ScaleSequence = p113.ScaleSequence;
    local ScaleSequenceIndex = p113.ScaleSequenceIndex;
    local v121 = ScaleSequence[ScaleSequenceIndex + 1];

    while v121.Time < v116 do
        ScaleSequenceIndex = ScaleSequenceIndex + 1;
        v121 = ScaleSequence[ScaleSequenceIndex + 1];
    end;

    local v122 = ScaleSequence[ScaleSequenceIndex];
    p113.ScaleSequenceIndex = ScaleSequenceIndex;
    local v123 = (v122.Value + (v121.Value - v122.Value) * ((v116 - v122.Time) / (v121.Time - v122.Time))) * p113.Size * MasterScale;

    if Attributes2.SizeConstraint == "RelativeXX" then
        local v124;

        if Attributes2.UseScreenSize then
            v124 = workspace.CurrentCamera.ViewportSize.X;
        else
            v124 = p112.AbsoluteSize.X;
        end;

        local _ = MasterScale2 * (v124 / 150);
        v123 = v123 * (v124 / 150);
    elseif Attributes2.SizeConstraint == "RelativeYY" then
        local v125;

        if Attributes2.UseScreenSize then
            v125 = workspace.CurrentCamera.ViewportSize.Y;
        else
            v125 = p112.AbsoluteSize.Y;
        end;

        local _ = MasterScale2 * (v125 / 150);
        v123 = v123 * (v125 / 150);
    elseif Attributes2.SizeConstraint == "RelativeMin" then
        local v126;

        if Attributes2.UseScreenSize then
            v126 = workspace.CurrentCamera.ViewportSize.X;
        else
            v126 = p112.AbsoluteSize.X;
        end;

        local v127;

        if Attributes2.UseScreenSize then
            v127 = workspace.CurrentCamera.ViewportSize.Y;
        else
            v127 = p112.AbsoluteSize.Y;
        end;

        local math_min_ret = math.min(v126, v127);
        local _ = MasterScale2 * (math_min_ret / 150);
        v123 = v123 * (math_min_ret / 150);
    elseif Attributes2.SizeConstraint == "RelativeMax" then
        local v128;

        if Attributes2.UseScreenSize then
            v128 = workspace.CurrentCamera.ViewportSize.X;
        else
            v128 = p112.AbsoluteSize.X;
        end;

        local v129;

        if Attributes2.UseScreenSize then
            v129 = workspace.CurrentCamera.ViewportSize.Y;
        else
            v129 = p112.AbsoluteSize.Y;
        end;

        local math_max_ret = math.max(v128, v129);
        local _ = MasterScale2 * (math_max_ret / 150);
        v123 = v123 * (math_max_ret / 150);
    end;

    local v130 = math.abs(v120) + 1;
    local v131 = 1 / v130;
    local v132;

    if v120 >= 0 then
        v132 = Vector2.new(v123 * v131, v123 * v130);
    else
        v132 = Vector2.new(v123 * v130, v123 * v131);
    end;

    if Attributes2.UseJitterFix then
        ParticleGui.Size = UDim2.fromOffset(math.round(v132.X / 2) * 2 + -1, math.round(v132.Y / 2) * 2 + -1);
    else
        ParticleGui.Size = UDim2.fromOffset(math.round(v132.X), (math.round(v132.Y)));
    end;

    local v133;

    if p113.DepthTransparencySequence then
        local DepthTransparencySequence = p113.DepthTransparencySequence;
        local DepthTransparencySequenceIndex = p113.DepthTransparencySequenceIndex;
        local v134 = DepthTransparencySequence[DepthTransparencySequenceIndex + 1];

        while v134.Time < v116 do
            DepthTransparencySequenceIndex = DepthTransparencySequenceIndex + 1;
            v134 = DepthTransparencySequence[DepthTransparencySequenceIndex + 1];
        end;

        local v135 = DepthTransparencySequence[DepthTransparencySequenceIndex];
        p113.DepthTransparencySequenceIndex = DepthTransparencySequenceIndex;
        local Depth2 = Attributes2.Depth;
        v133 = (v135.Value + (v134.Value - v135.Value) * ((v116 - v135.Time) / (v134.Time - v135.Time))) * ((p113.Depth - Depth2.Min) / (Depth2.Max - Depth2.Min));
    else
        v133 = 0;
    end;

    local TransparencySequence = p113.TransparencySequence;
    local TransparencySequenceIndex = p113.TransparencySequenceIndex;
    local v136 = TransparencySequence[TransparencySequenceIndex + 1];

    while v136.Time < v116 do
        TransparencySequenceIndex = TransparencySequenceIndex + 1;
        v136 = TransparencySequence[TransparencySequenceIndex + 1];
    end;

    local v137 = TransparencySequence[TransparencySequenceIndex];
    p113.TransparencySequenceIndex = TransparencySequenceIndex;
    local v138 = v137.Value + (v136.Value - v137.Value) * ((v116 - v137.Time) / (v136.Time - v137.Time));
    ParticleGui.ImageTransparency = v138 + (1 - v138) * v133;
    local ColorSequence2 = p113.ColorSequence;
    local ColorSequenceIndex = p113.ColorSequenceIndex;
    local v139 = ColorSequence2[ColorSequenceIndex + 1];

    while v139.Time < v116 do
        ColorSequenceIndex = ColorSequenceIndex + 1;
        v139 = ColorSequence2[ColorSequenceIndex + 1];
    end;

    local v140 = ColorSequence2[ColorSequenceIndex];
    p113.ColorSequenceIndex = ColorSequenceIndex;
    ParticleGui.ImageColor3 = v140.Value:Lerp(v139.Value, (v116 - v140.Time) / (v139.Time - v140.Time));
    local FlipbookLayout = Attributes2.FlipbookLayout;

    if FlipbookLayout == "None" then
        ParticleGui.ImageRectSize = Vector2.zero;
        ParticleGui.ImageRectOffset = Vector2.zero;
    else
        local FlipbookMode = Attributes2.FlipbookMode;
        local v141 = u5[FlipbookLayout];
        local v142 = v141 ^ 2;
        local v143 = Attributes2.FlipbookResolution / v141;
        local FlipbookFrame = p113.FlipbookFrame;
        local FlipbookStartFrame = p113.FlipbookStartFrame;

        if FlipbookMode == "OneShot" then
            FlipbookFrame = FlipbookStartFrame + math.ceil(v116 * (1 + v142 - FlipbookStartFrame)) - 1;
        elseif FlipbookMode == "Loop" then
            FlipbookFrame = 1 + (FlipbookStartFrame + (math.floor(p113.Time * p113.FlipbookFramerate) + 1) - 1) % v142;
        elseif FlipbookMode == "Random" then
            if math.floor(p113.Time * p113.FlipbookFramerate) + 1 ~= math.floor((p113.Time - p114) * p113.FlipbookFramerate) + 1 then
                FlipbookFrame = math.random(1, v142);
            end;
        elseif FlipbookMode == "PingPong" then
            local v144 = FlipbookStartFrame + (math.floor(p113.Time * p113.FlipbookFramerate) + 1);
            FlipbookFrame = 1 + (v144 - 1) % v142;

            if math.floor((v144 - 1) / v142) % 2 == 1 then
                FlipbookFrame = 1 + (v142 - FlipbookFrame);
            end;
        end;

        local math_ceil_ret = math.ceil(v141 * FlipbookFrame / v141 ^ 2);
        ParticleGui.ImageRectSize = Vector2.new(v143, v143);
        ParticleGui.ImageRectOffset = Vector2.new((1 + (FlipbookFrame - 1) % v141 - 1) * v143, (math_ceil_ret - 1) * v143);
        p113.FlipbookFrame = FlipbookFrame;
    end;

    ParticleGui.Visible = true;
    ParticleGui.ZIndex = Attributes2.ZIndex;
    ParticleGui.Parent = p112.ParticleFrame;
end;

function u55.Update(p145, p146) -- Line: 1278
    -- upvalues: UserGameSettings (copy)
    local Attributes2 = p145.Attributes;
    local v147 = p145.Config:FindFirstAncestorWhichIsA("GuiObject");
    p145.Time = p145.Time + p146;
    local AbsoluteRotation = v147.AbsoluteRotation;
    local AbsolutePosition = v147.AbsolutePosition;
    local AbsoluteSize = v147.AbsoluteSize;
    p145.AbsoluteRotation = AbsoluteRotation;
    p145.AbsolutePosition = AbsolutePosition;
    p145.AbsoluteSize = AbsoluteSize;
    local v148;

    if p145.LastPosition and AbsolutePosition ~= p145.LastPosition then
        v148 = AbsolutePosition - p145.LastPosition;
    else
        v148 = nil;
    end;

    local v149;

    if p145.LastRotation and AbsoluteRotation ~= p145.LastRotation then
        v149 = AbsoluteRotation - p145.LastRotation;
    else
        v149 = nil;
    end;

    local v150;

    if p145.LastSize and AbsoluteSize ~= p145.LastSize then
        v150 = Vector2.new(AbsoluteSize.X / p145.LastSize.X, AbsoluteSize.Y / p145.LastSize.Y);
    else
        v150 = nil;
    end;

    if v149 or (p145.WorldDown == nil or p145.WorldRight == nil) then
        local math_rad_ret = math.rad(-AbsoluteRotation + 180 - 90);
        p145.WorldDown = Vector2.new(math.cos(math_rad_ret), (math.sin(math_rad_ret)));
        local math_rad_ret2 = math.rad(-AbsoluteRotation + 90 - 90);
        p145.WorldRight = Vector2.new(math.cos(math_rad_ret2), (math.sin(math_rad_ret2)));
    end;

    if Attributes2.LockedToGui then
        if v150 then
            for _, v in p145.Particles do
                v.Position = v.Position * v150;
            end;
        end;
    else
        if v149 then
            local v151 = AbsoluteSize / 2;

            for _, v in p145.Particles do
                local v152 = v.Position - v151;
                local Magnitude = v152.Magnitude;
                local math_atan2_ret = math.atan2(v152.X, -v152.Y);
                local math_deg_ret = math.deg(math_atan2_ret);
                local math_rad_ret = math.rad((math_deg_ret < (1 / 0) == false and 0 or math_deg_ret) - v149 - 90);
                v.Position = v151 + Vector2.new(math.cos(math_rad_ret), (math.sin(math_rad_ret))) * Magnitude;

                if Attributes2.Orientation == "Normal" then
                    v.Rotation = v.Rotation - v149;
                end;

                local Velocity = v.Velocity;
                local Magnitude2 = Velocity.Magnitude;
                local math_atan2_ret2 = math.atan2(Velocity.X, -Velocity.Y);
                local math_deg_ret2 = math.deg(math_atan2_ret2);
                local math_rad_ret2 = math.rad((math_deg_ret2 < (1 / 0) == false and 0 or math_deg_ret2) - v149 - 90);
                v.Velocity = Vector2.new(math.cos(math_rad_ret2), (math.sin(math_rad_ret2))) * Magnitude2;
            end;
        end;

        if v148 then
            if AbsoluteRotation == 0 then
                for _, v in p145.Particles do
                    v.Position = v.Position - v148;
                end;
            else
                for _, v in p145.Particles do
                    v.Position = v.Position - p145.WorldRight * v148.X;
                    v.Position = v.Position - p145.WorldDown * v148.Y;
                end;
            end;
        end;
    end;

    p145.LastPosition = AbsolutePosition;
    p145.LastRotation = AbsoluteRotation;
    p145.LastSize = AbsoluteSize;
    p145.ParticleFrame.ZIndex = Attributes2.ZIndex;

    for _, v in p145.Particles do
        p145:UpdateParticle(v, p146);
    end;

    if Attributes2.Enabled then
        local Min = Attributes2.EmissionRate.Min;
        local Max = Attributes2.EmissionRate.Max;

        if Attributes2.IgnoreGraphicsLevel == false then
            local v153 = 0.85 ^ (10 - math.min(UserGameSettings.SavedQualityLevel.Value, 10));
            Min = Min * v153;
            Max = Max * v153;
        end;

        if Attributes2.EmissionRateScaleByArea and Attributes2.EmissionShape ~= "Point" then
            if Attributes2.EmissionShapeStyle == "Volume" then
                local ViewportSize = workspace.CurrentCamera.ViewportSize;
                local v154 = ViewportSize.X * ViewportSize.Y;
                local math_min_ret = math.min(p145.AbsoluteSize.X * p145.AbsoluteSize.Y, v154);

                if Attributes2.EmissionShape == "Oval" then
                    math_min_ret = math_min_ret * 0.7853981633974483;
                end;

                local v155 = 50 * (math_min_ret / v154);
                Min = Min * v155;
                Max = Max * v155;
            elseif Attributes2.EmissionShapeStyle == "Surface" then
                local ViewportSize = workspace.CurrentCamera.ViewportSize;
                local v156 = nil;

                if Attributes2.SizeConstraint == "RelativeXX" then
                    v156 = ViewportSize.X;
                elseif Attributes2.SizeConstraint == "RelativeYY" then
                    v156 = ViewportSize.Y;
                elseif Attributes2.SizeConstraint == "RelativeMin" then
                    v156 = math.min(ViewportSize.Y);
                elseif Attributes2.SizeConstraint == "RelativeMax" then
                    v156 = math.max(ViewportSize.Y);
                end;

                local v157 = 10 * ((p145.AbsoluteSize.X + p145.AbsoluteSize.Y) / 2) / v156;
                Min = Min * v157;
                Max = Max * v157;
            end;
        end;

        p145.NextSpawn = math.max(p145.NextSpawn, p145.Time - 0.2);

        while p145.Time > p145.NextSpawn do
            local v158 = p145:SpawnParticle();

            if v148 then
                v158.Velocity = v158.Velocity + v148 * Attributes2.VelocityInheritance / Attributes2.MasterScale;
            end;

            p145:UpdateParticle(v158, p145.Time - p145.NextSpawn);
            local NextSpawn = p145.NextSpawn;
            local math_random_ret = math.random();
            p145.NextSpawn = NextSpawn + 1 / (Min + (Max - Min) * math_random_ret);
        end;
    else
        p145.NextSpawn = p145.Time;
    end;

    if p145.ZIndexBehavior ~= Enum.ZIndexBehavior.Global then
        local Depth = Attributes2.Depth;

        if Depth.Min ~= Depth.Max then
            local table_create_ret = table.create(p145.ParticleCount);
            local v159 = 0;

            for _, v in p145.Particles do
                v159 = v159 + 1;
                table_create_ret[v159] = v;
            end;

            table.sort(table_create_ret, function(p160, p161) -- Line: 1441
                return p160.Depth > p161.Depth;
            end);

            for i, v in table_create_ret do
                v.ParticleGui.ZIndex = Attributes2.ZIndex + i;
            end;
        end;
    end;
end;

function u55.RemoveParticle(p162, p163, p164) -- Line: 1452
    local ParticleGui = p163.ParticleGui;

    if ParticleGui then
        p162.Particles[ParticleGui] = nil;
        p162.ParticleCount = p162.ParticleCount - 1;

        if p164 then
            ParticleGui:Destroy();
        else
            ParticleGui.Visible = false;
            p162.CacheCount = p162.CacheCount + 1;
            p162.Cache[p162.CacheCount] = ParticleGui;
        end;
    end;

    local Events = p163.Events;

    if Events then
        for _, v in Events do
            v:Disconnect();
        end;
    end;
end;

function u55.ClearAllParticles(p165, p166) -- Line: 1475
    for _, v in p165.Particles do
        p165:RemoveParticle(v, p166);
    end;
end;

function u55.Destroy(u167) -- Line: 1481
    -- upvalues: u55 (copy)
    if u167.Config then
        u55.Particles[u167.Config] = nil;
    end;

    if u167.Events then
        for _, v in u167.Events do
            v:Disconnect();
        end;
    end;

    if u167.AncestorEvents then
        for _, v in u167.AncestorEvents do
            for _, v2 in v do
                v2:Disconnect();
            end;
        end;
    end;

    if u167.ParticleFolder then
        u55.ParticleFolders[u167.ParticleFolder] = nil;

        if u167.ParticleFolder.Parent ~= nil then
            task.defer(function() -- Line: 1503
                -- upvalues: u167 (copy)
                u167.ParticleFolder:Destroy();
            end);
        end;
    end;

    if u167.Bindables then
        for _, v in u167.Bindables do
            v:Destroy();
        end;
    end;
end;

local u168 = "Emitter2D_" .. HttpService:GenerateGUID(false);
tick();
RunService:BindToRenderStep(u168, Enum.RenderPriority.First.Value, function(p169) -- Line: 1521
    -- upvalues: u55 (copy)
    for i, v in u55.Particles do
        if u55.GlobalEnabled and (v.ValidAncestry and (v.NotVisibleCount == 0 and (v.Attributes.IgnoreClipsDescendants or v.ClipCount == 0))) then
            v.ParticleFolder.Parent = i.Parent;

            if i:GetAttribute("Paused") == false then
                task.spawn(v.Update, v, p169 * v.Attributes.TimeScale);
            end;
        else
            v.ParticleFolder.Parent = nil;

            if v.ParticleCount > 0 then
                v:ClearAllParticles();
            end;
        end;
    end;
end);

if u1 then
    local u170 = {};
    u55.GlobalEvents.HideForeignParticles = CollectionService:GetInstanceAddedSignal("Emitter2D_Particle"):Connect(function(u171: userdata) -- Line: 1551
        -- upvalues: u2 (ref), u170 (copy)
        local Parent = u171.Parent;

        if Parent then
            Parent = Parent.Parent;
        end;

        if Parent and Parent:GetAttribute("Owner") ~= u2 then
            local v172 = {
                TransparencyChanged = u171:GetPropertyChangedSignal("ImageTransparency"):Connect(function() -- Line: 1556
                    -- upvalues: u171 (copy)
                    u171.ImageTransparency = 1;
                end)
            };
            u171.ImageTransparency = 1;
            u170[u171] = v172;
        end;
    end);
    u55.GlobalEvents.CleanupForeignParticles = CollectionService:GetInstanceRemovedSignal("Emitter2D_Particle"):Connect(function(p173: userdata) -- Line: 1564
        -- upvalues: u170 (copy)
        local v174 = u170[p173];

        if v174 then
            for _, v in v174 do
                v:Disconnect();
            end;

            u170[p173] = nil;
        end;
    end);

    local function CleanUpParticleFolder(p175: userdata) -- Line: 1574
        -- upvalues: u2 (ref), u55 (copy)
        if p175:GetAttribute("Owner") == u2 and u55.ParticleFolders[p175] == nil then
            task.defer(p175.Destroy, p175);
        end;
    end;

    u55.GlobalEvents.RemoveDuplicateFolders = CollectionService:GetInstanceAddedSignal("Emitter2D_ParticleFolder"):Connect(CleanUpParticleFolder);

    for _, v in CollectionService:GetTagged("Emitter2D_ParticleFolder") do
        if v:GetAttribute("Owner") == u2 and u55.ParticleFolders[v] == nil then
            task.defer(v.Destroy, v);
        end;
    end;
end;

function u55.disconnectGlobalEvents() -- Line: 1588
    -- upvalues: RunService (copy), u168 (copy), u55 (copy)
    RunService:UnbindFromRenderStep(u168);

    for _, v in u55.GlobalEvents do
        v:Disconnect();
    end;
end;

if u1 then
    u55.GlobalEvents.Deactivate = script.Parent.Parent.Events.Deactivate.Event:Connect(function() -- Line: 1596
        -- upvalues: u55 (copy)
        u55.disconnectGlobalEvents();
    end);
end;

return u55;