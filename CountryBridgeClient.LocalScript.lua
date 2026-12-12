-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local StarterPlayer = game:GetService("StarterPlayer");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local BridgeSuccess = game:GetService("SoundService"):WaitForChild("BridgeSuccess");
local LocalPlayer = Players.LocalPlayer;
local CountryBridgeEvent = ReplicatedStorage:WaitForChild("CountryBridgeEvent");
local CountryGlassBridge = workspace:WaitForChild("CountryGlassBridge");
local Tiles = CountryGlassBridge:WaitForChild("Tiles");
local PromptPart = CountryGlassBridge:WaitForChild("Chest"):WaitForChild("PromptPart");
local ProximityPrompt = PromptPart:WaitForChild("ProximityPrompt");
local StartTimer = CountryGlassBridge:FindFirstChild("StartTimer", true);
local FinishTimer = CountryGlassBridge:FindFirstChild("FinishTimer", true);
local ChestTimer = CountryGlassBridge:FindFirstChild("ChestTimer", true);
ProximityPrompt.Enabled = false;
local NotificationSystem = require(StarterPlayer.StarterPlayerScripts:WaitForChild("NotificationSystem"));
local u1 = {};
local u2 = {};
local u3 = 0;
local u4 = 0;
local u5 = nil;
local u6 = 0;
local u7 = nil;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local CountryBridgeHUD = PlayerGui:FindFirstChild("CountryBridgeHUD");

if CountryBridgeHUD then
    CountryBridgeHUD:Destroy();
end;

local ScreenGui = Instance.new("ScreenGui");
ScreenGui.Name = "CountryBridgeHUD";
ScreenGui.ResetOnSpawn = false;
ScreenGui.DisplayOrder = 5;
ScreenGui.Parent = PlayerGui;
local BillboardGui = Instance.new("BillboardGui");
BillboardGui.Name = "CountryInstruction";
BillboardGui.Size = UDim2.fromScale(24, 4.5);
BillboardGui.AlwaysOnTop = true;
BillboardGui.ResetOnSpawn = false;
BillboardGui.LightInfluence = 0;
BillboardGui.MaxDistance = 160;
BillboardGui.Enabled = false;
BillboardGui.Parent = PlayerGui;
local Attachment = Instance.new("Attachment");
Attachment.Name = "LocalCountryTarget";
Attachment.Parent = CountryGlassBridge.Start;
BillboardGui.Adornee = Attachment;

local function makeLabel(p8, p9, p10, p11) -- Line: 59
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p9;
    TextLabel.Position = p10;
    TextLabel.Size = p11;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Font = Enum.Font.FredokaOne;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextScaled = true;
    TextLabel.Text = "";
    TextLabel.Parent = p8;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3.fromRGB(35, 40, 47);
    UIStroke.Thickness = 2;
    UIStroke.Parent = TextLabel;

    return TextLabel;
end;

local u12 = makeLabel(BillboardGui, "Step", UDim2.fromScale(0, 0), UDim2.fromScale(1, 0.3));
local u13 = makeLabel(BillboardGui, "Country", UDim2.fromScale(0, 0.33), UDim2.fromScale(1, 0.67));
local u14 = makeLabel(ScreenGui, "Time", UDim2.fromScale(0.3, 0.57), UDim2.fromScale(0.4, 0.045));
u14.Visible = false;
local UITextSizeConstraint = Instance.new("UITextSizeConstraint");
UITextSizeConstraint.MinTextSize = 14;
UITextSizeConstraint.MaxTextSize = 26;
UITextSizeConstraint.Parent = u14;

local function updateTargetHUD() -- Line: 89
    -- upvalues: LocalPlayer (copy), CountryGlassBridge (copy), u7 (ref), BillboardGui (copy), u14 (copy), Tiles (copy), Attachment (copy), u12 (copy), u13 (copy)
    local Character = LocalPlayer.Character;
    local v15;

    if Character then
        v15 = Character:FindFirstChild("HumanoidRootPart");
    else
        v15 = Character;
    end;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if v15 then
        if math.abs(v15.Position.X - CountryGlassBridge.Start.Position.X) < 38 and v15.Position.Z > CountryGlassBridge.Start.Position.Z - 30 then
            v15 = v15.Position.Z < CountryGlassBridge.Finish.Position.Z + 30;
        else
            v15 = false;
        end;
    end;

    local v16;

    if u7 == nil or (v15 ~= true or Character == nil) then
        v16 = false;
    else
        v16 = Character.Health > 0;
    end;

    local v17;

    if v16 then
        v17 = not u7.completed;
    else
        v17 = v16;
    end;

    BillboardGui.Enabled = v17;
    u14.Visible = v16;

    if not v16 then
        return;
    end;

    if not u7.completed then
        local v18 = Tiles:FindFirstChild("Glass_" .. u7.row .. "_1");
        local v19 = Tiles:FindFirstChild("Glass_" .. u7.row .. "_2");

        if v18 and v19 then
            Attachment.WorldPosition = (v18.Position + v19.Position) / 2 + Vector3.new(0, 6, 0);
        end;

        u12.Text = "JUMP " .. u7.row .. " / 30 • CHOOSE";
        u13.Text = string.upper(u7.country);
    end;

    local v20 = 0;

    if u7.finishedMs then
        v20 = u7.finishedMs / 1000;
    elseif u7.startedAt then
        local v21 = workspace:GetServerTimeNow() - u7.startedAt;
        v20 = math.max(0, v21);
    end;

    local v22 = math.floor(v20 * 100) / 100;
    u14.Text = (u7.finishedMs and "Completed in " or "Time: ") .. string.format("%02d:%05.2f", v22 // 60, v22 % 60);
end;

local function stamp(p23, p24) -- Line: 130
    return tostring(p23) .. "_" .. tostring(p24);
end;

local function findTile(p25, p26) -- Line: 134
    -- upvalues: Tiles (copy)
    return Tiles:FindFirstChild("Glass_" .. p25 .. "_" .. p26);
end;

local function rememberOriginal(p27) -- Line: 138
    -- upvalues: u2 (ref)
    if not u2[p27] then
        local v28 = {
            color = p27.Color,
            transparency = p27.Transparency,
            flag = p27:FindFirstChild("CountryFlag")
        };
        local v29 = p27:FindFirstChild("CountryFlag") and p27.CountryFlag.Transparency;
        v28.flagTransparency = v29;
        u2[p27] = v28;
    end;
end;

local function paint(p30) -- Line: 149
    -- upvalues: rememberOriginal (copy)
    rememberOriginal(p30);
    p30.Color = Color3.fromRGB(63, 241, 118);
    p30.Transparency = 0.16;
    local CountryFlag = p30:FindFirstChild("CountryFlag");

    if CountryFlag then
        CountryFlag.Transparency = 1;
    end;

    if p30:FindFirstChild("LocalSuccess") then
        return;
    end;

    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = "LocalSuccess";
    SurfaceGui.Face = Enum.NormalId.Top;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
    SurfaceGui.PixelsPerStud = 25;
    SurfaceGui.ZOffset = 1;
    SurfaceGui.Parent = p30;
end;

local function clear() -- Line: 173
    -- upvalues: u1 (ref), u2 (ref)
    u1 = {};

    for i, v in u2 do
        if i.Parent then
            i.Color = v.color;
            i.Transparency = v.transparency;

            if v.flag and v.flag.Parent then
                v.flag.Transparency = v.flagTransparency;
            end;

            local LocalSuccess = i:FindFirstChild("LocalSuccess");

            if LocalSuccess then
                LocalSuccess:Destroy();
            end;
        end;
    end;

    u2 = {};
end;

local function reward(p31) -- Line: 196
    -- upvalues: BridgeSuccess (copy), TweenService (copy), Debris (copy)
    BridgeSuccess.TimePosition = 0;
    BridgeSuccess:Play();

    if not p31 then
        return;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.Adornee = p31;
    Highlight.FillColor = Color3.fromRGB(142, 255, 184);
    Highlight.FillTransparency = 0.1;
    Highlight.OutlineTransparency = 1;
    Highlight.Parent = p31;
    TweenService:Create(Highlight, TweenInfo.new(0.7), {
        FillTransparency = 1
    }):Play();
    Debris:AddItem(Highlight, 0.8);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = p31;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds";
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(164, 255, 197));
    ParticleEmitter.Lifetime = NumberRange.new(0.4, 0.8);
    ParticleEmitter.Speed = NumberRange.new(3, 7);
    ParticleEmitter.Rate = 0;
    ParticleEmitter.SpreadAngle = Vector2.new(80, 80);
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 0) });
    ParticleEmitter.Parent = Attachment2;
    ParticleEmitter:Emit(16);
    Debris:AddItem(Attachment2, 1);
end;

local function message(p32) -- Line: 232
    -- upvalues: NotificationSystem (copy)
    NotificationSystem:SendNotification(p32, 4);
end;

local function formatTime(p33) -- Line: 236
    local math_ceil_ret = math.ceil(p33);
    local math_max_ret = math.max(0, math_ceil_ret);

    if math_max_ret >= 3600 then
        return string.format("%02d:%02d:%02d", math_max_ret // 3600, math_max_ret % 3600 // 60, math_max_ret % 60);
    end;

    return string.format("%02d:%02d", math_max_ret // 60, math_max_ret % 60);
end;

local function updateTimers() -- Line: 246
    -- upvalues: updateTargetHUD (copy), u4 (ref), CountryGlassBridge (copy), StartTimer (copy), FinishTimer (copy), u6 (ref), ProximityPrompt (copy), u5 (ref), ChestTimer (copy)
    updateTargetHUD();
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v34 = u4 > 0 and u4 or (CountryGlassBridge:GetAttribute("ResetAt") or ServerTimeNow);
    local math_ceil_ret = math.ceil(v34 - ServerTimeNow);
    local math_max_ret = math.max(0, math_ceil_ret);
    local v35;

    if math_max_ret >= 3600 then
        v35 = string.format("%02d:%02d:%02d", math_max_ret // 3600, math_max_ret % 3600 // 60, math_max_ret % 60);
    else
        v35 = string.format("%02d:%02d", math_max_ret // 60, math_max_ret % 60);
    end;

    local v36 = "Resets in " .. v35;

    if StartTimer then
        StartTimer.Text = v36;
    end;

    if FinishTimer then
        FinishTimer.Text = v36;
    end;

    local v37 = os.time() + u6;
    local v38;

    if u5 == nil then
        v38 = false;
    else
        v38 = u5 <= v37;
    end;

    ProximityPrompt.Enabled = v38;

    if not ChestTimer then
        return;
    end;

    if u5 == nil then
        ChestTimer.Text = "Loading...";

        return;
    end;

    if u5 <= v37 then
        ChestTimer.Text = "Available to claim!";

        return;
    end;

    local math_ceil_ret2 = math.ceil(u5 - v37);
    local math_max_ret2 = math.max(0, math_ceil_ret2);
    local v39;

    if math_max_ret2 >= 3600 then
        v39 = string.format("%02d:%02d:%02d", math_max_ret2 // 3600, math_max_ret2 % 3600 // 60, math_max_ret2 % 60);
    else
        v39 = string.format("%02d:%02d", math_max_ret2 // 60, math_max_ret2 % 60);
    end;

    ChestTimer.Text = "Available in " .. v39;
end;

CountryBridgeEvent.OnClientEvent:Connect(function(p40, u41) -- Line: 276, Name: handleEvent
    -- upvalues: u3 (ref), u7 (ref), clear (copy), u4 (ref), u1 (ref), Tiles (copy), paint (copy), NotificationSystem (copy), updateTargetHUD (copy), reward (copy), rememberOriginal (copy), u5 (ref), u6 (ref), updateTimers (copy), PromptPart (copy)
    if p40 == "Reset" or p40 == "Sync" then
        if u41.round ~= u3 then
            u7 = nil;
            clear();
        end;

        u3 = u41.round;
        u4 = u41.resetAt;

        if p40 == "Sync" then
            for i, v in u41.markers do
                u1[tostring(i) .. "_" .. tostring(v)] = true;
                local v42 = Tiles:FindFirstChild("Glass_" .. i .. "_" .. v);

                if v42 then
                    paint(v42);
                end;
            end;

            return;
        end;

        NotificationSystem:SendNotification("Country bridge reset — new flags and a new route await!", 4);

        return;
    end;

    if p40 == "Target" and u41.round == u3 then
        u7 = u41;
        updateTargetHUD();

        return;
    end;

    if p40 ~= "Safe" or u41.round ~= u3 then
        if p40 == "Wrong" and u41.round == u3 then
            local u43 = Tiles:FindFirstChild("Glass_" .. u41.row .. "_" .. u41.side);

            if u43 then
                rememberOriginal(u43);
                local Color = u43.Color;
                u43.Color = Color3.fromRGB(255, 76, 91);
                task.delay(0.7, function() -- Line: 318
                    -- upvalues: u43 (copy), u41 (copy), u3 (ref), Color (copy)
                    if u43.Parent and u41.round == u3 then
                        u43.Color = Color;
                    end;
                end);

                return;
            end;
        elseif p40 == "Chest" or p40 == "Claimed" then
            u5 = u41.readyAt;
            u6 = u41.now - os.time();
            updateTimers();

            if p40 == "Claimed" then
                reward(PromptPart);
                NotificationSystem:SendNotification("Country chest claimed! Your next reward is available in 24 hours.", 4);

                return;
            end;
        elseif p40 == "Message" then
            NotificationSystem:SendNotification(u41, 4);
        end;

        return;
    end;

    local side = u41.side;
    u1[tostring(u41.row) .. "_" .. tostring(side)] = true;
    local v44 = Tiles:FindFirstChild("Glass_" .. u41.row .. "_" .. u41.side);

    if v44 then
        paint(v44);
    end;

    reward(v44);
end);
Tiles.ChildAdded:Connect(function(p45) -- Line: 340
    -- upvalues: u1 (ref), paint (copy)
    local Attribute = p45:GetAttribute("Row");
    local Attribute2 = p45:GetAttribute("Side");

    if u1[tostring(Attribute) .. "_" .. tostring(Attribute2)] then
        paint(p45);
    end;
end);
CountryBridgeEvent:FireServer("Sync");
updateTimers();
task.spawn(function() -- Line: 352
    -- upvalues: CountryGlassBridge (copy), u5 (ref), CountryBridgeEvent (copy), updateTimers (copy)
    local v46 = os.clock() + 8;

    while CountryGlassBridge.Parent do
        if u5 == nil and v46 <= os.clock() then
            v46 = os.clock() + 8;
            CountryBridgeEvent:FireServer("Sync");
        end;

        updateTimers();
        task.wait(0.1);
    end;
end);