-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local StarterPlayerScripts = game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts");
local PanelManager = require(StarterPlayerScripts:WaitForChild("PanelManager"));
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");

local function bindRewardHud(u1: userdata) -- Line: 7
    -- upvalues: PlayerGui (copy), PanelManager (copy), ReplicatedStorage (copy)
    if u1.Name ~= "Single_Ad_Reward_HUD" or not u1:IsA("ScreenGui") then
        return;
    end;

    local RewardsContainer = u1:WaitForChild("RewardsContainer", 10);

    if u1.Parent ~= PlayerGui or not (RewardsContainer and RewardsContainer:IsA("GuiObject")) then
        return;
    end;

    PanelManager:BindExternalPanel(RewardsContainer, u1, function() -- Line: 12
        -- upvalues: ReplicatedStorage (ref), u1 (copy)
        local TopbarPlusReference = ReplicatedStorage:FindFirstChild("TopbarPlusReference");
        local v2 = TopbarPlusReference and TopbarPlusReference:IsA("ObjectValue") and TopbarPlusReference.Value;

        if not (v2 and v2:IsA("ModuleScript")) then
            return false;
        end;

        local success, result = pcall(require, v2);

        if not (success and (type(result) == "table" and type(result.getIcon) == "function")) then
            return false;
        end;

        local Icon = result.getIcon(u1.Name);

        if not Icon then
            return false;
        end;

        Icon:deselect();

        return true;
    end);
end;

PlayerGui.ChildAdded:Connect(bindRewardHud);
local Single_Ad_Reward_HUD = PlayerGui:FindFirstChild("Single_Ad_Reward_HUD");

if Single_Ad_Reward_HUD then
    bindRewardHud(Single_Ad_Reward_HUD);
end;