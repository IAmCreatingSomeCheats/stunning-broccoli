-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local AdventCalendarConfig = require(ReplicatedStorage:WaitForChild("AdventCalendarConfig"));
local LocalPlayer = Players.LocalPlayer;
local AdventCalendar = workspace:WaitForChild("AdventCalendar");
local Zone = AdventCalendar:WaitForChild("Zone");
local Doors = AdventCalendar:WaitForChild("Doors");
local Rewards = AdventCalendar:WaitForChild("Rewards");
local Santa = AdventCalendar:WaitForChild("Santa");
local WaveArm = Santa:WaitForChild("WaveArm");
local HoHoHo = Santa:WaitForChild("Greeting"):WaitForChild("HoHoHo");
local u1 = {};

for i in AdventCalendarConfig.Rewards do
    local string_format_ret = string.format("Day%02d", i);
    local v2 = Doors:WaitForChild(string_format_ret);
    u1[i] = {
        opened = false,
        tween = nil,
        model = v2,
        rewards = Rewards:WaitForChild(string_format_ret):GetChildren(),
        closed = v2:GetPivot()
    };
end;

local function showReward(p3, p4) -- Line: 36
    for _, v in p3.rewards do
        v.Transparency = p4 and 0 or 1;
    end;
end;

local function updateDoors(p5) -- Line: 40
    -- upvalues: LocalPlayer (copy), u1 (copy), TweenService (copy)
    local Attribute = LocalPlayer:GetAttribute("AdventCalendarClaimedDoors");

    if typeof(Attribute) ~= "number" then
        return false;
    end;

    for i, v in u1 do
        local bit32_lshift_ret = bit32.lshift(1, i - 1);
        local u6 = bit32.band(Attribute, bit32_lshift_ret) ~= 0;

        if v.opened ~= u6 then
            v.opened = u6;

            if v.tween then
                v.tween:Cancel();
            end;

            local u7 = v.closed * CFrame.Angles(0, u6 and -1.7976891295541595 or 0, 0);

            if p5 then
                local u8;

                if u6 then
                    u8 = v;
                else
                    u8 = v;

                    for _, v2 in v.rewards do
                        v2.Transparency = 1;
                    end;
                end;

                local u9 = false;
                local CFrameValue = Instance.new("CFrameValue");
                CFrameValue.Value = u8.model:GetPivot();
                local u10 = CFrameValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 68
                    -- upvalues: u8 (copy), CFrameValue (copy), u6 (copy), u9 (ref)
                    u8.model:PivotTo(CFrameValue.Value);

                    if u6 and (not u9 and u8.closed.LookVector:Dot(CFrameValue.Value.LookVector) < 0.8090169943749475) then
                        u9 = true;

                        for _, v2 in u8.rewards do
                            v2.Transparency = 0;
                        end;
                    end;
                end);
                local u11 = TweenService:Create(CFrameValue, TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Value = u7
                });
                u8.tween = u11;
                u11.Completed:Once(function(p12) -- Line: 79
                    -- upvalues: u10 (copy), CFrameValue (copy), u8 (copy), u11 (copy), u7 (copy), u6 (copy)
                    u10:Disconnect();
                    CFrameValue:Destroy();

                    if u8.tween == u11 then
                        u8.tween = nil;
                    end;

                    if p12 == Enum.PlaybackState.Completed then
                        u8.model:PivotTo(u7);
                        local v13 = u6;

                        for _, v2 in u8.rewards do
                            v2.Transparency = v13 and 0 or 1;
                        end;
                    end;
                end);
                u11:Play();
            else
                v.model:PivotTo(u7);

                for _, v2 in v.rewards do
                    v2.Transparency = u6 and 0 or 1;
                end;
            end;
        end;
    end;

    return true;
end;

local u14 = updateDoors(false);
LocalPlayer:GetAttributeChangedSignal("AdventCalendarClaimedDoors"):Connect(function() -- Line: 96
    -- upvalues: u14 (ref), updateDoors (copy)
    u14 = updateDoors(u14);
end);
local Pivot = WaveArm:GetPivot();
local NumberValue = Instance.new("NumberValue", script);
NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 102
    -- upvalues: WaveArm (copy), Pivot (copy), NumberValue (copy)
    WaveArm:PivotTo(Pivot * CFrame.Angles(0, 0, NumberValue.Value));
end);
local u15 = TweenService:Create(NumberValue, TweenInfo.new(0.29, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 2, true), {
    Value = 0.47123889803846897
});
local u16 = false;
local u17 = 0;
LocalPlayer:SetAttribute("AdventCalendarInZone", false);
RunService.Heartbeat:Connect(function(p18) -- Line: 115
    -- upvalues: u17 (ref), AdventCalendarConfig (copy), LocalPlayer (copy), Zone (copy), u16 (ref), HoHoHo (copy), u15 (copy)
    u17 = u17 + p18;

    if u17 < 0.12 then
        return;
    end;

    u17 = 0;
    local v19 = AdventCalendarConfig.IsInsideZone(LocalPlayer.Character, Zone);

    if u16 ~= v19 then
        u16 = v19;
        LocalPlayer:SetAttribute("AdventCalendarInZone", u16);

        if u16 then
            if not HoHoHo.IsPlaying then
                HoHoHo:Play();
            end;

            if u15.PlaybackState ~= Enum.PlaybackState.Playing then
                u15:Play();
            end;
        end;
    end;
end);