-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local OnGemTouched = ReplicatedStorage:WaitForChild("OnGemTouched");
local Gems = workspace:WaitForChild("Gems");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer.PlayerGui;
local NotificationSystem = require(game:GetService("StarterPlayer").StarterPlayerScripts:WaitForChild("NotificationSystem"));
local leaderstats = LocalPlayer:WaitForChild("leaderstats");
local GemCounter = PlayerGui:WaitForChild("GemCounter"):WaitForChild("GemCounter");
local OnGemReceived = ReplicatedStorage:WaitForChild("OnGemReceived");
local Teleport1 = workspace:WaitForChild("Teleport1");
local TweenInfo_new_ret = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local Random_new_ret = Random.new();
local u1 = {};

local function animateCollection(p2) -- Line: 25
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy)
    TweenService:Create(p2, TweenInfo_new_ret, {
        Transparency = 1,
        CFrame = p2.CFrame + Vector3.new(0, 4, 0)
    }):Play();
end;

OnGemReceived.OnClientEvent:Connect(function(p3) -- Line: 32
    -- upvalues: NotificationSystem (copy)
    NotificationSystem:SendGems(p3);
end);
OnGemTouched.OnClientEvent:Connect(function(p4) -- Line: 36
    -- upvalues: u1 (copy), Gems (copy), TweenService (copy), TweenInfo_new_ret (copy)
    if not (p4 and (u1[p4] and p4.Parent == Gems)) then
        return;
    end;

    u1[p4] = nil;

    if p4:IsA("BasePart") then
        TweenService:Create(p4, TweenInfo_new_ret, {
            Transparency = 1,
            CFrame = p4.CFrame + Vector3.new(0, 4, 0)
        }):Play();

        return;
    end;

    for _, descendant in p4:GetDescendants() do
        if descendant:IsA("BasePart") then
            TweenService:Create(descendant, TweenInfo_new_ret, {
                Transparency = 1,
                CFrame = descendant.CFrame + Vector3.new(0, 4, 0)
            }):Play();
        end;
    end;
end);

local function registerItem(p5) -- Line: 48
    -- upvalues: u1 (copy), Random_new_ret (copy)
    if not (p5:IsA("BasePart") or p5:IsA("Model")) then
        return;
    end;

    u1[p5] = {
        basePosition = p5:GetPivot().Position,
        floatPhase = Random_new_ret:NextNumber(0, 6.283185307179586),
        spinPhase = Random_new_ret:NextNumber(0, 6.283185307179586)
    };
end;

Gems.ChildAdded:Connect(registerItem);
Gems.ChildRemoved:Connect(function(p6) -- Line: 58
    -- upvalues: u1 (copy)
    u1[p6] = nil;
end);

for _, child in Gems:GetChildren() do
    registerItem(child);
end;

local u7 = 0;
local u8 = 0.03333333333333333;
RunService.Heartbeat:Connect(function(p9) -- Line: 67
    -- upvalues: u7 (ref), u8 (ref), u1 (copy), Gems (copy)
    u7 = u7 + p9;
    u8 = u8 - p9;

    if u8 > 0 then
        return;
    end;

    u8 = math.max(0, u8 + 0.03333333333333333);
    local v10 = u7 * 0.8726646259971648;

    for i, v in u1 do
        if i.Parent == Gems then
            local v11 = math.sin((u7 + v.floatPhase) * 2) * 1;
            local v12 = v.basePosition + Vector3.new(0, v11, 0);
            i:PivotTo(CFrame.new(v12) * CFrame.Angles(0, v10 + v.spinPhase, 0));
        end;
    end;
end);

local function formatNumber(p13) -- Line: 83
    return tostring(p13):reverse():gsub("(%d%d%d)", "%1."):reverse():gsub("^%.", "");
end;

local function updateGemCounter() -- Line: 87
    -- upvalues: LocalPlayer (copy), GemCounter (copy), leaderstats (copy)
    local v14 = LocalPlayer:GetAttribute("CodePreviewGems") or 0;
    GemCounter.TextLabel.Text = tostring(leaderstats.Gems.Value + v14):reverse():gsub("(%d%d%d)", "%1."):reverse():gsub("^%.", "");
end;

leaderstats.Gems.Changed:Connect(updateGemCounter);
LocalPlayer:GetAttributeChangedSignal("CodePreviewGems"):Connect(updateGemCounter);
local v15 = LocalPlayer:GetAttribute("CodePreviewGems") or 0;
GemCounter.TextLabel.Text = tostring(leaderstats.Gems.Value + v15):reverse():gsub("(%d%d%d)", "%1."):reverse():gsub("^%.", "");
local u16 = (-1 / 0);

if Teleport1.CanTouch then
    Teleport1.Touched:Connect(function(p17) -- Line: 99
        -- upvalues: LocalPlayer (copy), u16 (ref), leaderstats (copy), NotificationSystem (copy)
        local Character = LocalPlayer.Character;

        if not (Character and (p17:IsDescendantOf(Character) and u16 + 3 <= time())) then
            return;
        end;

        u16 = time();

        if leaderstats.Gems.Value < 100 then
            NotificationSystem:SendNotification("Not enough gems.", 3);

            return;
        end;

        NotificationSystem:SendGems(-100);
    end);
end;