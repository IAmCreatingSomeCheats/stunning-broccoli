-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local StarterPlayer = game:GetService("StarterPlayer");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local BridgeSuccess = game:GetService("SoundService"):WaitForChild("BridgeSuccess");
local _ = Players.LocalPlayer;
local GlassBridgeEvent = ReplicatedStorage:WaitForChild("GlassBridgeEvent");
local GlassBridge = workspace:WaitForChild("GlassBridge");
local Tiles = GlassBridge:WaitForChild("Tiles");
local PromptPart = GlassBridge:WaitForChild("Chest"):WaitForChild("PromptPart");
local ProximityPrompt = PromptPart:WaitForChild("ProximityPrompt");
local StartTimer = GlassBridge:FindFirstChild("StartTimer", true);
local FinishTimer = GlassBridge:FindFirstChild("FinishTimer", true);
local ChestTimer = GlassBridge:FindFirstChild("ChestTimer", true);
ProximityPrompt.Enabled = false;
local NotificationSystem = require(StarterPlayer.StarterPlayerScripts:WaitForChild("NotificationSystem"));
local u1 = {};
local u2 = {};
local u3 = 0;
local u4 = 0;
local u5 = nil;
local u6 = 0;

local function stamp(p7, p8) -- Line: 30
    return tostring(p7) .. "_" .. tostring(p8);
end;

local function findTile(p9, p10) -- Line: 34
    -- upvalues: Tiles (copy)
    return Tiles:FindFirstChild("Glass_" .. p9 .. "_" .. p10);
end;

local function rememberOriginal(p11) -- Line: 38
    -- upvalues: u2 (ref)
    if not u2[p11] then
        u2[p11] = {
            color = p11.Color,
            transparency = p11.Transparency
        };
    end;
end;

local function paint(p12) -- Line: 47
    -- upvalues: u2 (ref)
    if not u2[p12] then
        u2[p12] = {
            color = p12.Color,
            transparency = p12.Transparency
        };
    end;

    p12.Color = Color3.fromRGB(63, 241, 118);
    p12.Transparency = 0.16;

    if p12:FindFirstChild("LocalSuccess") then
        return;
    end;

    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "LocalSuccess";
    SurfaceGui.Face = Enum.NormalId.Top;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
    SurfaceGui.PixelsPerStud = 25;
    SurfaceGui.Parent = p12;
end;

local function clear() -- Line: 64
    -- upvalues: u1 (ref), u2 (ref)
    u1 = {};

    for i, v in u2 do
        if i.Parent then
            i.Color = v.color;
            i.Transparency = v.transparency;
            local LocalSuccess = i:FindFirstChild("LocalSuccess");

            if LocalSuccess then
                LocalSuccess:Destroy();
            end;
        end;
    end;

    u2 = {};
end;

local function reward(p13) -- Line: 83
    -- upvalues: BridgeSuccess (copy), TweenService (copy), Debris (copy)
    BridgeSuccess.TimePosition = 0;
    BridgeSuccess:Play();

    if not p13 then
        return;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.Adornee = p13;
    Highlight.FillColor = Color3.fromRGB(142, 255, 184);
    Highlight.FillTransparency = 0.1;
    Highlight.OutlineTransparency = 1;
    Highlight.Parent = p13;
    TweenService:Create(Highlight, TweenInfo.new(0.7), {
        FillTransparency = 1
    }):Play();
    Debris:AddItem(Highlight, 0.8);
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = p13;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds";
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(164, 255, 197));
    ParticleEmitter.Lifetime = NumberRange.new(0.4, 0.8);
    ParticleEmitter.Speed = NumberRange.new(3, 7);
    ParticleEmitter.Rate = 0;
    ParticleEmitter.SpreadAngle = Vector2.new(80, 80);
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Parent = Attachment;
    ParticleEmitter:Emit(16);
    Debris:AddItem(Attachment, 1);
end;

local function message(p14) -- Line: 119
    -- upvalues: NotificationSystem (copy)
    NotificationSystem:SendNotification(p14, 4);
end;

local function formatTime(p15) -- Line: 123
    local math_ceil_ret = math.ceil(p15);
    local math_max_ret = math.max(0, math_ceil_ret);

    if math_max_ret >= 3600 then
        return string.format("%02d:%02d:%02d", math_max_ret // 3600, math_max_ret % 3600 // 60, math_max_ret % 60);
    end;

    return string.format("%02d:%02d", math_max_ret // 60, math_max_ret % 60);
end;

local function updateTimers() -- Line: 133
    -- upvalues: u4 (ref), GlassBridge (copy), StartTimer (copy), FinishTimer (copy), u6 (ref), ProximityPrompt (copy), u5 (ref), ChestTimer (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v16 = u4 > 0 and u4 or (GlassBridge:GetAttribute("ResetAt") or ServerTimeNow);
    local math_ceil_ret = math.ceil(v16 - ServerTimeNow);
    local math_max_ret = math.max(0, math_ceil_ret);
    local v17;

    if math_max_ret >= 3600 then
        v17 = string.format("%02d:%02d:%02d", math_max_ret // 3600, math_max_ret % 3600 // 60, math_max_ret % 60);
    else
        v17 = string.format("%02d:%02d", math_max_ret // 60, math_max_ret % 60);
    end;

    local v18 = "Resets in " .. v17;

    if StartTimer then
        StartTimer.Text = v18;
    end;

    if FinishTimer then
        FinishTimer.Text = v18;
    end;

    local v19 = os.time() + u6;
    local v20;

    if u5 == nil then
        v20 = false;
    else
        v20 = u5 <= v19;
    end;

    ProximityPrompt.Enabled = v20;

    if not ChestTimer then
        return;
    end;

    if u5 == nil then
        ChestTimer.Text = "Loading...";

        return;
    end;

    if u5 <= v19 then
        ChestTimer.Text = "Available to claim!";

        return;
    end;

    local math_ceil_ret2 = math.ceil(u5 - v19);
    local math_max_ret2 = math.max(0, math_ceil_ret2);
    local v21;

    if math_max_ret2 >= 3600 then
        v21 = string.format("%02d:%02d:%02d", math_max_ret2 // 3600, math_max_ret2 % 3600 // 60, math_max_ret2 % 60);
    else
        v21 = string.format("%02d:%02d", math_max_ret2 // 60, math_max_ret2 % 60);
    end;

    ChestTimer.Text = "Available in " .. v21;
end;

GlassBridgeEvent.OnClientEvent:Connect(function(p22, u23) -- Line: 162, Name: handleEvent
    -- upvalues: u3 (ref), clear (copy), u4 (ref), u1 (ref), Tiles (copy), paint (copy), NotificationSystem (copy), reward (copy), u2 (ref), u5 (ref), u6 (ref), updateTimers (copy), PromptPart (copy)
    if p22 == "Reset" or p22 == "Sync" then
        if u23.round ~= u3 then
            clear();
        end;

        u3 = u23.round;
        u4 = u23.resetAt;

        if p22 == "Sync" then
            for i, v in u23.markers do
                u1[tostring(i) .. "_" .. tostring(v)] = true;
                local v24 = Tiles:FindFirstChild("Glass_" .. i .. "_" .. v);

                if v24 then
                    paint(v24);
                end;
            end;

            return;
        end;

        NotificationSystem:SendNotification("Glass bridge reset — a new safe route awaits!", 4);

        return;
    end;

    if p22 ~= "Safe" or u23.round ~= u3 then
        if p22 == "Wrong" and u23.round == u3 then
            local u25 = Tiles:FindFirstChild("Glass_" .. u23.row .. "_" .. u23.side);

            if u25 then
                if not u2[u25] then
                    u2[u25] = {
                        color = u25.Color,
                        transparency = u25.Transparency
                    };
                end;

                local Color = u25.Color;
                u25.Color = Color3.fromRGB(255, 76, 91);
                task.delay(0.7, function() -- Line: 200
                    -- upvalues: u25 (copy), u23 (copy), u3 (ref), Color (copy)
                    if u25.Parent and u23.round == u3 then
                        u25.Color = Color;
                    end;
                end);

                return;
            end;
        elseif p22 == "Chest" or p22 == "Claimed" then
            u5 = u23.readyAt;
            u6 = u23.now - os.time();
            updateTimers();

            if p22 == "Claimed" then
                reward(PromptPart);
                NotificationSystem:SendNotification("Chest claimed! Your next reward is available in 24 hours.", 4);

                return;
            end;
        elseif p22 == "Message" then
            NotificationSystem:SendNotification(u23, 4);
        end;

        return;
    end;

    local side = u23.side;
    u1[tostring(u23.row) .. "_" .. tostring(side)] = true;
    local v26 = Tiles:FindFirstChild("Glass_" .. u23.row .. "_" .. u23.side);

    if v26 then
        paint(v26);
    end;

    reward(v26);
end);
Tiles.ChildAdded:Connect(function(p27) -- Line: 222
    -- upvalues: u1 (ref), paint (copy)
    local Attribute = p27:GetAttribute("Row");
    local Attribute2 = p27:GetAttribute("Side");

    if u1[tostring(Attribute) .. "_" .. tostring(Attribute2)] then
        paint(p27);
    end;
end);
GlassBridgeEvent:FireServer("Sync");
updateTimers();
task.spawn(function() -- Line: 234
    -- upvalues: GlassBridge (copy), u5 (ref), GlassBridgeEvent (copy), updateTimers (copy)
    local v28 = os.clock() + 8;

    while GlassBridge.Parent do
        if u5 == nil and v28 <= os.clock() then
            v28 = os.clock() + 8;
            GlassBridgeEvent:FireServer("Sync");
        end;

        updateTimers();
        task.wait(0.25);
    end;
end);