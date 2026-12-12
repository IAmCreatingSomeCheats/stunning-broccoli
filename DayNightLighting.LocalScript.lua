-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local HttpService = game:GetService("HttpService");
local Lighting = game:GetService("Lighting");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local DayNightSettings = ReplicatedStorage:WaitForChild("DayNightSettings");
local Timeline = require(DayNightSettings:WaitForChild("Timeline"));
local Attribute = DayNightSettings:GetAttribute("StartHour");
local Attribute2 = DayNightSettings:GetAttribute("SecondsPerHour");
local u1 = {};
local Brightness = Lighting.Brightness;
local ExposureCompensation = Lighting.ExposureCompensation;
local Ambient = Lighting.Ambient;
local OutdoorAmbient = Lighting.OutdoorAmbient;
local Color3_fromRGB_ret = Color3.fromRGB(107, 122, 170);
local Color3_fromRGB_ret2 = Color3.fromRGB(113, 129, 180);
local Color3_fromRGB_ret3 = Color3.fromRGB(163, 151, 126);
local u2 = nil;
local u3 = nil;
local u4 = (-1 / 0);
local u5 = nil;

local function fade(p6, p7, p8) -- Line: 30
    -- upvalues: Timeline (copy)
    return Timeline.Ease((p6 - p7) / (p8 - p7));
end;

local function updateLight(p9, p10, p11) -- Line: 34
    p9.Brightness = p10.brightness * p11;
    p9.Enabled = p10.enabled and p11 > 0.01;
end;

local function updateLamp(p12, p13, p14) -- Line: 39
    p12.Color = p13.dayColor:Lerp(p13.nightColor, p14);
    local v15;

    if p14 >= 0.12 then
        v15 = p13.material;
    else
        v15 = Enum.Material.SmoothPlastic;
    end;

    p12.Material = v15;

    for i, v in p13.lights do
        i.Brightness = v.brightness * p14;
        i.Enabled = v.enabled and p14 > 0.01;
    end;
end;

local function registerLamp(p16) -- Line: 47
    -- upvalues: u1 (copy), Color3_fromRGB_ret3 (copy), u3 (ref), updateLamp (copy)
    if u1[p16] or not p16:IsA("BasePart") then
        return;
    end;

    local v17 = p16:GetAttribute("NightColor") or p16.Color;
    local v18 = p16:GetAttribute("DayColor") or v17:Lerp(Color3_fromRGB_ret3, 0.45);
    local u19 = {
        color = p16.Color,
        material = p16.Material,
        dayColor = v18,
        nightColor = v17,
        lights = {}
    };
    u1[p16] = u19;

    local function addLight(p20) -- Line: 62
        -- upvalues: u19 (copy), u3 (ref)
        if p20:IsA("Light") and not u19.lights[p20] then
            local v21 = {
                brightness = p20.Brightness,
                enabled = p20.Enabled
            };
            u19.lights[p20] = v21;
            local v22 = u3;
            p20.Brightness = v21.brightness * v22;
            p20.Enabled = v21.enabled and v22 > 0.01;
        end;
    end;

    u19.childAdded = p16.ChildAdded:Connect(addLight);
    u19.childRemoved = p16.ChildRemoved:Connect(function(p23) -- Line: 70, Name: removeLight
        -- upvalues: u19 (copy)
        local v24 = u19.lights[p23];

        if v24 then
            p23.Brightness = v24.brightness;
            p23.Enabled = v24.enabled;
            u19.lights[p23] = nil;
        end;
    end);

    for _, child in p16:GetChildren() do
        addLight(child);
    end;

    updateLamp(p16, u19, u3);
end;

local function unregisterLamp(p25) -- Line: 87
    -- upvalues: u1 (copy)
    local v26 = u1[p25];

    if not v26 then
        return;
    end;

    v26.childAdded:Disconnect();
    v26.childRemoved:Disconnect();
    p25.Color = v26.color;
    p25.Material = v26.material;

    for i, v in v26.lights do
        i.Brightness = v.brightness;
        i.Enabled = v.enabled;
    end;

    u1[p25] = nil;
end;

local function readClock() -- Line: 103
    -- upvalues: DayNightSettings (copy), u5 (ref), HttpService (copy)
    local Attribute3 = DayNightSettings:GetAttribute("ClockState");

    if Attribute3 then
        u5 = HttpService:JSONDecode(Attribute3);
    end;
end;

local function update() -- Line: 110
    -- upvalues: u5 (ref), Timeline (copy), Attribute2 (copy), Attribute (copy), Lighting (copy), u2 (ref), Brightness (copy), ExposureCompensation (copy), Color3_fromRGB_ret (copy), Ambient (copy), Color3_fromRGB_ret2 (copy), OutdoorAmbient (copy), u3 (ref), u4 (ref), u1 (copy), updateLamp (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v27;

    if u5 then
        v27 = Timeline.At(u5, ServerTimeNow, Attribute2);
    else
        v27 = Attribute;
    end;

    Lighting.ClockTime = v27;
    local v28 = Timeline.Ease((v27 - 5) / 3) * (1 - Timeline.Ease((v27 - 17) / 3));

    if v28 ~= u2 then
        u2 = v28;
        Lighting.Brightness = 2.1 + (Brightness - 2.1) * u2;
        Lighting.ExposureCompensation = 0.02 + (ExposureCompensation - 0.02) * u2;
        Lighting.Ambient = Color3_fromRGB_ret:Lerp(Ambient, u2);
        Lighting.OutdoorAmbient = Color3_fromRGB_ret2:Lerp(OutdoorAmbient, u2);
    end;

    local v29 = 1 - Timeline.Ease((v27 - 6.1) / 0.6000000000000005) * (1 - Timeline.Ease((v27 - 17.6) / 0.5999999999999979));

    if v29 ~= u3 and (u4 + 0.06666666666666667 <= ServerTimeNow or (v29 == 0 or v29 == 1)) then
        u3 = v29;
        u4 = ServerTimeNow;

        for i, v in u1 do
            updateLamp(i, v, u3);
        end;
    end;
end;

DayNightSettings:GetAttributeChangedSignal("ClockState"):Connect(readClock);
local Attribute3 = DayNightSettings:GetAttribute("ClockState");

if Attribute3 then
    u5 = HttpService:JSONDecode(Attribute3);
end;

update();
CollectionService:GetInstanceAddedSignal("WinterStreetLamp"):Connect(registerLamp);
CollectionService:GetInstanceRemovedSignal("WinterStreetLamp"):Connect(unregisterLamp);

for _, v in CollectionService:GetTagged("WinterStreetLamp") do
    registerLamp(v);
end;

local u30 = 0.03333333333333333;
RunService.PreRender:Connect(function(p31) -- Line: 144
    -- upvalues: u30 (ref), update (copy)
    u30 = u30 - p31;

    if u30 > 0 then
        return;
    end;

    u30 = math.max(u30 + 0.03333333333333333, 0);
    update();
end);